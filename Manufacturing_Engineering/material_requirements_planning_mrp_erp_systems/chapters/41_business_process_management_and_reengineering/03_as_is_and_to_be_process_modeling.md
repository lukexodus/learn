## As Is and To Be Process Modeling


### Overview

As-Is and To-Be modeling is the structured comparison methodology that anchors ERP/MRP implementation projects: documenting how a process currently operates, defining how it should operate once the new system is implemented, and formally analyzing the gap between the two. While briefly introduced under general process mapping techniques, this discipline warrants deeper treatment as its own methodology, since the quality of the As-Is/To-Be exercise directly determines the accuracy of configuration decisions, customization scope, and the organization's readiness for the process changes the new system will impose.

### The As-Is/To-Be Methodology

```mermaid
flowchart TD
    A[Current State Discovery (svg_diagram)] --> B[As-Is Process Model]
    B --> C[Baseline Metrics Capture]
    C --> D[ERP Standard Process Review]
    D --> E[Gap Identification]
    E --> F[Gap Classification]
    F --> G[To-Be Process Design]
    G --> H[To-Be Validation with Stakeholders]
    H --> I[Configuration/Customization Specification]
```



```
### As-Is Modeling

#### Discovery Techniques

- **Interviews**: structured, one-on-one or small-group sessions with process participants, focused on what they actually do rather than what a procedure document says they should do.
- **Direct Observation**: watching the process performed in real conditions, which frequently surfaces undocumented workarounds, manual reconciliation steps, or informal escalation paths that interviews alone miss because participants may not consciously recognize these as distinct "steps."
- **Document Review**: existing SOPs, training materials, and system screenshots — useful as a starting hypothesis, but treated as a hypothesis to verify rather than ground truth, precisely because documented procedure and actual practice commonly diverge.
- **System Log/Transaction Analysis**: examining actual transaction timestamps and sequences in the legacy system to empirically reconstruct the real process flow and timing, which can reveal patterns even participants themselves are unaware of (e.g., a step that is always skipped in practice despite being "required").

**Key Points**
- Discovery techniques are complementary, not substitutable — interviews alone risk capturing an idealized or self-reported version of the process; observation alone risks missing the rationale behind exceptions; document review alone risks describing a process that hasn't been followed in years.
- A common As-Is discovery failure mode is relying solely on management's description of the process, which frequently reflects the *designed* process rather than the process as executed by front-line staff managing real-world exceptions and volume pressure.

#### As-Is Documentation Content

Beyond the process flow diagram itself (using flowchart, swimlane, EPC, or BPMN notation as covered previously), a complete As-Is model typically captures:

| Element | Purpose |
|---|---|
| Process steps and sequence | The core flow |
| Actors/roles per step | Who performs each activity |
| Systems/tools used per step | Including manual workarounds (spreadsheets, email, paper forms) |
| Cycle time per step | Baseline for later improvement measurement |
| Volume/frequency | How often the process executes, informing prioritization |
| Pain points and exceptions | Known problems, bottlenecks, and how exceptions are actually handled |
| Inputs and outputs | Data/documents consumed and produced at each step |

**Key Points**
- Capturing manual workarounds explicitly (a spreadsheet used to track something the legacy system doesn't handle, an email chain used for informal approval) is essential, since these workarounds are often the clearest signal of a genuine functional gap the target ERP will need to address — either through standard functionality, configuration, or acknowledged process change.
- Baseline cycle time and volume metrics captured during As-Is modeling become the benchmark against which To-Be process improvement is measured post-implementation; without this baseline, claimed efficiency gains from the new system cannot be substantiated.

### To-Be Modeling

#### Design Inputs

```mermaid
flowchart LR
    A[As-Is Process Model (svg_diagram)] --> D[To-Be Design Workshop]
    B[ERP Standard Process Capability] --> D
    C[Business Requirements / Strategic Goals] --> D
    D --> E[To-Be Process Model]
```
```

- **As-Is model**: the current-state baseline, providing context for what's changing and why.
- **ERP standard process capability**: what the target system does natively, out of the box, without customization — this is the anchor point for a "fit-to-standard" approach, a common and generally preferred ERP implementation philosophy that minimizes customization by adapting business process to the system's proven standard logic rather than the reverse.
- **Business requirements/strategic goals**: process changes the organization wants regardless of the system change (e.g., consolidating a regional approval step, introducing a new control point) — distinct from changes purely driven by system capability.

**Key Points**

- To-Be design should not simply replicate the As-Is process inside the new system's screens — this "lift and shift" anti-pattern, sometimes called "paving the cow path," preserves legacy inefficiency while incurring the full cost and risk of a new system implementation without capturing its potential benefit.
- Conversely, To-Be design should not disregard legitimate As-Is exceptions purely because they don't fit the system's standard process — some exceptions reflect genuine business necessity (a regulatory requirement, a customer-specific commitment) that must be accommodated through configuration or, where unavoidable, customization.

#### To-Be Documentation Content

The same structural elements as As-Is documentation (steps, actors, systems, cycle time, inputs/outputs), plus:

