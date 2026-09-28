## Fit Gap Analysis Techniques


### Definition and Purpose

Fit-Gap Analysis is the structured evaluation process used during ERP implementations to compare documented business requirements against the standard, out-of-the-box capabilities of the selected ERP system. The output classifies each requirement as a "fit" (met by standard functionality) or a "gap" (requiring configuration workarounds, process change, or custom development), and forms the primary decision input for solution design and WRICEF (Workflows, Reports, Interfaces, Conversions, Enhancements, Forms) scoping.

Fit-Gap Analysis sits between requirements gathering and solution design in the Business Blueprint phase:

```mermaid
flowchart LR
    A[Requirements Gathering] --> B[Fit-Gap Analysis]
    B --> C[Solution Design]
    C --> D[Configuration / WRICEF Build]
    D --> E[Testing]
```

### Core Objectives

- Determine the degree of alignment between business processes and standard ERP functionality
- Quantify implementation effort and risk before detailed design begins
- Provide a defensible, documented basis for scope and cost decisions
- Identify opportunities for business process re-engineering rather than customization
- Feed the Requirements Traceability Matrix with classification data for downstream tracking

### Technique 1: Workshop-Based Elicitation and Demonstration

The most common technique pairs live system demonstrations with structured workshops.

**Process:**

1. Functional consultants demonstrate standard ERP process flows to business stakeholders using a pre-configured sandbox or demo environment.
2. Stakeholders react in real time, identifying where the standard flow diverges from current or desired practice.
3. Divergences are logged immediately as candidate gaps, with a facilitator distinguishing genuine functional gaps from user unfamiliarity with new terminology or navigation.

**Key Points**

- Demonstrations should follow realistic end-to-end scenarios rather than isolated transactions, since gaps often emerge at process handoffs rather than within a single screen.
- A scribe role separate from the facilitator is recommended to maintain workshop pace while ensuring accurate capture.

### Technique 2: Requirement-to-Feature Scoring Matrix

This technique formalizes comparison using a weighted scoring model rather than binary fit/gap tags.

**Process:**

