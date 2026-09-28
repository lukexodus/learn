## Fit Gap and Blueprint Workshop Simulation


### Purpose and Scope

This capstone exercise simulates the fit-gap analysis and business blueprint workshop phase that follows ERP vendor selection and precedes system configuration — the phase where an organization's actual business processes are compared against the selected system's standard (out-of-the-box) functionality, and every mismatch is documented, classified, and resolved into a concrete design decision. Where the vendor selection simulation decides *which* system, this exercise decides *how that system will actually work* for the organization's manufacturing planning processes, producing the blueprint document that governs subsequent configuration.

### Position in the Implementation Lifecycle

| Phase | Output |
| --- | --- |
| Vendor Selection | Chosen ERP platform |
| Project Preparation | Project charter, team structure, timeline |
| **Fit-Gap / Blueprint** | **Documented business process design, gap list, configuration decisions** |
| Realization / Configuration | System configured per blueprint decisions |
| Testing | Validated configuration against test scripts |
| Go-Live and Support | Production cutover |

**Key Points**

- Blueprint is widely regarded as the highest-leverage phase of an ERP implementation: decisions made here (or missed here) directly determine configuration effort, customization cost, and downstream testing scope. Errors or omissions surfaced late — during testing or after go-live — are substantially more expensive to correct than those caught during blueprint, a pattern often summarized as the implementation cost curve rising steeply the later a gap is discovered.

### Step 1: Document Current-State ("As-Is") Process

**1a.** Select a representative manufacturing planning process for the exercise — e.g., the end-to-end MRP cycle from sales order to production order release, established across this chapter's earlier labs.

**1b.** Map the as-is process as a sequence of steps, actors, and systems touched, including manual workarounds and spreadsheet-based steps that exist specifically because the legacy system lacks certain functionality (a common and important category, since these often represent hidden requirements that must be explicitly carried into the gap analysis).

**As-Is process example** (abbreviated):

| Step | Actor | System/Tool |
| --- | --- | --- |
| Sales order entered | Sales admin | Legacy order entry system |
| Order manually re-keyed into planning spreadsheet | Planner | Excel |
| MRP run against spreadsheet model | Planner | Excel (macro-driven) |
| Planned orders manually reviewed and converted | Planner | Legacy production module |
| Component shortages manually cross-checked | Planner | Separate inventory spreadsheet |

### Step 2: Document Future-State ("To-Be") Process Using Standard Functionality

**2a.** Walk the same process through the selected ERP system's standard functionality, using the Building a BOM and Routing lab's Production Version concept and the end-to-end MRP cycle lab's run logic as the target-state reference.

**2b.** For each as-is step, determine whether standard system functionality can perform it natively, partially, or not at all.

### Step 3: Classify Each Gap

**Fit-gap classification framework:**

| Classification | Definition | Typical Resolution |
| --- | --- | --- |
| **Fit** | Standard functionality fully covers the requirement | No action; adopt standard process |
| **Gap — Configuration** | Requirement met via configuration (parameter/setting changes), no code changes | Configuration during Realization phase |
| **Gap — Workaround** | Requirement met via a process change or manual step outside the system | Documented in end-user procedures |
| **Gap — Customization (Extension)** | Requirement requires custom development (code, custom fields, custom reports) that does not alter core system logic | Custom development, scoped and estimated |
| **Gap — Customization (Core Modification)** | Requirement requires altering core system logic/code | Highest risk; strongly discouraged in most modern cloud ERP implementations due to upgrade-path risk |

**Key Points**

- Most modern implementation methodologies, particularly for cloud/SaaS ERP platforms, apply strong governance against Core Modification gaps specifically because they break the vendor's standard upgrade path — a system with core modifications often cannot accept vendor patches or version upgrades without re-applying and re-testing the modification, a recurring and expensive maintenance burden.
- A disciplined blueprint process pushes as many gaps as possible toward Fit or Configuration, treating Customization as a last resort requiring explicit business justification and sign-off — not a default response to any mismatch.

### Step 4: Score and Document Gaps in the Exercise

Using the end-to-end MRP cycle as the process under review, an illustrative gap list:

| Gap ID | As-Is Requirement | Standard Fit? | Classification | Business Justification for Gap |
| --- | --- | --- | --- | --- |
| G-01 | Spreadsheet-based MRP netting | Fully replaced by native MRP engine | Fit | N/A |
| G-02 | Manual component shortage cross-check | Native exception message reporting covers this | Fit | N/A |
| G-03 | Custom lot-size rounding rule unique to one product line | Not supported by standard lot-sizing procedures | Gap — Customization (Extension) | Product line has a contractual packaging constraint not expressible via standard FOQ/POQ |
| G-04 | Legacy approval workflow requiring dual sign-off on planned order conversion above a dollar threshold | Not present in standard order conversion | Gap — Configuration (if the ERP has native workflow/approval engine) or Extension (if not) | Internal financial control requirement |
| G-05 | Specific customer-facing order confirmation document format | Standard system output format differs from customer's required format | Gap — Configuration (form/output modification, typically low-risk) | Contractual customer requirement |