- **Target system transaction/screen references**: which specific ERP transaction, Fiori app, or screen executes each step, directly linking the process model to system configuration.
- **Configuration dependencies**: which master data settings (e.g., MRP type, approval workflow thresholds — as covered under master data creation workflows) must be configured to realize this process step.
- **Change impact notes**: explicit callouts of what's different from As-Is and why, which becomes direct input to change management and training material.

### Gap Analysis: The Core Output

```mermaid
flowchart TD
    A[As-Is Step (svg_diagram)] --> B{Does ERP Standard Process Cover This?}
    B -->|Fully| C[No Gap - Configure Standard]
    B -->|Partially| D{Can Configuration Close the Gap?}
    B -->|Not at All| E{Is This a Genuine Business Necessity?}
    D -->|Yes| F[Configuration Gap - Close via Setup]
    D -->|No| G[Evaluate: Customize or Change Process]
    E -->|Yes| G
    E -->|No, Legacy Habit Only| H[Process Change - Adopt Standard]
```



```
#### Gap Classification Categories

| Gap Type | Description | Typical Resolution |
|---|---|---|
| No Gap | Standard ERP functionality fully covers the As-Is need | Straightforward configuration |
| Configuration Gap | Standard functionality exists but requires specific setup to match the need | Configuration effort, no custom development |
| Genuine Functional Gap | No standard functionality addresses a legitimate business requirement | Custom development, third-party add-on, or manual workaround acceptance |
| Process Change Opportunity | The As-Is step exists due to legacy system limitation or habit, not genuine business necessity | Adopt the ERP's standard process, retire the legacy step |

**Key Points**
- Distinguishing a "genuine functional gap" from a "process change opportunity" is the single highest-leverage judgment call in gap analysis — misclassifying a legacy habit as a hard requirement leads to unnecessary, costly customization; misclassifying a genuine regulatory or contractual necessity as a legacy habit risks a non-compliant or operationally broken go-live.
- This classification decision should not rest solely with IT/technical consultants, since it requires business-context judgment about which As-Is behaviors reflect genuine necessity — cross-functional fit-gap workshops involving both business process owners and functional consultants are the standard mechanism for making this call with appropriate accountability.

### Fit-to-Standard vs. Customization Trade-off

**Key Points**
- A fit-to-standard bias — defaulting to adapting the business process to the ERP's proven standard logic rather than customizing the system to match every As-Is nuance — is widely favored in modern ERP methodology (e.g., SAP Activate's fit-to-standard workshops) because customization carries ongoing costs: increased testing burden, complicated upgrade paths, and specialized maintenance knowledge requirements that persist for the system's operational life.
- This bias should be a deliberate, documented default rather than an absolute rule — genuine functional gaps tied to regulatory requirements, competitive differentiation, or safety-critical operations legitimately warrant customization despite the added long-term cost, and the gap analysis process exists specifically to surface and justify these exceptions rather than to eliminate customization altogether.

### Validation and Sign-off

- To-Be process models require explicit validation with the business stakeholders who will actually execute the process — a "walkthrough" or workshop review confirming the model accurately represents intended operation before it becomes the basis for configuration.
- **Key Point**: sign-off at this stage is a governance checkpoint analogous to the master data change approval workflows discussed earlier — an unvalidated To-Be model that proceeds directly to configuration risks discovering fundamental misunderstandings only during user acceptance testing, when rework is markedly more expensive than at the design stage.

### Relationship to Downstream Artifacts

```mermaid
flowchart LR
    A[To-Be Process Model (svg_diagram)] --> B[Configuration Specification]
    A --> C[Custom Development Requirements]
    A --> D[Test Script Basis]
    A --> E[Training Material Basis]
    A --> F[Change Impact Assessment]
```
```

**Key Points**

- This is a direct continuation of the artifact-reuse principle introduced under process mapping techniques: the validated To-Be model becomes the shared source for multiple downstream deliverables rather than being redrawn independently for each purpose, reducing both effort and the risk of inconsistency between what was configured, what was tested, and what users were trained on.

### Common Pitfalls

**Key Points**

- Skipping or rushing As-Is discovery under time pressure, proceeding directly to To-Be design based on assumptions — this consistently surfaces as missed requirements during later testing phases, when correction is far more expensive.
- Relying on management-level process descriptions alone for As-Is modeling, missing front-line workarounds and exceptions that reveal genuine functional requirements.
- Treating every As-Is exception as a hard requirement demanding customization, rather than genuinely evaluating whether the exception reflects legacy habit or true business necessity.
- Failing to capture baseline cycle time and volume metrics during As-Is modeling, leaving no empirical basis to demonstrate the new system's process improvements after go-live.
- Proceeding to configuration without formal business stakeholder validation of the To-Be model, risking late-stage discovery of fundamental process misunderstanding.
- Allowing the gap classification decision (genuine gap vs. process change opportunity) to be made unilaterally by technical consultants without adequate business-context input, leading to either unjustified customization or inappropriate rejection of legitimate requirements.

### Related Topics

- Fit-to-standard workshop methodology (e.g., SAP Activate fit-to-standard approach)
- Gap classification frameworks and customization governance/approval processes
- Change management and organizational readiness assessment tied to To-Be process adoption
- Test script development from validated To-Be process models
- Process notation selection (flowchart, EPC, BPMN) for As-Is vs. To-Be documentation
- Baseline metrics capture and post-implementation benefit realization measurement