1. Each requirement is assigned a business priority weight (commonly MoSCoW: Must, Should, Could, Won't).
2. Each requirement is scored against the ERP's standard capability on a defined scale, for example:

| Score | Meaning |
| --- | --- |
| 5 | Full standard fit, no configuration needed |
| 4 | Fit through standard configuration only |
| 3 | Partial fit; minor enhancement or workaround needed |
| 2 | Significant gap; major customization required |
| 1 | No supporting functionality exists |

3. A weighted gap score is calculated:

$$\text{Weighted Score} = \sum_{i=1}^{n} (\text{Priority}_i \times \text{FitScore}_i)$$

This produces a quantifiable measure that can be aggregated by module or process area to compare overall implementation complexity across business units — useful in multi-entity or multi-country rollouts where scope must be prioritized under budget constraints.

### Technique 3: Process Mapping Overlay (As-Is vs. To-Be vs. Standard)

This technique uses three parallel process maps to visually isolate gaps:

- **As-Is Map**: Current business process, typically in swimlane or BPMN format
- **Standard Map**: The ERP vendor's standard process flow for the equivalent function
- **To-Be Map**: The target process after adopting the ERP, ideally aligned closely to the Standard Map

```mermaid
flowchart TD
    subgraph AsIs[As-Is Process]
        A1[Manual PO Creation] --> A2[Email Approval] --> A3[Manual Invoice Match]
    end
    subgraph Standard[ERP Standard Process]
        B1[System PO Creation] --> B2[Workflow Approval] --> B3[Automated 3-Way Match]
    end
    subgraph Gap[Identified Gaps]
        G1[No email-based approval in standard workflow]
        G2[Manual match rules differ from system tolerance settings]
    end
    AsIs -.compare.-> Standard
    Standard --> Gap
```

Gaps surface visually at points where the As-Is and Standard maps diverge structurally, rather than only through verbal requirement statements. This technique is particularly effective for complex processes with many decision branches, such as Order-to-Cash or Procure-to-Pay.

### Technique 4: Prototype-Driven Validation (Conference Room Pilot)

Rather than relying solely on requirement statements, a Conference Room Pilot (CRP) configures a representative subset of the system with realistic sample data and walks business users through actual end-to-end transactions.

**Process:**

1. Configure a scaled-down but realistic environment reflecting anticipated design decisions.
2. Execute representative transaction scenarios with actual business users at the keyboard (not just observing).
3. Capture friction points, error conditions, and missing functionality encountered during hands-on execution.

**Key Points**

- CRPs are typically run in iterations (CRP1, CRP2) with increasing fidelity, allowing earlier gaps to be resolved before later cycles.
- This technique surfaces usability and data-quality gaps that pure requirement-listing techniques often miss. [Inference] The number of CRP cycles needed varies by project scale and complexity; two cycles is a common but not universal pattern.

### Technique 5: Gap Categorization Framework (Post-Identification)

Once gaps are identified by any of the above techniques, a categorization framework determines resolution path:

| Category | Description | Typical Resolution |
| --- | --- | --- |
| Configuration Gap | Solvable via customizing/config tables | Standard configuration effort |
| Process Gap | Business process itself should change | Change management, process redesign |
| Data Gap | Master data structure doesn't support requirement | Data governance/cleansing initiative |
| Functional Gap | Genuine missing capability | WRICEF development (Enhancement/Report) |
| Integration Gap | Requirement depends on external system | Interface development |
| Legal/Regulatory Gap | Statutory requirement unmet by standard | Localization package or custom development |

Routing each gap through this framework prevents the common failure mode of defaulting every gap to custom development, which inflates cost and increases long-term maintenance burden and upgrade risk.

### Decision Framework: Build vs. Configure vs. Change Process

When a gap is confirmed, a standard decision sequence is applied before committing to development:

```mermaid
flowchart TD
    A[Gap Identified] --> B{Can standard config resolve it?}
    B -->|Yes| C[Apply Configuration]
    B -->|No| D{Can business process change?}
    D -->|Yes, acceptable| E[Redesign Process to Fit Standard]
    D -->|No, mandatory requirement| F{Is it legal/regulatory?}
    F -->|Yes| G[Localization/Compliance Build]
    F -->|No| H[Evaluate Custom WRICEF Development]
    H --> I[Cost-Benefit and TCO Review]
```

This sequence embeds the principle, common across major ERP methodologies, that process adaptation and configuration should be exhausted before custom development is authorized, since customization increases total cost of ownership and complicates future upgrades. [Inference] The strength of this "configure before customize" bias varies by vendor methodology and organizational risk appetite.

### Documentation Output

Fit-Gap Analysis techniques converge on a common deliverable set:

- **Fit-Gap Register**: Master list of all requirements with classification, feeding the Requirements Traceability Matrix
- **Gap Resolution Decision Log**: Records the rationale for each gap's chosen resolution path, supporting later audit and change control
- **Effort/Cost Estimate Summary**: Aggregated development and configuration effort by module, used for business case revision

### Common Pitfalls

- Treating fit-gap as a one-time workshop activity rather than an iterative process refined through CRP cycles
- Allowing subject matter experts to classify their own requirements without independent validation, leading to inflated gap counts
- Failing to distinguish "gap" from "unfamiliarity with new system," which artificially increases customization scope
- Skipping the categorization step and routing all gaps directly to development, bypassing cheaper configuration or process-change alternatives

**Next Steps**

- Requirements Traceability Matrix (linking classified gaps to solution design)
- WRICEF Object Classification and Estimation
- Business Process Re-engineering in ERP Context
- Conference Room Pilot Planning and Execution
- Localization and Statutory Compliance Requirements
- Total Cost of Ownership (TCO) Analysis for Customization Decisions