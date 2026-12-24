## Data Governance Frameworks and Roles


### Overview

Data governance is the organizational discipline that establishes decision rights, accountability, and quality standards for data as an enterprise asset. In an ERP/MRP context, governance failures manifest as planning errors, misstated financials, and compliance exposure — not abstract data quality metrics. A governance framework formalizes who can create, change, and retire data, and by what standard, so that master data (see prior domain coverage) and transactional data remain trustworthy inputs to planning and financial processes.

### Why Formal Governance Is Necessary

**Key Points**

- Without governance, master data ownership defaults informally to "whoever has system access," producing inconsistent standards across regions/business units.
- ERP systems enforce *technical* integrity (a field must be numeric) but not *business* correctness (a lead time of 2 days when the true value is 20) — governance closes this gap.
- Multi-entity or multi-plant organizations face conflicting local practices; governance provides the arbitration mechanism.
- Regulatory and audit requirements (SOX, ISO 9001, industry-specific standards) increasingly require demonstrable data controls, not just system controls.

### Governance Framework Structures

#### A. Centralized Model

```mermaid
flowchart TD
    EDG[Enterprise Data Governance Council (svg_diagram)] --> DO1[Data Owner: Material]
    EDG --> DO2[Data Owner: Customer]
    EDG --> DO3[Data Owner: Vendor]
    EDG --> DO4[Data Owner: Finance]
    DO1 --> DS1[Data Steward: Material - Plant A]
    DO1 --> DS2[Data Steward: Material - Plant B]
    DO2 --> DS3[Data Steward: Customer - Region EMEA]
```



```
- A single governance council sets policy for the entire enterprise; regional/plant stewards execute against a uniform standard.
- Pros: consistency, easier system-wide reporting, simpler audit story.
- Cons: slower to accommodate legitimate local/regulatory variation; can become a bottleneck.

#### B. Federated Model

```mermaid
flowchart TD
    EDG[Enterprise Data Governance Council (svg_diagram)] -->|sets minimum standards| BU1[Business Unit A Governance]
    EDG -->|sets minimum standards| BU2[Business Unit B Governance]
    BU1 --> DS1[Local Data Stewards]
    BU2 --> DS2[Local Data Stewards]
```
```

- Enterprise council sets minimum non-negotiable standards (e.g., tax ID format, GL account structure); business units govern domain specifics within that envelope.
- Pros: balances local flexibility with enterprise consistency.
- Cons: requires mature escalation and conflict-resolution processes to avoid standard erosion.

#### C. Hybrid Model

Most large ERP implementations converge on a hybrid: centralized governance for financially/legally sensitive domains (Chart of Accounts, Vendor banking data), federated governance for operationally local domains (material descriptions, regional sales terms).

### Core Governance Roles

| Role | Responsibility | Typical Reporting Line |
| --- | --- | --- |
| Data Governance Council / Steering Committee | Sets enterprise policy, resolves cross-domain conflicts, approves standards | Executive sponsor (CIO/CFO) |
| Data Owner | Accountable for a domain's quality and standard (business role, not IT) | Business function leader (e.g., VP Purchasing owns Vendor domain) |
| Data Steward | Operationalizes the standard — reviews/approves change requests, monitors quality | Reports to Data Owner, often embedded in operations |
| Data Custodian | Technical maintenance of the data platform (DBA, MDM tool admin) | IT/Application Owner |
| Business Data Consumer | Uses data for transactions/reporting, reports quality issues upstream | Various operational roles |

**Key Points**

- **Data Owner vs. Data Steward** is a frequently conflated distinction: the Owner is accountable for *what the standard should be*; the Steward is responsible for *enforcing that standard day to day*. A single person can hold both roles in smaller organizations.
- The Data Governance Council should include representation from every major consuming function (Finance, Supply Chain, Sales, IT) since master data changes have cross-functional blast radius — a material master change affecting costing must be visible to Finance, not just Purchasing.
- Executive sponsorship is a commonly cited success factor for governance programs, since domain owners need organizational authority to enforce standards against operational pressure to "just get the order in."

### Governance Framework Components

```mermaid
flowchart LR
    A[Policy & Standards (svg_diagram)] --> B[Roles & Accountability]
    B --> C[Processes: Create/Change/Retire]
    C --> D[Data Quality Metrics & Monitoring]
    D --> E[Issue Escalation & Remediation]
    E --> F[Tooling: MDM/Workflow]
    F --> A
```



