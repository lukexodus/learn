## Reference Architectures and Enterprise Architecture Frameworks


### Overview and Scope

A **reference architecture** is a reusable, abstract architectural template that captures proven structures, components, relationships, principles, and patterns for a class of systems. An **enterprise architecture (EA) framework** is a structured approach, taxonomy, or method for describing and governing the architecture of an organization. In supply chain work the two are complementary: the framework tells architects *how to organize and govern* the architecture work, while reference architectures and reference models supply *domain content* so teams do not start from a blank page.

A **tiered supply chain structure** is a network in which an original equipment manufacturer (OEM) or brand owner (Tier 0 in this text) buys from Tier-1 suppliers, who buy from Tier-2 suppliers, who buy from Tier-3 suppliers, and so on. Tiers are separate legal entities with their own systems, so architecture must span enterprise boundaries. This is the main reason that supply chain architecture differs from classical single-enterprise EA.

**Key Points**

- Frameworks (Zachman, TOGAF, FEAF, DoDAF) organize *how* architecture is described and developed. Reference models (SCOR, ISA-95, RAMI 4.0, GS1, Catena-X) supply *what* is described for a domain.
- A reference architecture is instantiated and tailored into a solution architecture. It is not deployed directly.
- Single-enterprise frameworks need extension for multi-tier networks: shared vocabulary, shared data semantics, federated governance, and partner-facing interface contracts.
- No single framework covers strategy, process, data, application, technology, plant-floor operations, and inter-company data exchange. Real programs combine several.
- Architecture views (business, information, application, technology, security) are the mechanism by which these frameworks serve different stakeholders.

---

### Core Concepts and Terminology

| Term | Definition | Supply Chain Example |
| --- | --- | --- |
| Architecture framework | A set of conventions, principles, practices, and often a taxonomy for creating and using architecture descriptions | TOGAF, Zachman, DoDAF |
| Reference model | An abstract model of entities, relationships, and concepts within a problem domain, independent of technology | SCOR process model, GS1 data model |
| Reference architecture | A reference model mapped onto architectural elements (components, interfaces, patterns, constraints) to guide solutions | RAMI 4.0, IDS Reference Architecture Model, Catena-X architecture |
| Architecture pattern | A recurring, proven solution to a recurring design problem | Control tower, event-driven shipment visibility, hub-and-spoke EDI |
| Architecture principle | A durable, general rule guiding design decisions | "Capture data once at source and share it with permission" |
| Architecture description | The work product that documents an architecture for stakeholders (ISO/IEC/IEEE 42010) | Capability map, process model, interface catalog |
| Viewpoint | A specification of conventions for constructing a view that addresses a set of stakeholder concerns | Logistics viewpoint, supplier-risk viewpoint |
| View | A work product expressing the architecture from one viewpoint | Tier-2 supplier data-flow diagram |
| Modeling language | A formal notation and meta-model for expressing architecture | ArchiMate, BPMN, UML, SysML |
| Solution architecture | A concrete design that realizes requirements within a bounded scope | Supplier-portal and EDI gateway design for one OEM |

#### Relationship Between the Concepts

```mermaid
flowchart TD
    FW["Architecture Framework<br/>method, taxonomy, governance"]
    PR["Architecture Principles"]
    RM["Reference Model<br/>domain concepts, e.g. SCOR"]
    RA["Reference Architecture<br/>components, patterns, constraints"]
    EA["Enterprise Architecture<br/>one organization"]
    SA["Solution Architecture<br/>one project or capability"]
    IM["Implementation<br/>systems, interfaces, processes"]
    FW -->|"guides creation of"| EA
    PR -->|"constrain"| EA
    RM -->|"is refined into"| RA
    RA -->|"is tailored into"| EA
    EA -->|"bounds"| SA
    RA -->|"seeds"| SA
    SA -->|"is realized as"| IM
```

#### Architecture Description Fundamentals (ISO/IEC/IEEE 42010)

ISO/IEC/IEEE 42010 defines the conceptual vocabulary used by most modern frameworks:

- **Stakeholders** have **concerns** about the system of interest (for example, a procurement director's concern about Tier-2 visibility).
- An **architecture viewpoint** frames one or more concerns and defines the model kinds allowed.
- An **architecture view** applies a viewpoint to the actual system.
- **Correspondence rules** keep views consistent with each other.
- **Rationale** records why decisions were made.

In multi-tier supply chains, stakeholders are spread over several companies. Each company may hold some views privately while sharing others, so *view governance and confidentiality* become architectural concerns.

---

### Why Supply Chains Require These Frameworks

1. **Multi-enterprise scope.** No single party controls all systems, so a shared reference is the only practical way to align interfaces and semantics.
2. **Tier opacity.** OEMs often lack visibility below Tier 1. A reference architecture defines which data elements, events, and identifiers must propagate across tiers.
3. **Heterogeneous maturity.** Tier-3 suppliers may be small firms with spreadsheet-based planning, while OEMs run large ERP landscapes. Architectures must support multiple integration levels (manual portal, EDI/API, event streaming).
4. **Regulatory pressure.** Traceability, due diligence, sustainability, and product-passport obligations require consistent data models across tiers [behavior and specific obligations vary by jurisdiction and product category].
5. **Resilience.** Disruption response needs architecture-level capabilities (alternate sourcing, multi-tier mapping, scenario simulation) rather than ad hoc fixes.
6. **Reuse and speed.** Reference content reduces design time and lowers the risk of re-inventing already-standardized interfaces.

#### Interoperability Dimensions

Frameworks for enterprise interoperability (for example, ISO 11354 and the European Interoperability Framework) commonly separate interoperability into layers. A practical supply chain adaptation:

| Layer | Question | Typical Mechanism |
| --- | --- | --- |
| Legal / contractual | Are data-sharing and liability terms agreed? | Data-sharing agreements, usage policies |
| Organizational | Are roles and processes aligned? | Shared process model (for example, SCOR), service-level agreements |
| Semantic | Do partners mean the same thing by the same term? | GS1 identifiers and vocabularies, shared data models |
| Syntactic / technical | Can systems exchange messages? | EDI, REST/JSON APIs, EPCIS events, connectors |

---

### Classification of Frameworks and Reference Content

| Category | Purpose | Representative Items |
| --- | --- | --- |
| Taxonomy / classification | Organize *what* can be described | Zachman Framework |
| Method / process | Describe *how* to develop and govern architecture | TOGAF Architecture Development Method (ADM) |
| Government / sector frameworks | Mandated structures for public or defense bodies | FEAF, DoDAF, MODAF, NAF |
| Modeling languages | Provide notation and meta-model | ArchiMate, BPMN, UML, SysML |
| Supply chain process reference models | Standard process decomposition and metrics | SCOR, Global Supply Chain Forum (GSCF) framework, CPFR |
| Industrial / operational reference architectures | Connect plant floor to enterprise | ISA-95 / IEC 62264, RAMI 4.0, IIRA |
| Data and ecosystem reference architectures | Enable cross-company data exchange | GS1 standards (EPCIS, GTIN, GLN), IDS-RAM, Gaia-X, Catena-X |

---

### Enterprise Architecture Frameworks in Depth

#### Zachman Framework

The Zachman Framework is a two-dimensional classification schema (introduced by John Zachman in 1987) that organizes architectural artifacts by **perspective** (rows) and **interrogative** (columns). It is an *ontology of descriptions*, not a method.

| Perspective (Row) | What (Data) | How (Function) | Where (Network) | Who (People) | When (Time) | Why (Motivation) |
| --- | --- | --- | --- | --- | --- | --- |
| Scope (Executive) | Material classes of interest | Core value-chain activities | Regions and trade lanes | Key partner types | Planning horizons | Strategic goals |
| Business Model (Owner) | Item, order, shipment entities | Business process model | Logistics network model | Roles and organizations | Master schedule | Business rules, targets |
| System Model (Architect) | Logical data model | Application functions | Distributed system architecture | Access roles | Processing events | Rule specifications |
| Technology Model (Builder) | Physical data model | System design | Network and hardware layout | User interface design | Control structure | Rule design |
| Detailed Representation | Data definitions | Programs, interface code | Network configuration | Security setup | Timing definitions | Rule implementation |
| Functioning Enterprise | Operational data | Running processes | Operating network | Actual users | Live schedules | Observed outcomes |

**Supply chain use.** Use the matrix as a *completeness check*: for every tier-spanning capability, verify that you have artifacts for each relevant cell. For example, if the "Where / Business Model" cell for the Tier-2 network is empty, the organization lacks a documented logistics network model for that tier.

**Limitations.** It prescribes no development process, governance, or migration planning, and rows and columns do not map one-to-one onto tier boundaries.

#### TOGAF

TOGAF is an enterprise architecture standard maintained by The Open Group. Its main components:

- **Architecture Development Method (ADM):** an iterative lifecycle.
- **Architecture Content Framework:** a content meta-model (deliverables, artifacts, building blocks).
- **Enterprise Continuum:** a classification of architecture and solution assets from generic (foundation) to specific (organization-specific).
- **Architecture Repository:** storage for standards, reference models, architecture landscape, and governance logs.
- **Architecture Capability Framework:** guidance for establishing an architecture function (board, compliance, skills).
- **Reference models:** for example, the Technical Reference Model.

The 10th Edition (released 2022) reorganized the standard into a fundamental content portion and a library of series guides [verify current edition details against The Open Group publications].

##### ADM Cycle

```mermaid
flowchart TD
    P["Preliminary<br/>framework and principles"]
    A["A. Architecture Vision"]
    B["B. Business Architecture"]
    C["C. Information Systems Architectures<br/>data and application"]
    D["D. Technology Architecture"]
    E["E. Opportunities and Solutions"]
    F["F. Migration Planning"]
    G["G. Implementation Governance"]
    H["H. Architecture Change Management"]
    R(("Requirements<br/>Management"))
    P --> A --> B --> C --> D --> E --> F --> G --> H
    H -->|"new cycle"| A
    R --- A
    R --- B
    R --- C
    R --- D
    R --- E
    R --- F
    R --- G
    R --- H
```

##### ADM Phases Applied to a Tiered Supply Chain

| Phase | Supply Chain Focus | Typical Deliverables |
| --- | --- | --- |
| Preliminary | Establish architecture governance across partner companies, choose reference models | Architecture principles, tailored framework, partner governance charter |
| A. Vision | Define scope in tiers (for example, OEM through Tier 3), key stakeholders, value proposition | Value-chain diagram, stakeholder map, statement of architecture work |
| B. Business | Process architecture, organizational roles, capability map, performance metrics | SCOR-aligned process model, capability heat map, KPI tree |
| C. Data | Master data, identifiers, event models, data-sharing policies | Logical data model, GS1 identifier strategy, data-sovereignty rules |
| C. Application | ERP, SRM, TMS, WMS, MES, planning, portals, integration | Application portfolio, interface catalog, integration patterns |
| D. Technology | Cloud, networks, edge/OT, identity, messaging platforms | Technology standards catalog, platform diagram |
| E. Opportunities | Identify work packages (for example, supplier onboarding wave, EDI-to-API migration) | Implementation and migration strategy |
| F. Migration | Sequence work packages across partners, plan transitional states | Roadmap, transition architectures |
| G. Governance | Ensure conformance of partner implementations | Architecture contracts, compliance assessments |
| H. Change | Handle new regulations, M&A, supplier changes | Change requests, updated baselines |

##### Architecture Principles Template

TOGAF recommends documenting principles with four attributes: *Name, Statement, Rationale, Implications*.

**Example**

```yaml
principle:
  name: Capture Once, Share Under Policy
  statement: >
    Master and event data are captured at the point of origin
    and shared with downstream and upstream tiers under explicit usage policies.
  rationale:
    - Reduces duplicate entry and reconciliation across tiers
    - Preserves data-owner sovereignty and supports confidentiality
  implications:
    - Each data domain has one accountable owner organization
    - Data-sharing agreements must precede interface activation
    - Sharing mechanisms must enforce policy (for example, data-space connectors)
```

##### Compliance Spectrum

TOGAF's compliance assessment vocabulary is directly usable for assessing partner implementations against a shared reference architecture:

| Level | Meaning (summary) |
| --- | --- |
| Irrelevant | No overlap between the implementation and the specification |
| Consistent | Some features are not implemented but nothing contradicts the specification |
| Compliant | Some features are implemented in addition to those in the specification, with nothing contradicting it |
| Conformant | All specified features are implemented, with possible additional ones |
| Fully conformant | Everything specified is implemented, and nothing else is |
| Non-conformant | Some features contradict the specification |

#### ArchiMate

ArchiMate is an Open Group modeling language for describing enterprise architecture. It is commonly used together with TOGAF because its layers align with ADM domains.

| Layer | Core Elements | Supply Chain Mapping Example |
| --- | --- | --- |
| Strategy | Resource, Capability, Value Stream, Course of Action | Value stream: "Procure-to-Deliver"; capability: "Multi-tier risk sensing" |
| Business | Business Actor, Role, Process, Function, Service, Object | Actor: Tier-1 Supplier; Process: Fulfill Order; Object: Advance Shipping Notice |
| Application | Application Component, Service, Interface, Data Object | Component: Warehouse Management System; Interface: Supplier API |
| Technology | Node, Device, System Software, Network, Artifact | Node: Cloud integration platform; Artifact: EDI translator |
| Physical | Equipment, Facility, Distribution Network, Material | Facility: cross-dock; Distribution Network: regional trucking lanes; Material: steel coil |
| Motivation | Stakeholder, Driver, Goal, Principle, Requirement | Driver: new traceability regulation; Principle: "Capture Once, Share Under Policy" |
| Implementation and Migration | Work Package, Deliverable, Plateau, Gap | Plateau: "Tier-2 on API integration" |

Cross-layer relationships (realization, serving, assignment, flow, triggering) make impact analysis possible. For example: *if the EDI translator artifact is retired, which application services, business processes, and Tier-1 partners are affected?*

#### Government and Defense Frameworks

- **Federal Enterprise Architecture Framework (FEAF):** a U.S. federal framework built around reference models (performance, business, data, application, infrastructure, security in its later formulation) intended to standardize cross-agency architecture and reuse. Relevant to government procurement supply chains.
- **DoDAF:** the U.S. Department of Defense Architecture Framework, organized into viewpoints (for example, All, Capability, Data and Information, Operational, Project, Services, Standards, Systems). It is relevant to defense logistics and sustainment supply chains, where operational views (who needs which materiel, when) are traced to systems views. Related frameworks include the UK MODAF (historical) and NATO Architecture Framework (NAF).

**Practical note.** These frameworks are most valuable when the buyer or regulator mandates them. For commercial multi-tier networks, TOGAF, ArchiMate, and domain reference models are more common [Inference based on typical industry usage rather than a measured survey].

---

### Supply Chain Reference Models and Architectures

#### SCOR (Supply Chain Operations Reference)

SCOR originated at the Supply Chain Council (founded 1996), which later merged into APICS (now ASCM). It provides a standard process vocabulary, metrics, and best practices.

**Classic decomposition (SCOR 12 and earlier):**

| Level | Name | Content |
| --- | --- | --- |
| 1 | Process Types | Plan, Source, Make, Deliver, Return (plus Enable in earlier versions; Orchestrate in later releases) |
| 2 | Process Categories | Configuration choices, for example Make-to-Stock, Make-to-Order, Engineer-to-Order |
| 3 | Process Elements | Detailed steps with inputs, outputs, metrics, and best practices |
| 4 | Implementation | Company-specific activities (outside the standard's scope) |

The SCOR Digital Standard (introduced around 2022) restructured the model into a digitally oriented set of processes (commonly described as Plan, Order, Source, Transform, Fulfill, Return, and Orchestrate) and adds a capability and practice library [version-dependent; consult current ASCM documentation for exact structure].

**Level 1 performance attributes and metrics (SCOR 11/12 era):**

| Attribute | Level 1 Metric |
| --- | --- |
| Reliability | Perfect Order Fulfillment |
| Responsiveness | Order Fulfillment Cycle Time |
| Agility | Upside Supply Chain Flexibility; Upside and Downside Supply Chain Adaptability; Overall Value at Risk |
| Cost | Total Cost to Serve; Cost of Goods Sold |
| Asset Management | Cash-to-Cash Cycle Time; Return on Supply Chain Fixed Assets; Return on Working Capital |

**Cash-to-cash cycle time:**

$$C2C = DIO + DSO - DPO$$

where $DIO$ is days inventory outstanding, $DSO$ is days sales outstanding, and $DPO$ is days payables outstanding.

**Perfect order fulfillment** is the share of orders that are delivered complete, on time, with accurate documentation, and in perfect condition. If the component conditions are treated as statistically independent (an approximation), then for a single node:

$$POF = p_{\text{OTIF}} \cdot p_{\text{doc}} \cdot p_{\text{cond}}$$

For an end-to-end chain of $n$ tiers whose perfect-order events are independent, end-to-end reliability compounds:

$$POF_{\text{chain}} = \prod_{k=1}^{n} POF_k$$

[Inference: independence rarely holds exactly in practice because failures correlate, for example through shared logistics providers or regional events. The product is best treated as a first-order estimate.]

**Using SCOR in a tiered structure.** SCOR models are typically drawn as *thread diagrams* showing process flows between partners. Each tier is modeled with Source and Deliver processes that mirror the neighboring tier's Deliver and Source, forming interfaces that become integration requirements.

#### Global Supply Chain Forum (GSCF) Framework

Developed at Ohio State University, it structures supply chain management around three elements: the **network structure**, the **business processes**, and the **management components**. It defines eight cross-functional processes: customer relationship management, supplier relationship management, customer service management, demand management, order fulfillment, manufacturing flow management, product development and commercialization, and returns management. It is especially useful for relationship architecture across tiers (which tier links are managed, monitored, or merely "non-member").

#### CPFR (Collaborative Planning, Forecasting, and Replenishment)

A collaboration model published by the Voluntary Interindustry Commerce Standards (VICS) body, covering joint business planning, demand and supply management, execution, and analysis. It defines collaboration tasks and data exchanges (for example, shared forecasts and exception handling) that translate into architectural interfaces.

#### GS1 Standards Stack

GS1 supplies identification, data capture, and data sharing standards:

| Layer | Standards | Role |
| --- | --- | --- |
| Identify | GTIN (trade item), GLN (location/party), SSCC (logistic unit) | Globally unique keys for products, parties, and containers |
| Capture | Barcodes (for example, GS1-128, GS1 DataMatrix), RFID/EPC | Encode identifiers on physical items |
| Share | EPCIS (events: what, when, where, why), Core Business Vocabulary (CBV), GS1 EDI/XML messages | Exchange visibility events and business documents |

EPCIS and CBV are published as ISO/IEC standards (19987 and 19988). EPCIS 2.0 added capabilities such as a JSON/JSON-LD binding and a REST API [verify current version details].

#### ISA-95 (IEC 62264) and RAMI 4.0

**ISA-95 functional hierarchy** separates enterprise systems from manufacturing operations and control:

| Level | Function | Typical System |
| --- | --- | --- |
| 4 | Business planning and logistics | ERP, APS |
| 3 | Manufacturing operations management | MES, WMS (in plant context), quality systems |
| 2 | Monitoring and supervisory control | SCADA, HMI |
| 1 | Sensing and manipulating | Sensors, actuators, PLCs |
| 0 | The physical process | Production machinery |

**RAMI 4.0** (Reference Architectural Model Industrie 4.0, DIN SPEC 91345) is a three-axis reference architecture:

- **Layers:** Asset, Integration, Communication, Information, Functional, Business.
- **Life Cycle and Value Stream:** Type and Instance phases of a product or asset (aligned with IEC 62890).
- **Hierarchy Levels:** Product, Field Device, Control Device, Station, Work Centers, Enterprise, Connected World.

The **Asset Administration Shell (AAS)** is the digital representation of an asset in this ecosystem, specified by the Industrial Digital Twin Association. In tiered supply chains, an AAS-style carrier can hold product data (for example, composition and carbon footprint) that moves along the chain with the physical item.

#### Data Space Reference Architectures

- **IDS Reference Architecture Model (International Data Spaces Association):** defines roles (Data Provider, Data Consumer, Broker, Clearing House, Identity Provider), connectors, usage-control concepts, and trust layers for sovereign data exchange.
- **Gaia-X:** a European initiative defining federation services, trust frameworks, and compliance labels for data and cloud ecosystems.
- **Catena-X:** an automotive-focused data ecosystem built on data-space principles. It standardizes use cases (for example, traceability, quality, and supply chain resilience) and relies on connector technology (the Eclipse Dataspace Connector family and the Eclipse Tractus-X open-source project) [verify current component names against project documentation].

The central architectural idea is **data sovereignty**: the data owner keeps control and attaches usage policies that the connector enforces, which is what makes multi-tier sharing acceptable to competitors who share common suppliers.

#### Mapping of Models to Architecture Views

| Concern / View | SCOR | GSCF | GS1 | ISA-95 | RAMI 4.0 | IDS / Catena-X | TOGAF | ArchiMate |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Strategy and capability | Partial | Yes | No | No | Partial | No | Yes | Yes |
| Business process | Yes | Yes | Partial | Partial | Partial | Partial | Yes | Yes |
| Data and semantics | Partial | No | Yes | Partial | Yes | Yes | Yes | Yes |
| Application and integration | No | No | Partial | Yes | Yes | Yes | Yes | Yes |
| Technology and infrastructure | No | No | Partial | Partial | Yes | Yes | Yes | Yes |
| Plant-floor operations | No | No | No | Yes | Yes | No | No | Partial |
| Governance and method | Partial | Partial | No | No | No | Partial | Yes | No |

[Inference: ratings are qualitative and summarize general scope, not formal conformance statements.]

---

### Applying Frameworks to Tiered Structures

#### Layered Combination

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Framework Coverage Across Supply Chain Tiers (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1f2937">Framework Coverage Across Supply Chain Tiers (svg_diagram)</text>

<rect x="170" y="50" width="160" height="36" rx="6" fill="#374151" />
<text x="250" y="73" text-anchor="middle" fill="#ffffff" font-weight="bold">Tier 3</text>
<rect x="340" y="50" width="160" height="36" rx="6" fill="#374151" />
<text x="420" y="73" text-anchor="middle" fill="#ffffff" font-weight="bold">Tier 2</text>
<rect x="510" y="50" width="160" height="36" rx="6" fill="#374151" />
<text x="590" y="73" text-anchor="middle" fill="#ffffff" font-weight="bold">Tier 1</text>
<rect x="680" y="50" width="200" height="36" rx="6" fill="#111827" />
<text x="780" y="73" text-anchor="middle" fill="#ffffff" font-weight="bold">OEM (Tier 0)</text>

<rect x="20" y="100" width="140" height="70" rx="6" fill="#e5e7eb" />
<text x="90" y="130" text-anchor="middle" font-weight="bold" fill="#111827">Process and</text>
<text x="90" y="148" text-anchor="middle" font-weight="bold" fill="#111827">Performance</text>
<rect x="20" y="180" width="140" height="70" rx="6" fill="#e5e7eb" />
<text x="90" y="210" text-anchor="middle" font-weight="bold" fill="#111827">Data and</text>
<text x="90" y="228" text-anchor="middle" font-weight="bold" fill="#111827">Semantics</text>
<rect x="20" y="260" width="140" height="70" rx="6" fill="#e5e7eb" />
<text x="90" y="290" text-anchor="middle" font-weight="bold" fill="#111827">Application and</text>
<text x="90" y="308" text-anchor="middle" font-weight="bold" fill="#111827">Integration</text>
<rect x="20" y="340" width="140" height="70" rx="6" fill="#e5e7eb" />
<text x="90" y="370" text-anchor="middle" font-weight="bold" fill="#111827">Operations and</text>
<text x="90" y="388" text-anchor="middle" font-weight="bold" fill="#111827">Technology</text>
<rect x="20" y="420" width="140" height="70" rx="6" fill="#e5e7eb" />
<text x="90" y="450" text-anchor="middle" font-weight="bold" fill="#111827">Architecture</text>
<text x="90" y="468" text-anchor="middle" font-weight="bold" fill="#111827">Governance</text>

<rect x="170" y="100" width="710" height="70" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="525" y="130" text-anchor="middle" font-weight="bold" fill="#1e3a8a">SCOR: shared process vocabulary, Source-Deliver interfaces, KPIs</text>
<text x="525" y="150" text-anchor="middle" fill="#1e3a8a">Plan / Source / Make (Transform) / Deliver (Fulfill) / Return</text>

<rect x="170" y="180" width="710" height="70" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="525" y="210" text-anchor="middle" font-weight="bold" fill="#14532d">GS1 identifiers and EPCIS events + data-space connectors (IDS / Catena-X style)</text>
<text x="525" y="230" text-anchor="middle" fill="#14532d">Sovereign, policy-controlled data sharing across company boundaries</text>

<rect x="170" y="260" width="160" height="70" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="250" y="290" text-anchor="middle" fill="#78350f" font-weight="bold">Lightweight</text>
<text x="250" y="308" text-anchor="middle" fill="#78350f">portal / spreadsheet</text>
<rect x="340" y="260" width="160" height="70" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="420" y="290" text-anchor="middle" fill="#78350f" font-weight="bold">EDI + basic ERP</text>
<text x="420" y="308" text-anchor="middle" fill="#78350f">(solution architecture)</text>
<rect x="510" y="260" width="160" height="70" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="590" y="290" text-anchor="middle" fill="#78350f" font-weight="bold">ERP + API gateway</text>
<text x="590" y="308" text-anchor="middle" fill="#78350f">(solution architecture)</text>
<rect x="680" y="260" width="200" height="70" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="780" y="290" text-anchor="middle" fill="#78350f" font-weight="bold">TOGAF + ArchiMate EA</text>
<text x="780" y="308" text-anchor="middle" fill="#78350f">(enterprise architecture)</text>

<rect x="170" y="340" width="500" height="70" rx="6" fill="#fce7f3" stroke="#db2777" />
<text x="420" y="370" text-anchor="middle" font-weight="bold" fill="#831843">ISA-95 levels 0-4 and RAMI 4.0 for plants (where manufacturing applies)</text>
<text x="420" y="390" text-anchor="middle" fill="#831843">Asset Administration Shell for product and asset data</text>
<rect x="680" y="340" width="200" height="70" rx="6" fill="#fce7f3" stroke="#db2777" />
<text x="780" y="370" text-anchor="middle" font-weight="bold" fill="#831843">Plants and DCs</text>
<text x="780" y="390" text-anchor="middle" fill="#831843">MES / WMS / TMS</text>

<rect x="170" y="420" width="710" height="70" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="525" y="450" text-anchor="middle" font-weight="bold" fill="#4c1d95">Federated governance: architecture principles, contracts, compliance levels</text>
<text x="525" y="470" text-anchor="middle" fill="#4c1d95">OEM-led architecture board with supplier representation</text>
</svg>

The diagram's key idea: **the process, data, and governance bands are shared across tiers**, while **application and technology bands are tier-specific solution architectures** that must conform to the shared bands.

#### Federation Strategy

A practical approach to multi-enterprise architecture is *federated architecture*:

1. **Shared core (common reference architecture):** process vocabulary, identifiers, event types, security and trust model, KPIs.
2. **Local architectures:** each company keeps its own enterprise and solution architecture, conforming to the shared core at defined interface points.
3. **Conformance tiers:** define integration maturity levels (for example, *Level A: portal*, *Level B: EDI/API*, *Level C: event streaming with data-space connector*) so smaller suppliers have a feasible path.
4. **Architecture contracts:** bind partners to interface and data-quality commitments.
5. **Change protocol:** a controlled way to evolve the shared core without breaking local implementations.

#### Method for Selecting and Combining Frameworks

1. Identify the **dominant concerns** (visibility, resilience, compliance, cost, speed to onboard suppliers).
2. Choose a **method framework** (for example, TOGAF ADM) for governance and roadmap work.
3. Choose a **modeling language** (for example, ArchiMate) to keep artifacts consistent and analyzable.
4. Adopt **domain reference models** relevant to scope (SCOR for processes, GS1 for identifiers, ISA-95 for plants, data-space architecture for cross-company exchange).
5. Define **correspondence rules** (for example, a SCOR Level 3 process element maps to an ArchiMate Business Process, which is realized by specific Application Services).
6. Tailor and document deviations in the architecture repository.

---

### Worked Example: Automotive Seat Assembly Network

**Example**

An OEM wants multi-tier reliability and visibility for a seat assembly program with this structure:

- Tier 0: OEM assembly plant and distribution center (DC)
- Tier 1: Module assembler (seat modules)
- Tier 2: Component fabricator (metal frames, foam inserts)
- Tier 3: Raw material processor (steel coil, chemicals)

#### Step 1: Framework and Reference Selection

| Need | Selected Element | Reason |
| --- | --- | --- |
| Governance and roadmap | TOGAF ADM (tailored) | Iterative method with architecture contracts and compliance reviews |
| Modeling | ArchiMate | Cross-layer impact analysis |
| Process and metrics | SCOR | Shared vocabulary and KPIs for all tiers |
| Identification and events | GS1 (GTIN, GLN, SSCC, EPCIS) | Neutral, widely adopted keys and events |
| Cross-company exchange | Data-space connector architecture | Preserves sovereignty and policy control |
| Plant-level integration | ISA-95 | Clear separation of ERP, MES, and control |

#### Step 2: Measure Reliability and Cash Metrics Across Tiers

The following Python program models each node's perfect-order components and cash-conversion components, then computes node metrics and the compounded end-to-end estimate.

```python
from dataclasses import dataclass
from math import prod

@dataclass(frozen=True)
class TierNode:
    name: str
    tier: int
    on_time_in_full: float
    documentation_accuracy: float
    damage_free: float
    dio: float  # days inventory outstanding
    dso: float  # days sales outstanding
    dpo: float  # days payables outstanding

    @property
    def perfect_order(self) -> float:
        return self.on_time_in_full * self.documentation_accuracy * self.damage_free

    @property
    def cash_to_cash(self) -> float:
        return self.dio + self.dso - self.dpo


network = [
    TierNode("Raw Material Processor", 3, 0.93, 0.98, 0.995, 45, 38, 30),
    TierNode("Component Fabricator",   2, 0.95, 0.99, 0.995, 38, 42, 35),
    TierNode("Module Assembler",       1, 0.97, 0.99, 0.998, 22, 45, 50),
    TierNode("OEM Plant and DC",       0, 0.98, 0.995, 0.999, 30, 40, 60),
]

print(f"{'Node':<26}{'Tier':>5}{'POF':>9}{'C2C(d)':>9}")
for n in network:
    print(f"{n.name:<26}{n.tier:>5}{n.perfect_order:>9.4f}{n.cash_to_cash:>9.1f}")

end_to_end = prod(n.perfect_order for n in network)
weakest = min(network, key=lambda n: n.perfect_order)
print(f"\nEnd-to-end POF (independence assumption): {end_to_end:.4f}")
print(f"Weakest node: {weakest.name} (Tier {weakest.tier})")
```

**Output**

```text
Node                       Tier      POF   C2C(d)
Raw Material Processor        3   0.9068     53.0
Component Fabricator          2   0.9358     45.0
Module Assembler              1   0.9584     17.0
OEM Plant and DC              0   0.9741     10.0

End-to-end POF (independence assumption): 0.7923
Weakest node: Raw Material Processor (Tier 3)
```

**Interpretation.** Even though every node individually exceeds 90%, the compounded chain estimate is about 79%. The weakest node is at Tier 3, which is usually the *least visible* to the OEM. Architecturally, this justifies prioritizing multi-tier visibility interfaces (event sharing and data-quality contracts) toward lower tiers.

#### Step 3: Derive Architecture Decisions

| Finding | Architecture Response |
| --- | --- |
| Tier-3 reliability is the lowest | Add EPCIS event capture and shared early-warning view at Tier 3, with a Level A (portal) integration option |
| Tier-3 cash-to-cash is longest (53 days) | Evaluate supply chain finance integration and shared inventory visibility (policy-governed) |
| Compounding reduces chain reliability | Create an architecture capability "multi-tier risk sensing" and define KPIs at each hand-off |
| Heterogeneous system maturity | Define conformance levels A/B/C and migration waves in the TOGAF Phase F roadmap |

---

### Selection and Tailoring Criteria

| Criterion | Questions | Guidance |
| --- | --- | --- |
| Scope | Single enterprise, partner group, or industry ecosystem? | Use EA frameworks for enterprise scope, domain reference architectures and data-space models for ecosystem scope |
| Governance reach | Can one party mandate standards? | If yes, prescriptive contracts and compliance reviews work; if no, use consortium standards and voluntary conformance |
| Maturity spread | How varied are partner capabilities? | Offer multiple integration levels and gradual adoption paths |
| Regulatory context | Are specific frameworks mandated (for example, in defense contracting)? | Follow the mandated framework and map other models into it |
| Industry convention | Is there an established sector ecosystem? | Prefer existing sector standards over proprietary alternatives to reduce partner burden |
| Tooling and skills | What modeling tools and skills exist? | Choose a minimal viable subset; avoid framework completeness for its own sake |
| Time horizon | Tactical fix or multi-year transformation? | Lightweight tailoring for tactical work; full ADM cycles for transformation |

---

### Common Pitfalls and Anti-Patterns

- **Framework worship:** producing every artifact of a framework without linking them to stakeholder decisions.
- **Treating a reference architecture as a design:** copying it directly without tailoring to constraints.
- **Ignoring tier boundaries:** designing as if all tiers can adopt the OEM's technology stack.
- **Metrics without architecture:** adopting SCOR KPIs without defining the data, events, and systems that supply them.
- **Semantic drift:** partners using the same term (for example, "delivery date") for different events.
- **Single-version lock-in:** failing to plan for evolution of reference models and standards (SCOR, EPCIS, and data-space specifications all evolve).
- **No governance mechanism:** shared architecture without an architecture board, conformance checks, or change protocol decays quickly.
- **Over-centralization:** forcing all data into a central repository when data-sovereignty concerns favor federated exchange.

**Disclaimer on behavior.** The behavior and applicability of frameworks, standards, versions, and regulations described here may vary by edition, industry, region, and implementation. Verify details against the current official publications before adopting them in a contractual or compliance setting.

---

**Conclusion**

Enterprise architecture frameworks provide the method, taxonomy, and governance to organize architecture work, while reference models and reference architectures provide reusable domain content. In tiered supply chains, the two must be combined and extended: a shared core (process vocabulary, identifiers, event models, trust and policy mechanisms, KPIs) governed in a federated way, and tier-specific solution architectures that conform to that core. The strongest designs select a small, coherent set of frameworks, define correspondence rules among them, and measure architecture value through supply chain outcomes such as reliability, cycle time, and resilience.

**Related Topics**

- Architecture views and viewpoints (business, information, application, technology, security) for supply chains
- Architecture principles and decision records
- SCOR process modeling and thread diagrams
- Multi-tier visibility and supplier mapping
- Master data and identifier strategies (GS1)
- Event-driven architecture and EPCIS implementation
- Data sovereignty and data-space connectors
- Integration patterns for heterogeneous partner maturity (EDI, API, event streaming)
- ISA-95 and Industry 4.0 integration (RAMI 4.0, Asset Administration Shell)
- Architecture governance, compliance reviews, and architecture contracts
- Capability-based planning and roadmapping with ArchiMate
- Supply chain resilience and risk-sensing architecture