**4a.** For each gap, the exercise requires learners to explicitly answer: *is this a genuine business requirement, or is it "how we've always done it"?* — distinguishing true requirements from process inertia is one of the most valuable, and most frequently skipped, disciplines in real fit-gap work.

### Gap Resolution Decision Flow

```mermaid
flowchart TD
    AsIs["Document As-Is Process Step (svg_diagram)"] --> Compare["Compare Against Standard Functionality"]
    Compare --> FitCheck{"Standard Functionality Covers It?"}
    FitCheck -->|"Yes"| Fit["Classification: Fit - Adopt Standard"]
    FitCheck -->|"No"| GapType{"Resolvable via Configuration?"}
    GapType -->|"Yes"| Config["Classification: Gap - Configuration"]
    GapType -->|"No"| Justify{"Genuine Business Requirement?"}
    Justify -->|"No, process inertia"| ChallengeAsIs["Challenge and Redesign As-Is Process"]
    Justify -->|"Yes"| WorkaroundCheck{"Manual Workaround Acceptable?"}
    WorkaroundCheck -->|"Yes"| Workaround["Classification: Gap - Workaround"]
    WorkaroundCheck -->|"No"| CustomCheck{"Core Modification Required?"}
    CustomCheck -->|"No, extension only"| Extension["Classification: Gap - Customization Extension"]
    CustomCheck -->|"Yes"| CoreModWarn["Classification: Gap - Core Modification (Escalate for Governance Review)"]
```

### Step 5: Build the Blueprint Document

**5a.** Consolidate all fit determinations, gap classifications, and resolution decisions into a structured blueprint document per process area, including: process flow diagrams (to-be), configuration decisions with rationale, list of approved customizations with estimated effort, and open decisions requiring further stakeholder input.

**5b.** For each approved Configuration gap, translate the decision into concrete system settings — directly connecting back to the specific fields and parameters established in this chapter's hands-on labs (e.g., G-04's approval workflow resolution should specify the actual control key, release strategy, or workflow condition to be configured, using the same level of field-level specificity as the BOM/Routing and MRP labs).

**5c.** For each approved Customization gap, produce a functional specification summary sufficient to hand off to a technical development team: trigger condition, expected input/output, and integration points with standard system objects (e.g., G-03's custom lot-sizing extension must specify exactly where in the standard MRP netting sequence — established in the spreadsheet MRP model and lot-sizing comparison labs — the custom rounding logic intercepts the standard calculation).

### Common Lab Errors and Diagnostics

**Key Points**

- **Under-classifying gaps as Configuration when they actually require Extension**: a common estimation error that understates implementation effort and timeline; the lab should require learners to justify *why* a given gap is achievable through configuration alone, citing the specific configuration mechanism (not just asserting it is possible).
- **Failing to challenge as-is process steps that exist only due to legacy system limitations**: carrying forward a manual spreadsheet workaround as a "requirement" simply because it has always existed, without asking whether the new system's native functionality eliminates the underlying need for it, inflates the gap list unnecessarily and is one of the most common real-world blueprint failures.
- **Approving Core Modification gaps without escalation**: bypassing governance review for a core modification, given its long-term upgrade-path cost, is a frequent root cause of costly, hard-to-maintain ERP implementations; the decision flow above deliberately routes this classification to a mandatory escalation step rather than allowing it as a normal resolution path.
- [Inference] Because blueprint workshops involve multiple functional stakeholders with differing priorities (similar in structure to the cross-functional dynamic in the S&OP scenario planning exercise), courses commonly run this lab as a facilitated group exercise where different participants represent different functional areas (Sales wanting the customer-specific document format preserved exactly, IT wanting to minimize customization scope, Finance wanting the approval workflow preserved) — the specific role-play structure varies by course, but the underlying tension between competing stakeholder priorities during gap resolution is a well-established characteristic of real blueprint workshops.

### Related Topics

**Related Topics**

- Business Process Reengineering vs. Process Preservation in ERP Implementations
- Configuration vs. Customization Governance Frameworks
- Functional Specification Writing for ERP Extensions
- Test Script Design Traceable to Blueprint Decisions
- Change Management: Communicating Gap Resolutions to Affected Teams
- Capstone: Full ERP Implementation Roadmap from Selection Through Go-Live