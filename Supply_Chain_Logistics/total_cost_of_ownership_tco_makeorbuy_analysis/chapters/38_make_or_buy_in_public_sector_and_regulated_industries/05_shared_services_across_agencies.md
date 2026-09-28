## Shared Services Across Agencies


### Overview

Shared Services Across Agencies applies the internal consolidation logic of Shared Services Center Design Decisions to the public sector context, addressing how multiple government agencies or departments can consolidate common support functions — finance, HR/payroll, IT infrastructure, procurement — into a single shared service arrangement serving several distinct agencies rather than a single organization. This represents a government-specific extension of the make-or-buy framework: rather than choosing purely between individual agency in-house provision and full outsourcing to a private contractor, government can pursue inter-agency consolidation as a distinct path that captures scale efficiencies while keeping delivery within the public sector.

### Positioning Inter-Agency Shared Services in the Public Sector Sourcing Spectrum

| Model | Description | Typical Fit |
| --- | --- | --- |
| Independent agency provision | Each agency maintains its own separate support function staff and systems | Small number of agencies, or functions requiring agency-specific specialization not suited to standardization |
| Inter-agency shared services center | A single shared services entity, often housed within or reporting to a central government body, serves multiple agencies for defined common functions | Multiple agencies with substantially similar transactional support needs, where standardization yields efficiency gains |
| Whole-of-government shared platform | A centrally mandated, standardized platform and service (e.g., a single government-wide HR/payroll system) used by all or most agencies | Large governments seeking economy of scale and standardization across a broad agency base |
| Contracted-out shared services | A private contractor delivers shared services across multiple agencies under a single procurement arrangement | Governments seeking private-sector delivery efficiency while still achieving consolidation across agencies |

```mermaid
flowchart TD
    A["Multiple Government
Agencies with Similar
Support Function Needs"] --> B{"Function sufficiently
standardizable across
agencies?"}
    B -- No --> C["Retain Independent
Agency-Specific Provision"]
    B -- Yes --> D{"Deliver via internal
government entity or
private contractor?"}
    D -- "Internal government" --> E{"Scope: select agencies
or whole-of-government?"}
    E -- "Select agencies" --> F["Inter-Agency Shared
Services Center"]
    E -- "Whole-of-government" --> G["Whole-of-Government
Shared Platform"]
    D -- "Private contractor" --> H["Contracted-Out
Shared Services
(Multi-Agency Contract)"]
```

### Distinctive Considerations for Public Sector Shared Services

Inter-agency shared services in government carry considerations beyond those present in private-sector shared services consolidation:

- **Agency autonomy and political considerations**: Government agencies often operate with statutory independence or distinct political leadership (e.g., different cabinet ministers or department heads), creating governance complexity when consolidating functions across agencies that do not share a single unified management hierarchy in the way business units within a single private company typically do
- **Legislative mandate requirements**: Establishing a shared services arrangement across agencies may require specific legislative authorization, particularly when it involves transferring staff, budget authority, or statutory responsibilities between agencies
- **Varying agency-specific statutory requirements**: Different agencies may operate under distinct statutory or regulatory requirements even for seemingly similar functions (e.g., different data handling requirements for a law enforcement agency's HR data versus a general administrative agency's HR data), complicating full standardization
- **Public procurement implications for contracted-out shared services**: When shared services are delivered via a private contractor across multiple agencies, this arrangement is itself subject to the public procurement rules and transparency requirements applicable to any government contracting decision

### TCO Modeling: Inter-Agency Shared Services

$$TCO_{independent\_agencies} = \sum_{i=1}^{k}\left(C_{staff,i} + C_{systems,i} + C_{redundant\_process\_inefficiency,i}\right)$$



$$TCO_{inter-agency\_SSC} = C_{consolidation\_transition} + C_{legislative\_governance\_setup} + \sum_{t=1}^{n}\left(C_{SSC\_staff,t} + C_{standardized\_systems,t} + C_{inter-agency\_governance\_overhead,t}\right)$$

