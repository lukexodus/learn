## IT General Controls and Application Controls


### Overview

IT General Controls (ITGC) and Application Controls are the two foundational control categories that together form the technical control environment underlying ERP/MRP system reliability and compliance. Where prior chapter topics addressed specific control disciplines (RBAC, SoD, SOX compliance) somewhat independently, this topic provides the organizing framework distinguishing controls that govern the IT environment broadly (ITGC) from controls embedded within specific business processes and transactions (application controls) — a distinction referenced but not fully elaborated in the earlier SOX discussion.

### The ITGC/Application Control Distinction

**Key Points**

- **IT General Controls** operate at the infrastructure and platform level, governing the environment within which all applications and business processes run — access management, change management, computer operations, and system development, applicable broadly across the entire ERP/MRP system rather than any single transaction type
- **Application Controls** are embedded within specific business processes and transactions — automated validations, calculations, edit checks, and workflow enforcement operating on particular data and transactions (e.g., three-way match validation, MRP calculation logic, approval routing rules)
- The relationship is foundational and dependent: application controls can only be relied upon as effective if the underlying ITGC environment is itself sound — a well-designed application control (e.g., a purchase order approval workflow) provides little genuine assurance if the ITGC access controls governing who can modify that workflow's configuration are weak
- This ITGC-dependency principle is why SOX and other compliance frameworks typically require ITGC effectiveness as a prerequisite for relying on application control testing results, rather than treating the two categories as independently sufficient

### IT General Controls Domains

#### Access Management

**Key Points**

- Encompasses the full provisioning, modification, and deprovisioning lifecycle discussed under Role Based Access Control and Authorization Concepts, plus the periodic certification process and the SoD conflict prevention covered under Segregation of Duties
- Includes both application-level access (who can log into and use the ERP/MRP system) and infrastructure-level access (database administrator access, server/network access, and other technical layers beneath the application itself) — the latter often overlooked in ERP-focused control discussions but equally critical, since infrastructure-level access can bypass application-level controls entirely
- Password/authentication policy, multi-factor authentication requirements, and session management also fall within this domain, governing the integrity of the access mechanism itself rather than merely what access is granted

#### Change Management

- Encompasses the full change lifecycle discussed under Incident, Problem, and Change Management Using ITIL — request, risk assessment, approval, testing, and implementation discipline for any modification to the production environment
- Extends to both application configuration changes and underlying infrastructure changes (database changes, server patching, network configuration), requiring the same documented approval and testing discipline regardless of layer
- Includes the release and upgrade governance discussed under Release and Upgrade Management and Cloud Release Cycles and Regression Readiness, since vendor-delivered releases still require organizational change control discipline even when the change originates externally rather than internally

#### Computer Operations

**Key Points**

- Governs the ongoing, routine technical operation of the system: batch job scheduling and monitoring (including the MRP regeneration processes discussed in System Optimization and Performance Tuning), backup execution and validation, and system availability/uptime management
- Includes incident response for operational failures (a failed batch job, a system outage) — distinct from the incident management process discussed earlier in that this specifically concerns infrastructure/operational incidents rather than user-reported functional issues, though the two often share the same underlying ITIL process framework
- Disaster recovery and business continuity planning fall within this domain, ensuring the ERP/MRP system (and the business processes depending on it, prominently including MRP planning cycles) can be restored within an acceptable timeframe following a significant disruption

#### System Development / Change Introduction

**Key Points**

- Governs the controls over how new functionality, custom code, or significant configuration is developed, tested, and introduced into production — encompassing both the original implementation's development discipline and ongoing enhancement development discussed throughout the continuous improvement chapter
- Includes segregation between development, testing, and production environments, ensuring changes are validated in a non-production environment before reaching the live system — a control principle underlying the mock cutover, regression testing, and UAT practices discussed throughout the cutover and release management topics
- Encompasses controls over the technical debt and custom code retirement process discussed earlier, since retirement is itself a system change requiring the same development/testing/production discipline as new development

### Application Controls

#### Automated Validation and Edit Checks

**Key Points**

- System-enforced data validation rules preventing invalid or incomplete data entry — required field enforcement, format validation, range checks (e.g., preventing a negative quantity on a receipt transaction)
- MRP-specific examples include validation preventing a BOM component quantity of zero or negative, or preventing a lead time value outside a plausible range, protecting the integrity of data that planning calculations directly depend upon
- Distinct from business logic controls (below) in that edit checks primarily prevent data integrity errors rather than enforcing business policy or approval requirements

#### Calculation and Processing Controls

- Automated system logic performing financial or operational calculations according to defined business rules — inventory valuation calculation, standard cost roll-up, MRP net requirement calculation, and variance calculation
- Reliability of these controls depends on both correct initial configuration and protection against unauthorized subsequent modification (an ITGC change management dependency), directly connecting to the SOX discussion's emphasis on change control over financially relevant calculation logic
- Testing calculation controls typically involves validating system output against independently calculated expected results for defined test scenarios, echoing the MRP calculation benchmark scenario approach discussed under Cloud Release Cycles and Regression Readiness

#### Interface and Data Transfer Controls

**Key Points**

- Automated validation of data completeness and accuracy as it moves between systems (EDI transactions, warehouse system interfaces, financial system integration), including reconciliation controls confirming that data sent equals data received
- Failure or exception handling logic within interfaces — how the system responds when an interface transaction fails validation — represents a control point of its own, since silent failure or improper exception handling can allow data integrity gaps to persist undetected
- Directly relevant to the interface health monitoring discussed under Hypercare Support Model and the ongoing interface verification emphasized throughout release testing discussions, extending from a stabilization-period concern into a standing application control requirement