```
#### 1. Policy and Standards

- Field-level definitions: what constitutes a valid entry for each governed attribute (e.g., naming convention for material descriptions, mandatory tax ID format by country).
- Domain-specific data models: which organizational level a field applies to (client-level vs. plant-level vs. sales-org level).

#### 2. Roles and Accountability (RACI)

A RACI matrix is the standard tool for clarifying who is Responsible, Accountable, Consulted, and Informed for each governance activity.

| Activity | Data Steward | Data Owner | IT/Custodian | Requestor |
|---|---|---|---|---|
| New material request | R | A | I | R (initiates) |
| Field standard change | C | A | I | I |
| Duplicate resolution | R | A | C | I |
| System upgrade impact review | C | A | R | I |

#### 3. Governed Processes

- **Create**: structured request forms/workflow (not free-form entry) with mandatory field validation before activation.
- **Change**: audit-logged updates, with dual control on financially sensitive fields (e.g., vendor bank details require two-person approval).
- **Retire/Block**: deactivation rather than deletion, preserving referential integrity with historical transactions.

#### 4. Data Quality Monitoring

Common quality dimensions measured:

- **Completeness**: percentage of mandatory fields populated.
- **Accuracy**: percentage of records matching an external verification source (e.g., tax ID validated against a government registry).
- **Consistency**: percentage of records conforming to naming/format standards.
- **Timeliness**: average lag between a real-world change and its system reflection.
- **Uniqueness**: duplicate record rate.

$$\text{Data Quality Score} = \frac{1}{n}\sum_{i=1}^{n} w_i \cdot D_i$$

where $D_i$ is the score for dimension $i$ (completeness, accuracy, etc.) and $w_i$ is its assigned weight, reflecting that not all dimensions carry equal business risk for a given domain.

#### 5. Escalation and Remediation

- Defined SLA for data quality issue resolution (e.g., critical financial master data errors resolved within 24 hours).
- Root-cause tracking to distinguish one-off errors from systemic process gaps requiring policy revision.

### Governance Maturity Model

| Level | Characteristics |
|---|---|
| 1 — Ad Hoc | No formal ownership; data quality issues discovered reactively during transactions |
| 2 — Defined | Roles documented, but enforcement inconsistent; governance seen as an IT initiative |
| 3 — Managed | Governed processes in place with monitoring; business ownership established |
| 4 — Quantitatively Managed | Quality metrics tracked with targets and SLAs; proactive issue detection |
| 5 — Optimizing | Continuous improvement loop; governance standards evolve with business needs, embedded in change management for all new initiatives |

[Unverified] Maturity level distributions vary significantly by industry and organization size; no universal benchmark applies uniformly across all ERP landscapes.

### Governance in Multi-System Landscapes (ERP + APS + MDM)

When advanced planning systems, MDM hubs, and transactional ERP coexist (see integration coverage for APS/ERP), governance must explicitly define:

- **System of Record** vs. **System of Reference**: which system originates a given field, and which systems merely consume a synchronized copy.
- **Change Propagation Authority**: whether a change can be made directly in a downstream system (e.g., APS) or must always originate upstream in the ERP/MDM hub.

**Key Points**
- A common anti-pattern is allowing field changes in multiple systems independently, which produces conflicting "truths" and requires reconciliation logic to resolve — better prevented governance-wise than solved technically.
- MDM hub architectures (e.g., SAP Master Data Governance, Informatica MDM, Reltio) are often introduced specifically to enforce single-point-of-entry governance across a fragmented system landscape.

### Common Pitfalls

**Key Points**
- Assigning data ownership to IT rather than the business function that understands the data's operational meaning.
- Building elaborate governance policy documents without embedding enforcement into actual system workflows (policy without process is ignored under operational pressure).
- Failing to secure executive sponsorship, leaving stewards without authority to push back on non-compliant requests.
- Treating governance as a project with an end date rather than an ongoing operating capability.
- Measuring data quality without tying metrics back to business impact (e.g., planning accuracy, financial close delays), making the governance program hard to justify for continued investment.

### Related Topics
- Master Data Management (MDM) tool architecture and hub-and-spoke vs. registry patterns
- RACI matrix design for cross-functional data domains
- Data quality metrics and their linkage to planning KPIs (forecast accuracy, schedule adherence)
- Change management processes for master data in regulated industries (SOX controls)
- Segregation of duties in sensitive master data fields (vendor banking, GL account mapping)
- System-of-record vs. system-of-reference design in multi-ERP/APS landscapes


```