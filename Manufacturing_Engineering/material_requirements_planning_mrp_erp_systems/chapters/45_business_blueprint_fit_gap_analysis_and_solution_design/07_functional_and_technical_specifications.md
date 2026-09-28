## Functional and Technical Specifications


### Definition and Purpose

Functional and Technical Specifications are the paired documentation artifacts that translate a gap resolution decision — specifically one classified as requiring Extension under the WRICEF framework — into a build-ready blueprint. The Functional Specification (FS) captures *what* the extension must do in business terms, authored primarily by a functional consultant in collaboration with the business process owner. The Technical Specification (TS) captures *how* the extension will be built, authored by a technical developer based on the approved FS.

Together, these documents form the bridge between Solution Design (Fit-Gap, Gap Resolution, Clean Core classification) and Realization (build, unit test), and they are the primary reference used during code review, unit testing, and future maintenance.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Gap Resolution: Extension Selected] --> B[Clean Core Extensibility Classification]
    B --> C[Functional Specification]
    C --> D[Technical Specification]
    D --> E[Build/Development]
    E --> F[Unit Test]
    F --> G[Integration Test]
```

Every WRICEF object approved for development should have a corresponding FS/TS pair, cross-referenced back to its originating Requirement ID in the Requirements Traceability Matrix, preserving end-to-end traceability from business need through to code artifact.

### Functional Specification: Purpose and Authorship

The FS is a business-language document, written to be reviewable and approvable by the process owner without requiring technical expertise. It answers: what must this extension accomplish, under what conditions, for whom, and how will success be measured.

**Key Points**

- Authored by the functional consultant, in direct collaboration with the business process owner who requested the underlying requirement
- Must be reviewable and sign-off-able by a non-technical business stakeholder
- Should never contain implementation detail (database tables, technical object names, code logic) — that belongs exclusively in the TS
- Serves as the primary input the developer uses to author the TS, and as the reference used to validate the built object during UAT

### Functional Specification Structure

| Section | Content |
| --- | --- |
| Header/Metadata | WRICEF ID, Requirement ID reference, author, version, status |
| Business Background | Why this extension is needed; link to the originating gap |
| Business Process Context | Where in the process flow this object is triggered/used |
| Functional Requirements | Detailed description of expected behavior, inputs, outputs |
| Business Rules/Logic | Calculation rules, validation conditions, approval thresholds — stated in business terms |
| Screen/Report Layout (if applicable) | Mockup or wireframe of user-facing output |
| Exception Handling | Expected behavior for error conditions, edge cases |
| Volume/Frequency | Expected transaction volume, execution frequency |
| Acceptance Criteria | Conditions that define successful, testable completion |
| Sign-off | Business owner approval record |

### Example Functional Specification Excerpt

**Requirement Reference**: FIN-0033 (local statutory compliance report)

**Functional Requirements** (illustrative excerpt):

- The report must extract posted journal entries for a selected fiscal period and company code
- Output must group entries by statutory account category per local regulatory taxonomy
- Report must exclude entries flagged as intercompany eliminations
- Output format must match the prescribed government submission template (PDF and structured data export)

**Business Rules**:

- Only entries with posting status "Final" are included; entries in "Parked" or "Draft" status are excluded
- Rounding must follow local statutory rounding convention (nearest whole currency unit)

**Acceptance Criteria**: Report output reconciles to trial balance totals for the selected period within a zero-variance tolerance.

### Technical Specification: Purpose and Authorship

The TS translates the FS into a concrete, implementable design. It is authored by the assigned developer and is expected to contain sufficient technical detail that development can proceed without further clarification from the business side, and that a different developer could maintain the object later using the TS alone.

**Key Points**

- Authored by the technical developer, using the approved FS as the sole source of business requirement
- Should reference specific technical objects: programs, tables, APIs, extension points, function modules/classes
- Must explicitly identify the extensibility tier used (in-app extension point, side-by-side API, or — if applicable — an approved core modification exception), maintaining consistency with Clean Core governance
- Includes technical risk and performance considerations not visible at the functional level

### Technical Specification Structure

| Section | Content |
| --- | --- |
| Header/Metadata | WRICEF ID, linked FS version, developer, estimated effort |
| Technical Approach Summary | High-level design pattern selected |
| Extensibility Classification | In-app / side-by-side / core modification (with exception reference if applicable) |
| Data Model | Tables/objects read, tables/objects written, field-level mapping |
| Logic/Pseudocode | Step-by-step processing logic, algorithm detail |
| Interfaces/Dependencies | Other objects, APIs, or systems this object depends on or triggers |
| Error Handling | Technical exception handling, logging, rollback behavior |
| Performance Considerations | Expected data volume impact, indexing needs, batch vs. real-time execution |
| Unit Test Plan | Test cases derived from FS acceptance criteria |
| Transport/Deployment Notes | Migration path across environments (dev → QA → production) |

### Example Technical Specification Excerpt

**Linked FS**: FIN-0033-FS-v1

**Technical Approach Summary**: Custom report object built via released reporting framework extension point, reading from standard posted-document tables via released API rather than direct table access, to preserve Clean Core compliance.

**Extensibility Classification**: In-App Extensibility — Tier 1 (custom report using released data extraction API)

**Logic/Pseudocode** (illustrative):

```plaintext
FOR each Company Code selected:
    RETRIEVE posted journal entries WHERE status = "Final"
        AND fiscal period = selected period
        AND NOT flagged as intercompany elimination
    GROUP entries BY statutory account category
    APPLY local rounding rule to each grouped total
    RENDER output in prescribed statutory template format
    EXPORT as PDF and structured data file
