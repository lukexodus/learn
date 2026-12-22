## Data Governance and Ownership


### Overview

**Data governance** is the system of decision rights, accountabilities, policies, standards, processes, and controls that determines how an organization's data is defined, produced, protected, shared, retained, and retired. **Data ownership** is the part of governance that assigns a named, accountable party to each data asset. That party makes the decisions about the data and answers for its quality, protection, and use.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, governance has to span two cultures:

- **IT**, which prioritizes confidentiality and analytics value.
- **OT (Operational Technology)**, which prioritizes safety, availability, and deterministic behavior.

Data in a CPS is not only descriptive. Setpoints, recipes, PLC programs, and tag mappings can change the behavior of physical equipment, so a governance failure can become a safety incident, a quality escape, or a production loss.

**Key Points**

- Governance sets **who decides** (decision rights). Data management executes **what is done** (operations). Governance without execution is paperwork, and execution without governance is drift.
- Ownership means **accountability**, not necessarily legal property. In many jurisdictions, raw machine data is not property in the strict sense. Rights are established through contract, intellectual property, trade-secret protection, privacy law, and sector regulation, so Industry 4.0 programs speak of **data rights** and **data holders** as well as owners. This is general information, not legal advice.
- CPS governance must cover **multi-party data**: machine builders, operators, integrators, cloud providers, and service companies all touch the same data.
- Controls that affect physical behavior (recipes, setpoints, tag mappings, PLC logic) need **management-of-change (MoC)** discipline, not only IT approval workflows.
- Governance is most effective when automated: classification, access policy, data contracts, and quality rules are enforced as **code** in pipelines and platforms.
- Success is measured with operational indicators such as ownership coverage, policy compliance, issue resolution time, and time-to-access.

### Terminology

| Term | Meaning | CPS illustration |
| --- | --- | --- |
| **Data governance** | Decision rights and accountability framework for data | Council approves the plant's data classification policy |
| **Data management** | The operational execution of data practices (modeling, quality, integration, storage) | Platform team runs the historian pipeline |
| **Data owner** | Accountable business or engineering role for a data domain or asset | Reliability Manager owns vibration and condition data |
| **Data steward** | Responsible for day-to-day quality, definitions, and issue handling | Reliability engineer maintains tag descriptions and resolves bad-quality data |
| **Data custodian** | Operates the technical infrastructure that holds and moves data | Platform and OT network team |
| **Data producer** | Generates or captures data | PLC, SCADA, MES, ERP, inspection station |
| **Data consumer** | Uses data under granted rights | Analytics team, digital twin, external service provider |
| **Data holder** | Party with the legal or technical ability to make data available (term used in the EU Data Act) | Machine manufacturer hosting telemetry in its cloud |
| **Data controller / processor** | Privacy-law roles for personal data (for example under GDPR) | Operator is controller of employee login records, cloud vendor is processor |
| **Data product** | A governed, documented, discoverable dataset with an accountable owner and defined service levels | "Line 2 pump condition features" with an SLA |
| **Data contract** | A formal, machine-readable agreement between producer and consumer on schema, semantics, quality, and terms | See the YAML example below |
| **Metadata** | Data describing data (schema, lineage, owner, classification) | Catalog entry for a tag |
| **Master data** | Core shared entities such as assets, materials, and locations, usually governed through **Master Data Management (MDM)**, the discipline that maintains one trusted version of each entity | Asset identity records for pumps |

### Why It Matters for CPS and Industry 4.0

| Governance gap | Typical consequence | Governance response |
| --- | --- | --- |
| No owner for sensor and tag data | Bad data persists, analytics distrusted | Named owner and steward per data domain |
| Recipes or setpoints edited without approval trail | Quality drift, safety risk, audit findings | MoC workflow plus versioned configuration data with approvals |
| Vendor remote access to production data without defined terms | Uncontrolled data egress, IP exposure | Data sharing agreements, brokered access, logged sessions |
| Historian compression and retention set ad hoc | Evidence for investigations is missing or altered | Retention and compression treated as governed decisions with owner sign-off |
| Unclear rights over machine-generated data between builder and operator | Disputes, blocked analytics, lock-in | Contract clauses covering access, usage, derived data, and exit |
| Operator IDs captured in HMI logs, video, or wearables | Privacy exposure | Purpose limitation, minimization, retention limits |
| Models trained on unlabeled or unapproved data | Unexplainable or non-compliant AI behavior | Dataset documentation, lineage, and approval before training use |
| Data silos with inconsistent definitions (for example "downtime") | KPIs disagree across plants | Business glossary and certified metric definitions |

### Scope of Governance

Governance spans several interlocking knowledge areas, consistent with the DAMA-DMBOK2 view of data management:

