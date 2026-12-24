## Configuration Management and Change Control


Configuration Management (CM) is the systems engineering and management discipline that establishes and maintains consistency between a system's requirements, design, implementation, and operational documentation throughout its life. Change Control is the CM activity that governs how proposed modifications to controlled items are evaluated, approved, implemented, verified, and recorded. In robotics and automation, CM must span mechanical assemblies, electronics, firmware, application software, machine-learning models and datasets, safety configurations, calibration data, and deployed fleet state. Principal references include ANSI/EIA-649 (National Consensus Standard for Configuration Management), ISO 10007 (Quality management: guidelines for configuration management), ISO/IEC/IEEE 15288 (configuration management process), IEEE 828 (configuration management in systems and software engineering), the INCOSE Systems Engineering Handbook, and MIL-HDBK-61. For safety-related products, IEC 61508, ISO 13849, and IEC 62304-style lifecycle expectations reinforce traceable configuration control. Applicability of each standard depends on the domain and contract.

### Purpose and Objectives

**Key Points**

- **Integrity**: Ensure that the product as built, tested, and delivered matches the approved design and requirements.
- **Traceability**: Preserve links among requirements, design elements, verification evidence, and released versions.
- **Reproducibility**: Allow any released baseline to be rebuilt or recreated on demand.
- **Controlled evolution**: Ensure changes are assessed for technical, safety, cost, schedule, and interface impacts before implementation.
- **Visibility**: Provide accurate status of the configuration at any time to engineers, management, customers, and auditors.
- **Compliance**: Provide evidence for certification, audits, and regulatory submissions.

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| Configuration Item (CI) | An aggregation of hardware, software, data, or documentation designated for configuration management and treated as a single entity |
| Baseline | A formally reviewed and agreed specification or product state that serves as the basis for further development and can be changed only through formal change control |
| Configuration | The functional and physical characteristics of a product as defined in technical documentation and achieved in the product |
| Version / Revision | An identified instance of a CI; revisions denote successive states of the same item |
| Variant | A parallel configuration of a CI to serve different needs (e.g., regional safety variants, payload options) |
| Engineering Change Request (ECR) | A formal proposal to modify a baselined item |
| Engineering Change Order (ECO) / Notice (ECN) | The approved directive to implement a change, with defined effectivity |
| Deviation / Waiver | Authorization to depart from a requirement, before (deviation) or after (waiver) production, for a limited scope or quantity |
| Effectivity | The serial numbers, dates, or lots to which a change applies |
| Configuration Control Board (CCB) | The authority that reviews and dispositions change proposals |
| Bill of Materials (BOM) | Structured list of components, subassemblies, and quantities that constitute a product |
| As-designed / As-built / As-maintained | Configuration views of a product at design, manufacture, and in-service stages |

### The Five Configuration Management Functions

CM is classically organized into five interrelated functions (per ANSI/EIA-649 and MIL-HDBK-61).

1. **Configuration Management Planning and Management**: Define the CM Plan, roles, tools, naming and numbering schemes, and the process for identifying CIs and controlling changes.
2. **Configuration Identification**: Select CIs, define their attributes, assign unique identifiers, establish baselines, and define document and data structures.
3. **Configuration Change Management (Control)**: Process changes to baselines through evaluation, approval, implementation, and verification.
4. **Configuration Status Accounting (CSA)**: Record and report the state of CIs, baselines, change proposals, and their implementation status.
5. **Configuration Verification and Audit**: Verify that the product conforms to its documentation and that the documentation reflects the product (Functional and Physical Configuration Audits).

```mermaid
flowchart TD
    PLAN[CM Planning and Management] --> ID[Configuration Identification]
    ID --> CTRL[Change Management and Control]
    CTRL --> CSA[Status Accounting]
    CSA --> AUDIT[Verification and Audit]
    AUDIT -->|Findings| CTRL
    AUDIT -->|Updates| ID
    PLAN -.-> CTRL
    PLAN -.-> CSA
    PLAN -.-> AUDIT
```