```

**Performance Considerations**: Estimated volume of 50,000–80,000 journal line items per period per company code; recommend background/batch job execution rather than real-time on-demand generation given expected runtime.

### The FS-to-TS Handoff Process

```mermaid
flowchart TD
    A[Business Requirement + Gap Resolution] --> B[Functional Consultant Drafts FS]
    B --> C[Business Owner Reviews FS]
    C --> D{FS Approved?}
    D -->|No| B
    D -->|Yes| E[Developer Drafts TS from Approved FS]
    E --> F[Technical Lead Reviews TS]
    F --> G{TS Approved?}
    G -->|No| E
    G -->|Yes| H[Development Begins]
```

**Key Points**

- FS sign-off should occur *before* TS drafting begins; developing a TS against an unapproved FS risks rework if business requirements shift during FS review.
- A technical lead or architect should review the TS specifically for Clean Core compliance and adherence to established integration/data architecture patterns before development starts, not only for logical correctness.

### Version Control and Change Management

Both FS and TS are living documents during Realization, and changes must be version-controlled with a clear change log, since a specification drafted before build may require revision during development or testing.

| Field | Purpose |
| --- | --- |
| Version Number | Sequential revision identifier |
| Change Description | Summary of what changed from prior version |
| Change Requestor | Who initiated the change |
| Impact Assessment | Effort/schedule impact of the change |
| Re-approval Status | Whether business/technical sign-off must be re-obtained |

A material change to an FS after development has started should trigger formal change control rather than informal developer-business negotiation, since undocumented scope drift is a common source of testing and UAT discrepancies.

### Traceability Linkage

Both documents should carry explicit forward and backward reference identifiers to preserve the full traceability chain established in the Requirements Traceability Matrix:

$$\text{Requirement ID} \rightarrow \text{Gap Resolution Decision} \rightarrow \text{FS ID} \rightarrow \text{TS ID} \rightarrow \text{Test Case ID}$$

This chain allows any test failure, defect, or post-go-live support issue to be traced back to its originating business requirement, and conversely allows any requirement change to identify every downstream artifact requiring review.

### Common Pitfalls

- Allowing developers to begin coding from a draft or unapproved FS, causing rework when the business owner requests changes during formal review
- FS documents that drift into technical implementation detail, or TS documents that omit sufficient logic detail for independent maintainability
- Missing or inconsistent WRICEF ID and Requirement ID cross-referencing, breaking the traceability chain back to the Requirements Traceability Matrix
- Omitting explicit Clean Core extensibility classification from the TS, allowing a core-modifying approach to proceed without governance review
- Treating specifications as one-time documents rather than updating them when scope changes are approved during build or test

**Next Steps**

- WRICEF Object Classification and Estimation
- Clean Core Principle and Extensibility Strategy
- Requirements Traceability Matrix
- Unit Testing and Test Case Design
- Change Request and Scope Control Processes
- Solution Architecture Design