#### Workflow and Approval Controls

- System-enforced routing of transactions through required approval steps based on defined criteria (dollar thresholds, transaction type, requesting department), preventing transaction completion without required authorization
- The primary application-control mechanism through which SoD principles (see Segregation of Duties) are technically enforced — a workflow control preventing self-approval is the system-level implementation of the SoD policy requirement
- Configuration of workflow rules (threshold amounts, routing logic) is itself subject to the configuration-vs-operational-use SoD conflict category and ITGC change management discipline, since altering workflow configuration is a change requiring the same governance as any other system change

### ITGC and Application Control Relationship Diagram

```mermaid
flowchart TD
    A[IT General Controls] --> B[Access Management]
    A --> C[Change Management]
    A --> D[Computer Operations]
    A --> E[System Development]
    B --> F[Supports Reliability of Application Controls]
    C --> F
    D --> F
    E --> F
    F --> G[Application Controls]
    G --> H[Automated Validation/Edit Checks]
    G --> I[Calculation/Processing Controls]
    G --> J[Interface/Data Transfer Controls]
    G --> K[Workflow/Approval Controls]
    H --> L[Reliable Financial & Operational Reporting]
    I --> L
    J --> L
    K --> L
    F -.Weak ITGC Undermines.-> L
```

### Control Testing Coordination

| Control Layer | Testing Focus | Typical Evidence Source |
| --- | --- | --- |
| Access Management (ITGC) | Provisioning/deprovisioning timeliness, SoD conflict absence, certification completion | GRC tool reports, HR/IT provisioning logs |
| Change Management (ITGC) | Documented approval, testing evidence, and authorization prior to production implementation | Change management system records, CAB minutes |
| Computer Operations (ITGC) | Batch job success monitoring, backup completion, incident response timeliness | Job scheduler logs, backup verification reports |
| Application Controls | Correct operation of validation, calculation, and workflow logic against test scenarios | Transaction sample testing, configuration screenshots, calculation benchmark comparison |

**Key Points**

- Testing typically proceeds ITGC-first in a mature compliance program, since (as noted above) application control test results carry limited assurance value if the underlying ITGC environment supporting them is not itself validated as effective
- The Governance, Risk, and Compliance Tools discussed earlier serve as a primary evidence source for both ITGC (particularly access management and SoD) and, increasingly, application control monitoring, reducing the manual evidence compilation burden across both categories

### MRP-Specific ITGC and Application Control Considerations

**Key Points**

- MRP regeneration batch job monitoring (an ITGC computer operations control) and MRP calculation logic accuracy (an application control) are distinct but interdependent — a successfully completed batch job (ITGC evidence) does not by itself confirm the calculation produced correct output (application control evidence), requiring both control types to be tested rather than inferring one from the other
- Planning parameter configuration changes (lot sizing rules, safety stock formulas) sit at the intersection of ITGC change management and application control reliability — the change management process (ITGC) governs how the change is introduced, while the resulting calculation behavior (application control) determines whether planning output remains accurate and compliant
- The domain-expertise requirement emphasized repeatedly throughout this curriculum's discussion of planning-related governance applies with particular force to application control testing, since validating that MRP calculation logic produces correct output requires genuine planning knowledge beyond generic IT control testing methodology

### Common ITGC and Application Control Pitfalls

**Key Points**

- **Testing Application Controls Without Validating Underlying ITGC**: Assuming a workflow approval control is reliable without confirming that access controls prevent unauthorized modification of the workflow's configuration, producing false assurance
- **Infrastructure-Level Access Overlooked**: Focusing ITGC access review entirely on application-level (ERP login) access while neglecting database administrator or server-level access that could bypass application controls entirely
- **Calculation Control Testing Limited to "Job Completed Successfully"**: Treating a successful batch job completion status as sufficient evidence of calculation control effectiveness, without independently validating the calculated output against expected results
- **Interface Failure Handling Untested**: Testing interface controls only under normal successful-transaction conditions, without validating that failure/exception scenarios are properly caught and escalated rather than silently dropped

**Example**

An organization's SOX testing initially treats MRP regeneration as adequately controlled based solely on ITGC evidence — consistent successful batch job completion logs over the testing period. A more rigorous subsequent testing cycle adds application control validation using a maintained benchmark scenario library (paralleling the approach described under Cloud Release Cycles and Regression Readiness), discovering that while the batch job itself completed successfully every time, a mid-period configuration change to a lot-sizing parameter — approved through change management but not independently re-validated for calculation accuracy — had subtly altered planned order quantities for a subset of items in a way that, while not breaking the job, was producing incorrect output relative to intended business policy. This finding prompts the organization to formally incorporate application-level calculation validation into its standard change management testing requirement for any planning parameter change, closing the gap between ITGC change approval and application control output validation.

**Conclusion**

IT General Controls and Application Controls together form the complete technical control architecture required for reliable, compliant ERP/MRP system operation — ITGC governing the environment and change discipline within which the system operates, and application controls governing the specific business logic and validation embedded in transactions and calculations. Their interdependency means neither category alone provides sufficient assurance: a mature control environment requires both robust ITGC (particularly access and change management) and independently validated application control accuracy, with MRP calculation logic specifically warranting the kind of domain-informed, benchmark-based validation that generic control testing methodology alone may not adequately capture.

**Related Topics**

- Sarbanes Oxley and Internal Controls
- Role Based Access Control and Authorization Concepts
- Incident, Problem, and Change Management Using ITIL
- Governance, Risk, and Compliance Tools
- Audit Trail and Transaction Logging Requirements