### Configuration Identification

#### Selecting Configuration Items

CI selection balances control benefit against management overhead. Candidates commonly satisfy one or more of the following:

- Safety-critical or mission-critical function
- New, complex, or high-risk technology
- Separately procured, developed, or maintained
- Defined external or internal interface
- Subject to frequent change or multiple variants
- Required for certification or regulatory evidence

Selecting too few CIs weakens control; selecting too many burdens the process. A practical approach is to align CIs with the product breakdown structure at the level where independent change, test, or replacement occurs.

#### Robotics and Automation CI Categories

| Category | Examples |
| --- | --- |
| Mechanical | CAD models, assembly drawings, tolerances, materials specifications, end-effector designs |
| Electrical / electronic | Schematics, PCB layouts, harness definitions, component part numbers |
| Firmware and embedded software | Motor controller firmware, safety PLC programs, bootloaders |
| Application software | Motion planning, perception, fleet orchestration, HMI |
| Machine learning artifacts | Trained model weights, training datasets, labeling schemas, hyperparameters, training code and environment |
| Configuration data | Parameter files, kinematic calibrations, safety zone definitions, network settings |
| Safety artifacts | Hazard analyses, safety function parameters, validated safety configuration checksums |
| Documentation | Requirements, interface control documents (ICDs), test procedures, operating manuals |
| Tools and environments | Compilers, build containers, simulation environments, test fixtures |
| Infrastructure | Container images, cloud deployment manifests, network topology |

#### Identification Schemes

- **Unique identifiers**: Part numbers and document numbers that are stable, non-reused, and preferably free of embedded meaning that will change over time.
- **Revision schemes**: Alphabetic revisions for released hardware drawings (A, B, C) and semantic versioning for software (MAJOR.MINOR.PATCH), for example.
- **Serial and lot tracking**: Unit-level identification to support effectivity and traceability.
- **Form, fit, function (FFF) rule**: A change affecting form, fit, or function of an interchangeable item typically requires a new part number; a change that preserves all three may permit a revision-level change. Organizations define the rule precisely in their CM Plan.

**Semantic versioning convention (software):**

- MAJOR: incompatible interface or behavior changes
- MINOR: backward-compatible functionality additions
- PATCH: backward-compatible fixes

### Baselines

Baselines freeze a reference point. Changes after baselining follow formal control; changes before baselining are managed informally (working-level version control).

| Baseline | Established At | Content | Typical Control Authority |
| --- | --- | --- | --- |
| Functional Baseline (FBL) | System Requirements Review / System Functional Review | Approved system-level requirements and functional architecture | Customer or program-level CCB |
| Allocated Baseline (ABL) | Preliminary Design Review | Requirements allocated to subsystems and CIs, interface definitions | Program CCB |
| Product Baseline (PBL) | Critical Design Review through Physical Configuration Audit | Detailed design documentation, build-to and verify-to data | Program or delivery organization CCB |
| Operational / Fielded Baseline | Release to operations | As-deployed configuration with software versions and parameters | Operations CCB, often with customer participation |

Naming conventions vary between organizations and programs. Agile and DevOps-oriented projects often use release baselines (tagged repository states and signed artifacts) alongside or in place of the traditional milestone-driven names.

```mermaid
flowchart LR
    REQ[Stakeholder Needs] --> FBL[Functional Baseline]
    FBL --> ABL[Allocated Baseline]
    ABL --> PBL[Product Baseline]
    PBL --> OBL[Operational Baseline]
    OBL -->|Change requests| CCB{CCB}
    CCB -->|Approved ECO| FBL
    CCB -->|Approved ECO| ABL
    CCB -->|Approved ECO| PBL
    CCB -->|Approved ECO| OBL
```

### Change Control Process

A formal change control process ensures that each change is justified, analyzed, authorized, implemented consistently, and verified.

#### Change Classification