| Area | Governance concern | CPS-specific emphasis |
| --- | --- | --- |
| Strategy and policy | Objectives, principles, risk appetite | Safety and availability as first-order principles |
| Roles and ownership | Decision rights, RACI | IT/OT role split, multi-party ownership |
| Classification and protection | Sensitivity levels, handling rules | Process IP, safety-relevant data, export-controlled technical data |
| Access and security | Authentication, authorization, audit | IEC 62443 zones and conduits, vendor access |
| Data quality | Rules, measurement, remediation | Sensor quality codes, calibration status, timestamp integrity |
| Metadata and lineage | Catalog, glossary, provenance | Tag-to-asset binding, signal derivation chains |
| Lifecycle and retention | Creation to disposal | Time-series tiering, regulated batch records |
| Sharing and monetization | Internal and external exchange terms | Data spaces, supplier and customer exchange |
| Privacy and ethics | Personal data handling, responsible AI | Worker data, video analytics, AI-assisted decisions |
| Change control | Approval of changes to governed assets | Configuration data that drives machine behavior |
| Compliance and audit | Evidence and reporting | Sector regulations, cybersecurity directives |

### Frameworks, Standards, and Regulations

The table is a high-level orientation. Legal and regulatory summaries are not legal advice, and applicability, scope, and dates vary by jurisdiction and sector, so verify against current official texts.

| Source | Relevance |
| --- | --- |
| **DAMA-DMBOK2** | Vendor-neutral body of knowledge: governance, quality, metadata, master data, and related areas |
| **DCAM** (EDM Council) | Capability assessment model for data management and governance |
| **CMMI Data Management Maturity (DMM)** | Maturity model for data management practices |
| **ISO/IEC 38505-1** | Applies IT governance principles (evaluate, direct, monitor) to data at the governing-body level |
| **ISO 8000 family** | Data quality and master data quality concepts |
| **ISO/IEC 5259 series** | Data quality for analytics and machine learning |
| **ISO/IEC 11179** | Metadata registry concepts for naming and defining data elements |
| **ISO/IEC 27001 / 27002** | Information security management system and controls |
| **IEC 62443 series** | Industrial automation and control system security. Part 2-1 defines security program requirements for **asset owners**. Part 3-3 defines system security requirements built on seven foundational requirements. Part 4-x covers supplier lifecycle and component requirements |
| **NIST SP 800-82** | Guide to operational technology security |
| **NIST Cybersecurity Framework** | Outcome-based cybersecurity governance functions |
| **ISA-95 / IEC 62264** | Enterprise-control integration models and hierarchy levels useful for scoping ownership domains |
| **21 CFR Part 11 / EU GMP Annex 11 and ALCOA+** | Electronic records integrity expectations in regulated manufacturing. ALCOA+ stands for Attributable, Legible, Contemporaneous, Original, Accurate, plus Complete, Consistent, Enduring, Available |
| **GDPR and national privacy laws** | Personal data in operations (access logs, operator actions, video) |
| **EU Data Governance Act and EU Data Act** | Rules on data sharing and intermediaries. The Data Act addresses access to data generated by connected products and related services, and it has applied since September 2025 |
| **EU NIS2 Directive and Cyber Resilience Act** | Cybersecurity obligations for essential and important entities, and for products with digital elements |
| **EU AI Act** | Data governance requirements for high-risk AI systems, among other obligations, with phased application dates |
| **W3C ODRL, IDSA / Eclipse Dataspace Components, Gaia-X, Catena-X** | Machine-readable usage policies and data space architectures for sovereign inter-company exchange |

### Governance Operating Model