- $C_{legislative\_governance\_setup}$ is a public-sector-specific cost term reflecting the potentially significant effort required to establish the legal authority, funding mechanism, and inter-agency governance structure needed to operate a shared service across agencies with distinct statutory identities — a cost with no direct private-sector equivalent since private business units typically operate under a single corporate legal structure.
- $C_{inter-agency\_governance\_overhead,t}$ reflects the ongoing cost of coordinating service delivery and priority-setting across multiple agencies with potentially distinct leadership, priorities, and statutory obligations, which can exceed the governance overhead of an equivalent single-organization shared services arrangement.
- [Inference] Inter-agency shared services consolidation often faces a more complex and lengthy setup process than equivalent private-sector shared services consolidation, given the additional legislative, statutory, and multi-stakeholder governance considerations involved, though once established, ongoing operational efficiency gains may be comparable to private-sector shared services outcomes for genuinely standardizable functions.

### Worked Example: Multi-Agency IT Infrastructure Consolidation

A national government evaluates consolidating IT infrastructure support (help desk, network management, basic system administration) currently provided independently by several mid-size agencies into a single inter-agency shared services arrangement.

1. **Baseline assessment**: Each of the participating agencies currently maintains separate, smaller IT support teams with inconsistent tooling, resulting in redundant licensing costs and inconsistent service quality across agencies.
2. **Governance structure establishment**: A formal inter-agency agreement (potentially requiring legislative or central budget authority approval) establishes the shared services center's mandate, funding mechanism (e.g., a cost-allocation formula among participating agencies), and governance oversight structure representing participating agency interests.
3. **Phased consolidation**: IT support functions are consolidated in phases, standardizing tooling and processes across participating agencies, while accounting for any agency-specific security or compliance requirements that may necessitate limited customization within the broader standardized framework.

**Key Points**

- Establishing the governance and legal framework for inter-agency shared services often requires more extensive upfront coordination than equivalent private-sector shared services consolidation, given the distinct statutory identities and political considerations involved for each participating agency.
- Standardization benefits are most readily achieved for genuinely common, non-agency-specific functions (general IT help desk support, standard network management), while functions with agency-specific statutory or security requirements may require carveouts or limited customization within the broader shared framework.
- [Unverified] The specific efficiency gains achievable through inter-agency shared services consolidation vary substantially by the number and similarity of participating agencies, the government's specific legal and budgetary framework, and execution quality, and should not be assumed to follow a standardized outcome across different government contexts.

### Governance Considerations

- **Inter-agency oversight board or committee**: Many inter-agency shared services arrangements establish a formal oversight body with representation from participating agencies to guide priority-setting, resolve disputes, and provide ongoing governance input, given the absence of a single unified management hierarchy
- **Cost allocation methodology transparency**: Establishing a clear, agreed-upon cost allocation formula among participating agencies (whether based on usage, headcount, or another metric) is essential to prevent ongoing governance friction, similar to the chargeback model considerations relevant in private-sector shared services but often carrying additional political sensitivity in a government context
- **Service level agreements between agencies and the shared service**: Even though all parties are within government, formal SLAs help establish clear performance expectations and accountability mechanisms between the shared services entity and the agencies it serves
- **Statutory and compliance carveout management**: Establishing clear processes for identifying and accommodating agency-specific statutory or regulatory requirements that cannot be fully standardized helps preserve necessary agency-specific compliance while still capturing efficiency gains from broader standardization

### Risk Considerations

- **Political and agency autonomy resistance**: Agencies accustomed to independent operational control may resist consolidation efforts perceived as reducing their autonomy or responsiveness to agency-specific needs, requiring careful stakeholder management and potentially phased implementation to build confidence
- **Governance complexity without unified authority**: Without a single unified management hierarchy across participating agencies, resolving disputes or making necessary service adjustments can be more complex and slower than equivalent decisions within a single private organization's shared services arrangement
- **Legislative and funding continuity risk**: Inter-agency shared services arrangements dependent on specific legislative authorization or budget allocations may face continuity risk if political priorities shift or funding is not sustained across budget cycles
- **Statutory compliance complexity**: Attempting to standardize functions across agencies with genuinely distinct statutory or regulatory requirements risks either inadequate compliance with agency-specific obligations or excessive customization that undermines the intended standardization efficiency benefits
- **Service quality equity across participating agencies**: Ensuring the shared service delivers comparable quality and responsiveness across all participating agencies, rather than favoring larger or more politically influential agencies, requires deliberate governance attention

**Next Steps**

- Shared Services Center Design Decisions
- Public Sector Outsourcing and Contracting Out
- Public Procurement Rules and Transparency
- Total Cost of Ownership (TCO) Modeling for Public Sector Services
- Change Management Strategies for Organizational Consolidation
- Human Resources and Payroll Outsourcing