| Class | Description | Typical Handling |
| --- | --- | --- |
| Class I (major) | Affects form, fit, function, safety, cost, schedule, interfaces, or contractual requirements | Full CCB review; customer approval if contractual |
| Class II (minor) | Does not affect the above; e.g., documentation corrections, editorial changes | Lower-level approval, often recorded for information |
| Emergency / urgent | Needed to correct a safety hazard or a mission-stopping failure | Expedited approval with retroactive full documentation |
| Temporary / deviation | Time- or quantity-limited departure from baseline | Deviation or waiver process with expiry |

Class definitions and terminology differ across standards and organizations.

#### Change Workflow

```mermaid
flowchart TD
    A[Change Initiation<br/>Problem report or enhancement] --> B[Submit ECR]
    B --> C[Initial Screening and Logging]
    C --> D[Impact Analysis]
    D --> E{CCB Decision}
    E -- Reject --> F[Record and Notify]
    E -- Defer --> G[Return to Backlog]
    E -- Approve --> H[Issue ECO with Effectivity]
    H --> I[Implement Change]
    I --> J[Verify and Regression Test]
    J --> K{Verification Passed?}
    K -- No --> I
    K -- Yes --> L[Update Baseline and Documentation]
    L --> M[Release and Deploy]
    M --> N[Status Accounting Update and Closure]
```

1. **Initiate**: A change originates from defects, new requirements, supplier changes, obsolescence, safety findings, field feedback, or optimization opportunities.
2. **Submit an ECR**: Capture the description, rationale, affected CIs, urgency, and originator.
3. **Screen and log**: Assign a unique ID; confirm completeness; route to the appropriate CCB level.
4. **Analyze impact**: Assess technical, safety, cost, schedule, supply chain, interface, verification, and documentation impacts.
5. **Decide**: The CCB approves, rejects, defers, or requests more information; decisions and rationale are recorded.
6. **Authorize via ECO**: Define the implementation tasks, responsible parties, effectivity, and disposition of existing inventory and fielded units.
7. **Implement**: Modify the affected items under working-level version control.
8. **Verify**: Execute the verification plan, including regression testing scaled to impact.
9. **Update baselines and release**: Approve updated documents and artifacts; publish the new baseline.
10. **Close**: Confirm implementation across the affected population and record closure in status accounting.

#### Impact Analysis Checklist

**Key Points**

- **Requirements**: Which requirements are affected or newly needed? Are any verification results invalidated?
- **Architecture and interfaces**: Which ICDs, protocols, message schemas, and mechanical or electrical interfaces change?
- **Safety**: Does the change alter hazards, safety functions, performance levels, validated parameters, or the safety case?
- **Software and AI**: Which components, dependencies, and models are affected? Does retraining or revalidation follow?
- **Hardware and supply chain**: Are parts affected by lead time, obsolescence, or second-source qualification?
- **Cost and schedule**: What are the direct and indirect effects, including rework of built units?
- **Fielded systems**: How is the change rolled out (retrofit, upgrade at next service, new production only)? Is backward compatibility maintained?
- **Documentation and training**: Which manuals, procedures, and training materials require revision?
- **Regulatory**: Does the change trigger re-certification, notification to an authority, or a new conformity assessment?

Impact analysis depth should scale with change risk. Traceability links between requirements, design, code, and tests significantly improve the speed and accuracy of this analysis.

### Configuration Control Boards

| Aspect | Description |
| --- | --- |
| Composition | Chair (often program or chief engineer), CM manager (secretary), systems engineering, hardware, software, safety, quality, test/verification, manufacturing, logistics/support, procurement, and customer representative as required |
| Authority | Approve or reject changes within defined thresholds of cost, schedule, and technical scope; escalate beyond thresholds |
| Tiers | Multi-level structure is common: working-level or software CCB, program CCB, and customer or executive CCB |
| Cadence | Regular meetings plus expedited procedures for urgent changes |
| Inputs | ECR package with impact analysis and recommended disposition |
| Outputs | Decision record, action items, ECO issuance, updates to the change log |

**Best practice**: Keep authority levels documented, avoid unbounded delegation, and require safety and quality representation for changes touching safety-related items.