(svg_diagram) The diagram shows a common three-tier model. Policy and priorities flow down, while metrics and escalations flow up.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-labelledby="govTitle">
<title id="govTitle">Data Governance Operating Model (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#fafafa" stroke="#cccccc" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222">Data Governance Operating Model (svg_diagram)</text>
<rect x="40" y="44" width="820" height="84" rx="8" fill="#fff8e1" stroke="#b8860b" stroke-width="2" />
<text x="450" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222">Strategic: Data Governance Council</text>
<text x="450" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Executive sponsor, CDO, CISO, plant and OT leadership, Legal and DPO</text>
<text x="450" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Sets principles, policies, risk appetite, priorities, and arbitrates conflicts</text>
<line x1="300" y1="128" x2="300" y2="158" stroke="#444" stroke-width="1.5" marker-end="url(#garr)" />
<text x="310" y="148" font-family="Arial, sans-serif" font-size="11" fill="#333">policies, standards</text>
<line x1="600" y1="158" x2="600" y2="130" stroke="#444" stroke-width="1.5" marker-end="url(#garr)" />
<text x="610" y="148" font-family="Arial, sans-serif" font-size="11" fill="#333">metrics, escalations</text>
<rect x="40" y="160" width="820" height="116" rx="8" fill="#f3f9f1" stroke="#4a8a4a" stroke-width="2" />
<text x="450" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222">Tactical: Domain Data Owners and Councils</text>
<rect x="60" y="198" width="180" height="60" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="150" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Production Domain</text>
<text x="150" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">recipes, process data</text>
<rect x="260" y="198" width="180" height="60" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="350" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Maintenance and Assets</text>
<text x="350" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">condition, work history</text>
<rect x="460" y="198" width="180" height="60" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="550" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Quality and Product</text>
<text x="550" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">inspection, genealogy</text>
<rect x="660" y="198" width="180" height="60" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="750" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Supply and Partners</text>
<text x="750" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">suppliers, shared data</text>
<line x1="300" y1="276" x2="300" y2="304" stroke="#444" stroke-width="1.5" marker-end="url(#garr)" />
<text x="310" y="296" font-family="Arial, sans-serif" font-size="11" fill="#333">rules, definitions</text>
<line x1="600" y1="304" x2="600" y2="278" stroke="#444" stroke-width="1.5" marker-end="url(#garr)" />
<text x="610" y="296" font-family="Arial, sans-serif" font-size="11" fill="#333">issues, change requests</text>
<rect x="40" y="306" width="820" height="116" rx="8" fill="#e8f0fe" stroke="#4a6fa5" stroke-width="2" />
<text x="450" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222">Operational: Execution Roles</text>
<rect x="60" y="344" width="180" height="60" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="150" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Data Stewards</text>
<text x="150" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">quality, glossary</text>
<rect x="260" y="344" width="180" height="60" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="350" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Data Custodians</text>
<text x="350" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">platform, security</text>
<rect x="460" y="344" width="180" height="60" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="550" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Data Producers</text>
<text x="550" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">PLC, SCADA, MES, ERP</text>
<rect x="660" y="344" width="180" height="60" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="750" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Data Consumers</text>
<text x="750" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">analytics, twins, partners</text>
<rect x="40" y="432" width="820" height="28" rx="5" fill="#f0e8fe" stroke="#6a4aa5" />
<text x="450" y="451" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Enablers: Catalog and Lineage | Policy-as-Code | DQ Monitoring | Audit and Access Logs</text>
</svg>

#### Governance Bodies

| Body | Typical members | Mandate | Cadence |
| --- | --- | --- | --- |
| **Data Governance Council** | Executive sponsor, CDO or equivalent, CISO, OT/plant leadership, Legal, DPO | Approve policy, resolve cross-domain conflicts, fund priorities | Quarterly |
| **Domain Data Councils** | Domain owners, stewards, key consumers | Domain definitions, quality targets, backlog | Monthly |
| **Data Stewardship Working Group** | Stewards across domains | Harmonize glossary, share practices, review issues | Bi-weekly |
| **OT Change Advisory Board** | Process engineers, control engineers, safety, security | Approve changes to control-relevant configuration data | Per change or weekly |
| **Architecture and Standards Forum** | Architects, platform leads | Technical standards, reference models, tooling | Monthly |

### Roles and Responsibilities

| Role | Accountable for | Does not do |
| --- | --- | --- |
| **Executive Sponsor** | Mandate, funding, removing organizational blockers | Day-to-day data decisions |
| **Chief Data Officer (or equivalent)** | Governance program, policy framework, maturity | Own every domain's data |
| **Data Owner** | Defines purpose, approves access, sets quality and retention requirements, accepts risk for the domain | Operate the platform |
| **Data Steward** | Definitions, quality monitoring, issue triage, metadata upkeep | Approve policy exceptions alone |
| **Data Custodian** | Storage, backup, security controls, availability, technical enforcement | Decide who may use the data |
| **OT Data Owner / Process Owner** | Correctness and change control of data that drives machine behavior | Replace the safety function owner |
| **Safety Engineer** | Confirms that data changes do not compromise safety functions | Own business analytics data |
| **CISO / Security Lead** | Security policy, zone and conduit design, monitoring | Decide business use |
| **Data Protection Officer** | Personal data compliance advice and oversight | Run operational systems |
| **Producer** | Capturing data correctly, honoring contracts | Redefine semantics unilaterally |
| **Consumer** | Using data within granted purpose and terms | Re-share beyond granted rights |

IEC 62443 uses its own role vocabulary, with **asset owner**, **system integrator**, **product supplier**, and **service provider**, and it assigns security responsibilities among them. Governance programs map these roles onto the data roles above so that security accountability and data accountability stay aligned.

#### RACI Matrix (R = Responsible, A = Accountable, C = Consulted, I = Informed)

| Activity | Owner | Steward | Custodian | Security | Safety | Council |
| --- | --- | --- | --- | --- | --- | --- |
| Define data domain and purpose | A | R | C | C | C | I |
| Classify data asset | A | R | C | C | C | I |
| Approve access request (Confidential) | A | R | I | C | I | I |
| Define quality rules and thresholds | A | R | C | I | C | I |
| Change recipe or setpoint set | A | C | R | C | C | I |
| Set retention and compression policy | A | C | R | C | I | I |
| Share data with external partner | A | R | R | C | I | I |
| Grant policy exception | C | C | I | C | C | A |
| Respond to data incident | A | R | R | R | C | I |

### Ownership Models

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Centralized** | One central team owns and manages most data | Consistency, simple accountability | Bottleneck, weak domain knowledge |
| **Domain-oriented (federated)** | Domain teams own their data and publish it as governed **data products**. Central team provides standards and platform | Domain expertise, scales across plants | Requires strong standards and platform self-service |
| **Hub-and-spoke** | Central governance office with domain-embedded stewards | Balance of control and proximity | Role ambiguity if mandates are unclear |
| **Contractual multi-party** | Ownership and usage rights allocated by agreements between companies | Fits supply chains and equipment-as-a-service | Complex negotiation, enforcement depends on technical controls |

Brownfield industrial organizations frequently adopt a federated model, with central policy and platform and domain-level ownership [Inference].

#### Ownership Principles

1. **Every data asset has exactly one accountable owner.** Co-ownership dilutes accountability. Multiple parties may hold rights, but one role is accountable.
2. **Owners are roles, not individuals.** Assign to a role (for example "Reliability Manager") so ownership survives personnel changes.
3. **Ownership follows decision authority.** The owner should hold the budget or authority to act on quality and access decisions.
4. **Ownership of a source does not imply ownership of derivatives.** Derived datasets, features, and models need explicit ownership decisions.
5. **Custody is separate from ownership.** The team that runs the historian is not automatically the owner of the data inside it.

### Ownership of Machine-Generated Data

Data produced by machines sits where several interests meet: the **operator** running the equipment, the **manufacturer** of the equipment, the **integrator**, **service providers**, and sometimes the **end customer** of the product being made.

| Concern | Typical question | Mechanism for resolution |
| --- | --- | --- |
| Access | Can the operator retrieve raw data from the machine? | Contract terms, statutory access rights where they apply (for example the EU Data Act for connected products) |
| Usage | May the manufacturer use operating data to improve its products? | Contractual licensing with defined purposes |
| Derived data | Who controls analytics results and trained models? | Explicit clauses on derivatives and model rights |
| Confidentiality | Does the data reveal the operator's process know-how? | Trade secret protections, aggregation or filtering before sharing |
| Portability and exit | What happens to data on service termination? | Export format, deletion certification, transition period |
| Liability | Who is liable for decisions based on shared data? | Allocation in service agreements |

**Contract checklist for multi-party data arrangements**

- Data scope, formats, and interfaces (for example OPC UA, MQTT topics, file exports)
- Purpose limitation and permitted uses, including secondary uses
- Rights over derived data, aggregated data, and models
- Confidentiality, trade-secret handling, and security obligations (referencing IEC 62443 or ISO/IEC 27001 where appropriate)
- Quality and availability commitments, and timestamp and unit conventions
- Retention, deletion, and return on termination
- Sub-processing and onward transfer conditions
- Audit rights and incident notification duties
- Regulatory compliance responsibilities per party

### Ownership Assignment for CPS Data Categories

| Data category | Typical owner role | Typical steward | Key governance concerns |
| --- | --- | --- | --- |
| Process telemetry (temperature, pressure, flow) | Process owner or production manager | Process engineer | Quality codes, retention, compression, safety relevance |
| Condition monitoring data | Reliability manager | Reliability engineer | Asset binding, sampling rates, vendor sharing |
| Alarms and events | Operations manager | Control room lead | Alarm rationalization, evidence retention |
| Recipes, setpoint sets, parameters | Process engineering manager (OT data owner) | Process engineer | MoC, version control, approvals |
| PLC/DCS programs and backups | Control systems owner | Control engineer | Integrity, access control, change history |
| Production orders and genealogy | Production manager | MES administrator | Traceability, regulatory records |
| Quality inspection results | Quality manager | Quality engineer | Record integrity (ALCOA+), retention |
| Product design and engineering data | Engineering or product manager | PLM administrator | IP protection, export control |
| Energy and utilities data | Energy manager | Energy analyst | Billing relevance, reporting obligations |
| Personnel and qualification data | HR lead | HR analyst | Privacy, purpose limitation |
| Supplier and customer data | Procurement or sales lead | Master data steward | Contracts, compliance |
| Digital twin models | Domain owner of the represented asset | Twin engineer | Version, fidelity, lifecycle |
| Trained ML models and datasets | Analytics product owner | ML engineer | Provenance, bias, approval for use |

### Policy Framework

Governance documentation forms a hierarchy. Each layer is more specific and more frequently updated than the one above.

| Layer | Content | Example |
| --- | --- | --- |
| **Principles** | Enduring statements of intent | "Safety and availability take precedence over analytics convenience" |
| **Policies** | Mandatory rules at the organizational level | Data Classification Policy, Data Retention Policy, Data Sharing Policy |
| **Standards** | Specific measurable requirements | "All production telemetry tags carry a mapped asset ID and engineering unit" |
| **Procedures** | Step-by-step operations | Access request workflow, MoC procedure for recipe changes |
| **Guidelines** | Recommended practices | Naming conventions, modeling tips |

Each policy should state its **purpose, scope, roles, requirements, exception process, enforcement, review cycle, and owner**. A policy without an owner and a review date is an incomplete policy.

### Data Classification

Classification determines handling rules. OT environments add criteria beyond confidentiality.

| Level | Description | Example CPS data | Baseline handling |
| --- | --- | --- | --- |
| **Public** | Approved for release | Published product datasheets | No restriction |
| **Internal** | General business use | Aggregated OEE by plant | Authenticated access, no external sharing without approval |
| **Confidential** | Disclosure harms competitiveness or operations | Detailed process parameters, supplier terms | Role-based access, encryption in transit and at rest, logged access |
| **Restricted** | Severe harm if disclosed or altered | Proprietary recipes, PLC logic, safety system configuration, personal sensitive data | Named access, strong authentication, change approvals, enhanced monitoring |

Additional **handling attributes** commonly attached to the level:

- **Safety-relevant** flag: changes require safety review.
- **Control-relevant** flag: data that can alter machine behavior, requiring MoC.
- **Personal data** flag: triggers privacy controls.
- **Export-controlled** flag: technical data subject to trade restrictions.
- **Regulated record** flag: subject to record integrity and retention rules.

A weighted **criticality score** can prioritize governance effort:

$$S = w_s\,s_{\text{safety}} + w_c\,s_{\text{conf}} + w_o\,s_{\text{ops}} + w_r\,s_{\text{reg}}, \qquad \sum w = 1$$

where each $s$ is a rating (for example 1 to 5) and the weights reflect organizational priorities. Typical risk framing multiplies likelihood and impact:

$$R = L \times I$$

### Access and Security Alignment

Governance defines **who should have access and why**. Security architecture enforces it.

| Concern | Governance decision | Technical enforcement |
| --- | --- | --- |
| Authentication and authorization | Which roles may read or write which classes of data | Identity provider, RBAC and ABAC policy engines |
| Least privilege | Minimal access for the purpose | Time-bound grants, scoped service accounts |
| Segmentation | Where data may flow between plant levels and IT | IEC 62443 **zones and conduits**, DMZ, data diodes where justified |
| Vendor and remote access | Terms and oversight of third-party access | Brokered access, session recording, approval workflow |
| Integrity | Protection against unauthorized alteration | Signing, hashes, write-once storage for evidence data |
| Monitoring and audit | What is logged and for how long | Central log collection, tamper-evident storage |
| Recertification | Periodic review of access rights | Scheduled access reviews with owner attestation |

IEC 62443-3-3 organizes system requirements around seven **foundational requirements**: identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability. Governance policies commonly map onto them when defining required security levels per zone.

**OT-specific considerations**

- Availability and safety constraints often limit patching, agents, and active scanning, so governance must accept compensating controls.
- Legacy protocols may lack authentication, so segmentation and monitoring carry more of the burden.
- Controls must not introduce latency or failure modes into safety-relevant paths. Validate with the safety function owner.
- Edge filtering can enforce **data minimization**: only necessary signals leave the plant.

### Data Lifecycle and Retention

| Stage | Governance questions |
| --- | --- |
| Creation and capture | Is the source authorized? Are semantics and units defined? Is the timestamp source defined? |
| Ingestion and storage | Is classification applied? Is the owner assigned? |
| Use | Does the use match the permitted purpose? |
| Sharing | Is there an agreement, and are controls in place? |
| Archival | Is the archive format durable and retrievable? |
| Disposal | Is deletion verified, and are legal holds respected? |

**Retention decisions for time-series data are governance decisions.** Raw sampling rate, compression (for example deadband or swinging-door algorithms), downsampling, and tiering change what evidence exists later. Compression can remove detail that an incident investigation would need.

A rough volume estimate supports retention planning:

$$V = N_{\text{tags}} \times f \times b \times T$$

where $N_{\text{tags}}$ is the number of tags, $f$ the sampling frequency in samples per second, $b$ the bytes per sample, and $T$ the duration in seconds.

**Example** (illustrative figures, uncompressed):

For 50,000 tags at 1 Hz and 16 bytes per sample over one day ($T = 86{,}400$ s):

$$V = 50{,}000 \times 1 \times 16 \times 86{,}400 = 6.912 \times 10^{10}\ \text{bytes} \approx 69.1\ \text{GB/day}$$

Over a year this is roughly 25 TB of raw data. Actual footprints depend on compression, database engine, and metadata overhead.

| Tier | Typical content | Typical governance rule [Inference: values are examples, set by owner and regulation] |
| --- | --- | --- |
| Hot | Recent raw data for operations | Days to weeks, full resolution |
| Warm | Downsampled or compressed history | Months to years, reduced resolution |
| Cold/archive | Regulated records, incident evidence, aggregated history | Years, per regulation and legal advice |

Regulated environments may require records to satisfy **ALCOA+** and retention periods set by regulation. Legal holds override routine deletion.

### Data Quality Governance

Quality is governed through **targets set by owners** and **measured by stewards**.

| Dimension | CPS-specific consideration | Example rule |
| --- | --- | --- |
| Completeness | Gaps from network loss or device downtime | Completeness at least 99% per day for critical tags |
| Validity | Range, type, and unit conformance | Pressure value within sensor range, unit is a pressure unit |
| Accuracy | Calibration and drift | Calibration date within allowed interval |
| Timeliness | Latency from source to consumer | End-to-end latency below the agreed SLA |
| Consistency | Same quantity across systems | Same asset ID and unit in historian and CMMS |
| Provenance quality | Trust in source and timestamp | Device or gateway timestamp source documented |

Industrial protocols often carry **quality status** with each value. OPC UA, for instance, attaches a StatusCode (conceptually Good, Uncertain, or Bad) to values. Governance policy should state how consumers must treat non-Good values (excluded, flagged, or interpolated) so analytics do not silently ingest unreliable readings.

A composite quality score can be reported per data product:

$$Q = \sum_{k} w_k\, q_k, \qquad \sum_k w_k = 1$$

### Metadata, Catalog, and Lineage

| Capability | Purpose | Examples |
| --- | --- | --- |
| **Business glossary** | Shared definitions of terms and metrics | A certified definition of "unplanned downtime" |
| **Data catalog** | Discoverability, ownership, classification, quality status | OpenMetadata, DataHub, Apache Atlas (capabilities vary by product and version) |
| **Lineage** | Trace data from source through transformations to consumers | OpenLineage events, W3C PROV concepts |
| **Technical metadata** | Schemas, tags, units, sampling rates | Historian tag registry, OPC UA information models |
| **Operational metadata** | Freshness, volumes, job status | Pipeline monitors |

Lineage is essential for impact analysis ("which dashboards break if this tag changes?"), regulatory evidence, and AI traceability.

### Data Contracts

A **data contract** turns governance agreements into a machine-checkable artifact between producer and consumer. The structure below is illustrative. Open specifications exist (for example the Open Data Contract Standard), and field names vary by specification and version.

**Example**

```yaml
contract:
  id: urn:example:contract:line2-pump-vibration
  version: 1.2.0
  status: active
  owner:
    role: Reliability Manager
    contact: reliability@example.com
  steward: Reliability Engineering Lead
  custodian: Plant Data Platform Team
  classification: Internal
  purpose: Condition monitoring and predictive maintenance
  schema:
    - name: entity_uid
      type: string
      required: true
    - name: ts
      type: timestamp
      required: true
      description: Source timestamp in UTC, clock source documented
    - name: vibration_rms
      type: float
      unit: mm/s
      required: true
      valid_range: [0.0, 50.0]
    - name: quality
      type: string
      enum: [Good, Uncertain, Bad]
  quality_sla:
    completeness_min: 0.99
    max_latency_seconds: 5
  retention:
    raw_days: 90
    downsampled_1min_days: 730
  access:
    allowed_roles: [reliability_engineer, data_scientist]
    external_sharing: false
  change_policy:
    breaking_change_notice_days: 30
```

Contracts are validated in CI/CD and at ingestion. A producer that breaks the schema or violates an SLA triggers an alert to the owner and steward rather than silently corrupting downstream consumers.

### Policy-as-Code

Policies are easier to audit and apply consistently when expressed as code evaluated by a policy engine. The following sketch uses Open Policy Agent's Rego language. Syntax and available keywords differ between OPA versions, so verify against the version you deploy.

**Example**

```rego
package cps.data_access

import rego.v1

default allow := false

levels := {"Public": 0, "Internal": 1, "Confidential": 2, "Restricted": 3}

# Read: same domain and sufficient clearance
allow if {
    input.action == "read"
    input.user.domain == input.asset.domain
    levels[input.user.clearance] >= levels[input.asset.classification]
}

# Read: low-sensitivity data is open to authenticated users
allow if {
    input.action == "read"
    input.user.authenticated == true
    input.asset.classification in {"Public", "Internal"}
}

# Write: control-relevant data requires OT data owner role and an approved MoC ticket
allow if {
    input.action == "write"
    input.asset.control_relevant == true
    "ot_data_owner" in input.user.roles
    input.change.moc_ticket != ""
    input.change.approved == true
}
```

Sample input:

```json
{
  "action": "write",
  "user": {"roles": ["ot_data_owner"], "domain": "Production", "clearance": "Restricted", "authenticated": true},
  "asset": {"classification": "Restricted", "domain": "Production", "control_relevant": true},
  "change": {"moc_ticket": "MOC-2026-0412", "approved": true}
}
```

**Output**

```json
{ "allow": true }
```

If `approved` were `false` or the ticket empty, no rule would match and the default `false` would apply. Every decision should also be logged for audit.

### Governance Compliance Audit

The following standard-library Python sketch audits a registry of data assets for governance completeness and reports coverage metrics. Production implementations would read from a catalog or registry service.

**Example**

```python
from __future__ import annotations
from dataclasses import dataclass
from datetime import date

@dataclass
class DataAsset:
    name: str
    domain: str
    owner: str | None
    steward: str | None
    classification: str | None
    retention_days: int | None
    review_due: date | None

TODAY = date(2026, 10, 6)
REQUIRED = ["owner", "steward", "classification", "retention_days"]

assets = [
    DataAsset("line2.pump.vibration", "Maintenance", "reliability_mgr",
              "rel_eng_lead", "Internal", 730, date(2027, 1, 15)),
    DataAsset("line2.recipe.setpoints", "Production", "process_eng_mgr",
              "process_eng_lead", "Confidential", 3650, date(2026, 9, 1)),
    DataAsset("hr.operator.certifications", "HR", None,
              "hr_analyst", "Restricted", 1825, date(2027, 3, 1)),
    DataAsset("plant1.energy.meter", "Energy", "energy_mgr",
              None, None, None, None),
]

def audit(a: DataAsset) -> list[str]:
    findings = [f"missing:{f}" for f in REQUIRED if getattr(a, f) is None]
    if a.review_due is None:
        findings.append("missing:review_due")
    elif a.review_due < TODAY:
        findings.append("review_overdue")
    return findings

total = len(assets)
for a in assets:
    f = audit(a)
    print(f"{a.name:<30} {'OK' if not f else ', '.join(f)}")

owned = sum(1 for a in assets if a.owner)
compliant = sum(1 for a in assets if not audit(a))
print(f"Ownership coverage: {owned / total:.0%}")
print(f"Fully compliant: {compliant / total:.0%}")
```

**Output**

```text
line2.pump.vibration           OK
line2.recipe.setpoints         review_overdue
hr.operator.certifications     missing:owner
plant1.energy.meter            missing:steward, missing:classification, missing:retention_days, missing:review_due
Ownership coverage: 75%
Fully compliant: 25%
```

An asset without an owner cannot have its access requests approved or its quality issues resolved, which is why ownership coverage is usually the first KPI a governance program drives toward 100%.

### Workflows

#### Access and Sharing Request

```mermaid
flowchart TD
    A[Access or Sharing Request] --> B{Asset Classified?}
    B -->|No| C[Route to Steward for Classification]
    C --> B
    B -->|Yes| D{Classification Level}
    D -->|Public or Internal| E[Auto-approve via Policy-as-Code]
    D -->|Confidential| F[Data Owner Approval]
    D -->|Restricted or Safety-Relevant| G[Owner + Security + Legal Approval]
    E --> H[Provision Time-Bound Access]
    F --> H
    G --> H
    H --> I[Log to Audit Trail]
    I --> J[Periodic Access Recertification]
    J -->|Not recertified| K[Revoke Access]
    J -->|Recertified| H
```

#### Data Issue Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Reported
    Reported --> Triaged: steward reviews
    Triaged --> Rejected: not a defect
    Triaged --> Assigned: root cause owner identified
    Assigned --> Remediated: fix applied
    Remediated --> Verified: quality rule passes
    Verified --> Closed
    Verified --> Assigned: recurrence
    Rejected --> [*]
    Closed --> [*]
```

#### Management of Change for Control-Relevant Data

Data that alters machine behavior should follow a controlled path rather than a general IT approval path:

1. **Request**: the change is described with purpose, affected assets, and risk.
2. **Impact assessment**: process, safety, security, and quality implications are reviewed.
3. **Approval**: the OT data owner and the required reviewers (for example safety) approve.
4. **Controlled deployment**: the change is applied through a managed process, tested where practical, and versioned.
5. **Verification**: results are checked against expected behavior.
6. **Record**: the full trail (who, what, why, when, approval) is retained as evidence.

Published master data or configuration changes should not be auto-written into live control logic. Publish the approved change, then apply it through the controlled deployment step.

### Data Sharing and Data Spaces

Inter-company exchange in Industry 4.0 increasingly relies on **data spaces**, architectures where each participant keeps control of its data and shares it under enforceable usage terms, often through standardized **connectors**.

| Element | Role |
| --- | --- |
| Connector | Software component enforcing identity checks and usage policies at each participant |
| Identity and trust framework | Verifies participants and credentials |
| Catalog | Advertises available data offers with terms |
| Usage policy language | Expresses permissions, prohibitions, and obligations in machine-readable form (for example W3C ODRL) |
| Contract negotiation | Agreement is formed and recorded before transfer |
| Semantic models | Shared vocabularies (for example Asset Administration Shell submodels, a standardized digital representation of an asset) so partners interpret data identically |

Technical enforcement cannot replace legal agreements, and legal agreements cannot rely on goodwill alone. The two should reference each other. Specific interoperability, certification, and legal status vary by initiative and region, so consult current specifications.

### Privacy and Responsible AI

**Personal data in operations**

- Operator identities in HMI actions, access logs, wearable sensors, location tracking, and video analytics can constitute personal data.
- Apply **purpose limitation**, **data minimization**, **retention limits**, and access restriction.
- Consider works-council or employee-representative obligations where applicable [varies by jurisdiction].
- Prefer aggregation or pseudonymization at the edge when individual-level data is not needed.

**AI and analytics governance**

| Concern | Governance control |
| --- | --- |
| Training data provenance | Catalog entry, lineage, approved-for-training flag |
| Data quality and representativeness | Dataset documentation, quality thresholds, bias review |
| Model ownership and lifecycle | Named model owner, versioning, retirement criteria |
| Use in safety-relevant decisions | Safety review, human oversight definition, validation evidence |
| Monitoring | Drift detection, performance reporting to the owner |

Regulation such as the EU AI Act sets data governance expectations for high-risk systems, so legal review is needed to determine whether a given use case falls within scope.

### Metrics and KPIs

| KPI | Definition |
| --- | --- |
| Ownership coverage | $O = \dfrac{N_{\text{assets with owner}}}{N_{\text{assets}}}$ |
| Classification coverage | Share of assets with an assigned classification |
| Policy compliance rate | $P = \dfrac{N_{\text{compliant controls}}}{N_{\text{controls tested}}}$ |
| Access review completion | Share of scheduled recertifications completed on time |
| Stale access ratio | Share of grants unused beyond a defined period |
| Issue resolution time | Median time from report to verified closure |
| Time-to-access | Median time from request to provisioned access |
| Contract adherence | Share of data products meeting contract SLAs |
| MoC conformance | Share of control-relevant changes with complete approval trail |
| Incident rate | Data-related incidents per period, by severity |
| Catalog adoption | Share of consumers discovering data through the catalog |

Targets should be set per organization. Public benchmark values are rarely transferable [Inference].

### Maturity Model

An illustrative scale (not a formal standard):

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Ad hoc | No defined owners, tribal knowledge, spreadsheet governance |
| 2 | Emerging | Policies exist for some domains, owners named informally |
| 3 | Defined | Enterprise policies, formal roles, catalog, defined workflows |
| 4 | Managed | KPIs tracked, automated controls, regular audits |
| 5 | Optimized | Policy-as-code, continuous monitoring, federated ownership with self-service |

### Implementation Roadmap

1. **Secure sponsorship and scope**: tie governance to concrete outcomes (for example predictive maintenance, audit readiness, partner data sharing).
2. **Inventory data assets** with a focus on high-value and high-risk domains first.
3. **Define roles and decision rights**, then name owners and stewards for the priority domains.
4. **Establish core policies**: classification, access, retention, sharing, and change control for control-relevant data.
5. **Stand up the catalog and glossary**, and populate owner, classification, and lineage for priority assets.
6. **Introduce data contracts and quality rules** on the first critical data products.
7. **Automate enforcement**: policy-as-code, pipeline checks, access recertification.
8. **Align with security and safety programs**: zones and conduits, MoC, incident response.
9. **Measure, review, and expand** to additional domains and plants.

### Common Pitfalls

- **Governance as bureaucracy**: heavy committees with no operational impact. Automate and keep decision rights clear.
- **IT-only governance**: excluding process, control, and safety engineers produces policies that cannot be followed on the plant floor.
- **Owner by default**: assigning the platform team as owner of everything, which confuses custody with accountability.
- **Individual instead of role ownership**: ownership lapses when people change jobs.
- **Ignoring derived data and models**: no one is accountable for analytics outputs.
- **Unmanaged vendor access**: persistent remote connections with no review or logging.
- **Retention by accident**: storage defaults or compression settings silently determine what evidence exists.
- **Classification without handling rules**: labels that trigger no control.
- **One-time projects**: governance launched as a project and never operationalized.
- **Contracts and controls disconnected**: legal terms that the technical architecture cannot enforce.

### Worked Example: Vibration Monitoring Across Three Parties

**Scenario.** A plant operator monitors pumps using sensors from a machine builder. An external analytics provider offers anomaly detection as a service.

| Decision | Outcome |
| --- | --- |
| Data domain | Maintenance and Assets |
| Owner (accountable) | Operator's Reliability Manager |
| Steward | Reliability engineering lead |
| Custodian | Plant data platform team (edge and historian) |
| Classification | Internal for features, Confidential for raw high-rate waveforms (may reveal process characteristics) |
| Sharing with machine builder | Aggregated health indicators only, for product improvement, per contract purpose clause |
| Sharing with analytics provider | Feature-level data through a brokered, time-bound, logged channel. Raw waveforms stay on-premises unless approved by the owner |
| Derived data and models | Operator owns plant-specific models. Provider retains rights to general algorithm improvements that do not embed operator data [contract-defined] |
| Retention | Raw: 90 days. Downsampled: 2 years. Provider copies deleted on termination with confirmation |
| Quality contract | Completeness at least 99%, latency below 5 s, non-Good quality values flagged |
| Change control | Alarm thresholds that feed protective actions follow MoC with safety review |
| Audit | Quarterly access recertification and annual contract and policy review |

**RACI for the sharing arrangement**

| Activity | Operator Owner | Operator Steward | Platform Custodian | Security | Provider | Builder |
| --- | --- | --- | --- | --- | --- | --- |
| Approve scope of shared data | A | R | C | C | I | I |
| Provision brokered access | A | I | R | C | I | I |
| Maintain data contract | A | R | C | I | C | C |
| Monitor quality and SLA | I | A/R | R | I | C | C |
| Handle incident or breach | A | R | R | R | R | C |
| Delete data at termination | A | C | R | C | R | R |

### Conclusion

Data governance and ownership turn data from an uncontrolled by-product of automation into a managed asset with clear accountability. In CPS and Industry 4.0 the discipline carries extra weight: data can change physical behavior, operational constraints limit conventional IT controls, and value creation increasingly depends on sharing data across company boundaries. A workable program combines a federated operating model with named, role-based owners. It adds classification with enforceable handling rules, data contracts, lineage, and quality targets, and it aligns with IEC 62443 security, safety management, and management-of-change. Where possible it enforces policy through code. Measured by ownership coverage, compliance, and time-to-access, governance becomes an enabler of trusted analytics, digital twins, and partner ecosystems instead of a brake on them.

**Related Topics**

- Master Data Management and Golden Records
- Data Quality Management and ISO 8000
- IEC 62443 Zones, Conduits, and Security Levels
- Management of Change for Control System Configuration Data
- Data Catalogs, Lineage, and OpenLineage
- Data Contracts and Data Products
- Data Spaces, Eclipse Dataspace Components, and Catena-X
- EU Data Act and Industrial Data Sharing Obligations
- Policy-as-Code and Open Policy Agent
- Retention, Compression, and Tiering for Industrial Time-Series
- Privacy Engineering for Workforce and Operational Data
- AI Governance and ML Lifecycle Management in Manufacturing