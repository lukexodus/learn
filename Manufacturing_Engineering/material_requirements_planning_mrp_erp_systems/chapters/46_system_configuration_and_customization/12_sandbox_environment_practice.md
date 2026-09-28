## Sandbox Environment Practice


### Definition and Purpose

Sandbox Environment Practice refers to the disciplined use of an isolated, low-governance system environment for exploratory configuration, prototyping, and hands-on learning — distinct in purpose from the formally governed Development, Quality Assurance, and Production environments described in Configuration Management and Transport of Changes. A sandbox exists specifically to allow experimentation, trial-and-error configuration, and skill-building without the risk of introducing untested or unauthorized changes into the controlled system landscape that ultimately reaches production.

Sandbox practice is where consultants and key users validate configuration hypotheses, rehearse Implementation Guide navigation, and test "what-if" scenarios before committing a validated approach to the formal Development environment for transport into the governed landscape.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Business Requirement / Fit-Gap Question] --> B[Sandbox Exploration and Prototyping]
    B --> C{Approach Validated?}
    C -->|No| B
    C -->|Yes| D[Formal Configuration in Development Environment]
    D --> E[Transport of Changes to QA/Production]
```

Critically, a sandbox sits *outside* the governed transport chain entirely — it is not a starting point within the Dev → QA → Production sequence, but a separate, disconnected space used to inform what is eventually built correctly within that sequence.

### Sandbox vs. the Governed Landscape

```mermaid
flowchart TD
    subgraph Governed["Governed Landscape"]
        DEV[Development] -->|Transport| QA[Quality Assurance]
        QA -->|Transport| PROD[Production]
    end
    subgraph Isolated["Isolated Sandbox"]
        SB[Sandbox Environment]
    end
    SB -.informs, does not transport into.-> DEV
```

**Key Points**

- No transport path exists, or should exist, directly from a sandbox into the governed Dev/QA/Production chain; anything validated in sandbox must be manually and deliberately re-created in the Development environment to enter the formal, auditable transport lineage
- This separation is deliberate: allowing sandbox-to-governed-landscape transport would undermine the very isolation that makes sandbox experimentation low-risk, since untested or half-formed configuration could otherwise leak into environments relied upon for genuine testing and audit

### Common Sandbox Use Cases

**Key Points**

- **Fit-Gap Validation**: During Fit Gap Analysis Techniques, consultants use sandbox environments to quickly test whether a specific standard configuration setting genuinely satisfies a requirement, without needing to formally document and transport a trial configuration through governed change control for what may turn out to be a dead-end approach
- **Key User Training and Familiarization**: Business process owners and future super-users practice navigating the Implementation Guide and executing transactions in a safe space where mistakes carry no downstream consequence, supporting the change management goals referenced throughout Business Process Workshops
- **Consultant Skill Validation**: Functional consultants new to a specific module or platform version use sandbox space to confirm their understanding of a configuration mechanism's actual behavior before committing to a Technical Specification's stated approach
- **Demonstration Preparation**: Consultants prepare and rehearse the system demonstrations used in Business Process Workshops within a sandbox, ensuring the demonstrated scenario behaves as expected before presenting it live to business stakeholders

### Sandbox Governance Considerations

Despite its low-stakes, exploratory purpose, sandbox environments still warrant some baseline governance to remain useful and safe.

| Governance Element | Purpose |
| --- | --- |
| Periodic Refresh/Reset | Restores the sandbox to a clean baseline state periodically, preventing accumulated exploratory changes from confusing future use or misleading users about the "real" system state |
| Data Isolation | Ensures sandbox data (which may include realistic or copied production-like data for testing purposes) is appropriately masked or synthetic where sensitive information is involved |
| Access Scope | Broader access is generally appropriate in sandbox than in governed environments, given the lower risk profile, though this should not extend to bypassing genuine data privacy requirements |
| Explicit "Not for Transport" Labeling | Environment naming and access conventions should make clear to all users that sandbox configuration is not evaluated for or eligible for transport, preventing accidental confusion with the Development environment |

**Key Points**

- Periodic sandbox refresh is particularly important because unlike Development, QA, and Production — which maintain a coherent, traceable configuration history via transport — a sandbox accumulates ad hoc, undocumented, and potentially contradictory exploratory changes over time that have no inherent value once the exploration they supported is complete
- [Inference] The appropriate refresh cadence varies significantly by project phase and organizational practice; more frequent refresh (e.g., before each major training session) is common during active Realization, while less frequent refresh may suffice during quieter periods, though this is an operational judgment rather than a fixed standard

### Sandbox as a Risk-Reduction Mechanism for Configuration Complexity

**Key Points**

- Certain configuration domains discussed elsewhere in this chapter — particularly MRP Configuration and Workflow and Approval Configuration — involve complex parameter interactions that are difficult to predict analytically and benefit substantially from hands-on trial before formal configuration; sandbox environments provide a natural, low-risk venue for this kind of exploratory validation ahead of committing configuration to the governed Development environment
- Sandbox use in this context complements, rather than replaces, the more structured Conference Room Pilot validation discussed in Fit Gap Analysis Techniques: sandbox exploration typically precedes and informs individual configuration decisions at a granular level, while Conference Room Pilots validate the integrated, end-to-end behavior of multiple configuration decisions working together against realistic business scenarios

### Relationship to Training and Change Management

**Key Points**

- Sandbox access extended to business users ahead of formal training and go-live is a commonly cited change management practice, allowing early familiarization that reduces adoption friction and anxiety compared to a business user's first system exposure occurring only during formal training or, worse, at go-live itself
- This use case directly supports the change management dimension of Business Process Workshops and Design Sessions, where user comfort with the target system meaningfully affects the quality and confidence of design decisions made during to-be process discussions

### Sandbox Lifecycle Across the Project

```mermaid
flowchart LR
    A[Project Preparation: Sandbox Provisioned] --> B[Blueprint Phase: Fit-Gap Validation Use]
    B --> C[Realization Phase: Configuration Prototyping and Key User Training]
    C --> D[Testing Phase: Reduced Use - Governed Environments Now Primary]
    D --> E[Post Go-Live: Ongoing Training and Change Exploration Use]
```

**Key Points**

- Sandbox usage intensity typically peaks during Blueprint and early Realization, when exploratory validation needs are highest, and diminishes as the project moves into formal Testing phases where governed environments become the primary focus
- Many organizations retain a sandbox environment permanently post-go-live, repurposed for ongoing user training, testing potential future enhancements, and safe exploration ahead of subsequent phases or upgrade projects — extending its value beyond the initial implementation timeline

### Common Pitfalls

- Allowing sandbox configuration to be perceived as "already done" and skipped over during formal Development environment configuration, when in fact sandbox exploration was never intended to enter the governed transport lineage
- Infrequent or absent sandbox refresh, leading to a confusing, contradictory environment state that undermines its value for both training and exploratory validation
- Granting sandbox access using real, unmasked production-sensitive data without appropriate data privacy consideration, particularly when sandbox access is extended broadly to business users for training purposes
- Treating sandbox validation as equivalent to Conference Room Pilot validation, when the two serve different purposes — granular exploratory validation versus integrated end-to-end scenario testing
- Failing to clearly communicate the "not for transport" nature of sandbox environments, risking user confusion about which environment represents the authoritative, governed configuration state

**Next Steps**

- Configuration Management and Transport of Changes
- Fit Gap Analysis Techniques
- MRP Configuration: Planning Strategies, MRP Types, Lot Size Settings, and Time Fences
- Business Process Workshops and Design Sessions
- Change Management and Stakeholder Alignment
- Unit Testing and Test Case Design