### Configuration Management in Software and AI/ML for Robotics

#### Version Control and Branching

- Use a distributed version control system (e.g., Git) with protected main branches, mandatory code review, and required automated checks before merge.
- Adopt a branching strategy appropriate to release cadence (trunk-based with feature flags, or release branches for long-supported fielded versions).
- Sign commits and tags where integrity and provenance matter.
- Tag every released build with an immutable identifier that maps to the source revision.

#### Build and Release Reproducibility

- Build in pinned, versioned containers or hermetic environments; record compiler versions, flags, and dependency lock files.
- Generate a **Software Bill of Materials (SBOM)** (e.g., in SPDX or CycloneDX format) for every release to support vulnerability management and license compliance.
- Store artifacts in a controlled artifact repository with checksums and signatures.
- [Inference] Bit-for-bit reproducible builds are desirable but not always achievable, particularly with toolchains that embed timestamps or nondeterministic elements; the degree required depends on the assurance level of the product.

#### Machine Learning Artifact Control

ML systems add configuration items that traditional CM practice does not cover well. A trained model is a function of code, data, hyperparameters, random seeds, and the training environment.

- **Dataset versioning**: Track immutable dataset snapshots with content hashes and record provenance, labeling guidelines, and known limitations.
- **Model registry**: Store model artifacts with metadata (training data version, code revision, metrics, approval status, intended operating domain).
- **Lineage**: Record the link from deployed model back to the training run, dataset, and code that produced it.
- **Promotion gates**: Require evaluation against a fixed validation suite, including relevant-environment scenarios, before promotion to a fielded baseline.
- **Retraining as a change**: A retrained model is a new configuration item version; treat it as a change subject to impact analysis, verification, and CCB disposition proportional to its risk.
- Tools such as DVC, MLflow, and similar registries are commonly used for these purposes; selection depends on organizational context.

#### Parameter and Calibration Management

Robotic behavior often depends more on parameters than on code (PID gains, speed limits, kinematic offsets, camera intrinsics and extrinsics, safety zone geometry).

- Store parameters as version-controlled, schema-validated files rather than ad hoc edits on the device.
- Record per-unit calibration data against the serial number.
- Protect safety-related parameters with checksums or signatures, and require an approved change process to modify them.
- Detect and report **configuration drift** between the intended and actual device state.

### Example: Change Control with an Automated Change Record and Effectivity

**Example**

The following Python sketch models a simplified change request with impact-driven routing, CCB disposition, and effectivity by serial number range. It illustrates data structure and logic, not a production system.

```python
from dataclasses import dataclass, field
from enum import Enum
from typing import List, Optional

class Status(Enum):
    SUBMITTED = "submitted"
    APPROVED = "approved"
    REJECTED = "rejected"
    DEFERRED = "deferred"
    IMPLEMENTED = "implemented"
    CLOSED = "closed"

@dataclass
class ChangeRequest:
    ecr_id: str
    title: str
    affected_cis: List[str]
    safety_related: bool
    affects_interface: bool
    cost_impact_usd: float
    status: Status = Status.SUBMITTED
    effectivity: Optional[range] = None   # serial-number range
    history: List[str] = field(default_factory=list)

    def classify(self) -> str:
        if self.safety_related or self.affects_interface or self.cost_impact_usd > 10_000:
            return "Class I"
        return "Class II"

    def required_approvers(self) -> List[str]:
        approvers = ["Chair", "CM Manager"]
        if self.safety_related:
            approvers.append("Safety Lead")
        if self.affects_interface:
            approvers.append("Systems Engineering")
        if self.classify() == "Class I":
            approvers.append("Quality")
        return approvers

    def decide(self, decision: Status, note: str):
        self.status = decision
        self.history.append(f"{decision.value}: {note}")

ecr = ChangeRequest(
    ecr_id="ECR-0217",
    title="Reduce collaborative-mode speed limit in palletizing cell",
    affected_cis=["SAFETY-PARAMS-CELL-A", "HMI-OPERATOR-GUIDE"],
    safety_related=True,
    affects_interface=False,
    cost_impact_usd=2_500.0,
)

print(ecr.ecr_id, ecr.classify())
print("Approvers:", ", ".join(ecr.required_approvers()))

ecr.decide(Status.APPROVED, "Approved with retrofit of fielded units")
ecr.effectivity = range(1001, 1141)   # serials 1001-1140
print("Status:", ecr.status.value)
print("Effectivity:", ecr.effectivity.start, "to", ecr.effectivity.stop - 1)
```

**Output**



```
ECR-0217 Class I
Approvers: Chair, CM Manager, Safety Lead, Quality
Status: approved
Effectivity: 1001 to 1140
```

The class and approver rules above are illustrative thresholds; real programs define them in the CM Plan. A production implementation would additionally persist records in a controlled system, enforce authentication and audit logging, link to the affected artifacts, and prevent unauthorized status transitions.

### Configuration Status Accounting

CSA provides the authoritative answer to "what is the configuration of unit X, and what changes apply to it?"

**Key Points**

- **Recorded data**: CI identifiers and revisions, baseline contents, approved-change status, open and closed ECRs and ECOs, deviations and waivers, unit-level as-built and as-maintained configurations, and software and model versions per device.
- **Reports**: Baseline status, change status and aging, effectivity reports, deviation logs, "where-used" and "what-changed" reports, and fleet version distribution.
- **Data integrity**: Records should be immutable or append-only with timestamped, attributable entries.
- **Automation**: Modern practice derives much of CSA data automatically from version control, build systems, artifact repositories, PLM/ERP, and fleet management tools, reducing manual transcription errors.
- **Fleet view**: For deployed robots, CSA should reflect the actual installed firmware, software, model, and parameter versions (as-maintained), including units that failed to update.

### Configuration Verification and Audits

| Audit | Purpose | Typical Timing |
| --- | --- | --- |
| Functional Configuration Audit (FCA) | Verify that the CI has achieved the performance and functional characteristics specified in its requirements, using test evidence | Before or at the completion of qualification testing |
| Physical Configuration Audit (PCA) | Verify that the as-built CI conforms to its technical documentation (the product baseline) | After the first production article or before production release |
| Software configuration audit | Verify that delivered software matches its identified version, build records, and documentation | At release |
| In-process and periodic audits | Verify compliance with the CM Plan and process | Recurring |
| Fleet configuration audit | Compare actual deployed states with the authorized operational baseline | Continuous or scheduled |

Audit findings are recorded, assigned corrective actions, and tracked to closure through the change process.

### Integration with Other Systems Engineering Processes

- **Requirements management**: Requirements are CIs; changes to them propagate through traceability links to design and verification.
- **Interface management**: ICDs are controlled documents, and interface changes typically require agreement among all affected parties before approval.
- **Risk management**: Each change is assessed for new or altered risk, and open risks may drive change requests.
- **Verification and validation**: Verification evidence is tied to a specific configuration; a change may invalidate previously collected evidence and require regression testing.
- **Technology maturity**: A modified or newly applied technology may alter its readiness level until revalidated in the relevant environment.
- **Supply chain and obsolescence**: Component end-of-life notices trigger changes, form-fit-function evaluations, and possible requalification.
- **Manufacturing and quality**: Production processes follow the released product baseline, and nonconformances feed the deviation and waiver process.
- **Operations and maintenance**: Field modifications, service bulletins, and software updates follow the same disciplined control to avoid fleet fragmentation.

### Tools and Infrastructure

| Function | Representative Tool Types |
| --- | --- |
| Source and document version control | Git-based platforms, document management systems |
| Product data and BOM management | Product Lifecycle Management (PLM) and ERP systems |
| Requirements and traceability | Requirements management tools, model-based systems engineering (MBSE) repositories |
| Change and issue tracking | Workflow tools with configurable ECR/ECO forms and approvals |
| Build and release | CI/CD pipelines, artifact repositories, signing services |
| ML lifecycle | Dataset versioning, experiment tracking, model registries |
| Fleet configuration | Over-the-air update platforms, device management, infrastructure-as-code |
| Infrastructure | Declarative deployment definitions kept in version control |

Tool selection should follow the process, not the reverse; tools should enforce the CM Plan's workflows, permissions, and audit trails.

### Model-Based Systems Engineering and Digital Thread Considerations

In MBSE environments, the system model itself becomes a controlled item. Practices include versioning model repositories, defining baselines of model states, reviewing model changes through the CCB, and maintaining traceability between model elements, requirements, and verification artifacts. The **digital thread** concept links data across the lifecycle (requirements, design, manufacturing, test, and operation) so that a change in one artifact can be traced to its downstream consequences. [Unverified] The completeness of a digital thread in practice depends heavily on tool interoperability and organizational discipline.

### Common Pitfalls and Best Practices

**Common pitfalls**

- **Uncontrolled parameter edits** on deployed robots that silently diverge from the approved baseline.
- **Baseline erosion**: Frequent informal changes that bypass the CCB until documentation no longer matches the product.
- **Over-bureaucracy**: Applying full Class I rigor to trivial changes, prompting workarounds and shadow processes.
- **Incomplete impact analysis**, especially missing indirect effects on safety functions, verification evidence, or interfaces.
- **Missing effectivity**, leaving uncertainty about which units incorporate a change.
- **Unversioned data and models**, making ML behavior impossible to reproduce or explain.
- **Toolchain drift**: Changing compilers or libraries without treating the change as a controlled item.
- **Delayed CM**: Starting CM after design is well advanced, leading to lost history and reconstructive effort.
- **Documentation lag**: Releasing changes before documentation and training are updated.
- **Ignoring supplier configuration**: Accepting purchased items without controlling their versions and change notifications.

**Best practices**

- Write a **CM Plan** early that defines CIs, naming, baselines, roles, CCB structure, change classes, and audit approach.
- Scale rigor to risk, with the strictest control on safety-related and interface-defining items.
- Automate evidence capture: link commits, builds, test results, and approvals to change records.
- Require traceability from every change to its rationale, impact analysis, verification evidence, and approval.
- Preserve the ability to rebuild any released baseline, including tools and environments.
- Treat data, models, and parameters as first-class configuration items.
- Reconcile the as-designed, as-built, and as-maintained views periodically, including fleet audits.
- Define an expedited, but still recorded, path for emergency safety changes.
- Include suppliers in the change notification chain through contractual requirements.
- Review CM metrics (change cycle time, backlog aging, audit findings, configuration drift incidents) to improve the process.

**Conclusion**

Configuration Management and Change Control give robotics and automation programs a disciplined way to know exactly what they have built, why it is that way, and what will happen when it changes. By combining clear identification of configuration items, formally managed baselines, risk-proportionate change control through Configuration Control Boards, accurate status accounting, and independent verification through audits, teams maintain traceability and integrity from concept through fielded operation. Extending these practices to software builds, machine-learning artifacts, calibration data, and fleet state addresses the realities of modern software-intensive robotic systems, and integrating CM with requirements, risk, verification, and supply chain processes ensures that change remains a managed activity rather than a source of uncontrolled risk.

**Related Topics**

- Configuration Control Board charters, authority matrices, and escalation policies
- Product Lifecycle Management (PLM) and Bill of Materials structures (EBOM, MBOM, SBOM)
- Interface Control Documents and interface management
- Requirements traceability and impact analysis techniques
- Software Bill of Materials (SPDX, CycloneDX) and supply chain security
- Machine learning operations (MLOps): dataset versioning, model registries, and lineage
- Over-the-air update architectures and fleet configuration management for robots
- Functional and Physical Configuration Audit procedures
- Deviations, waivers, and nonconformance management
- Obsolescence management and form-fit-function analysis
- Safety-related change management and re-certification triggers
- Model-Based Systems Engineering model configuration and the digital thread