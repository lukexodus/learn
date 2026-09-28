## Business Needs Assessment and Requirements Gathering


### Overview

Business Needs Assessment and Requirements Gathering is the foundational first phase of the ERP selection lifecycle, occurring before any vendor evaluation, demo, or product comparison. Its purpose is to establish an objective, organization-specific understanding of current-state processes, pain points, and future-state requirements that will serve as the evaluation criteria against which every candidate ERP platform — whether horizontal (SAP, Oracle, Dynamics 365), vertical (Infor, QAD, Epicor), or open-source (Odoo, ERPNext) — is measured. Skipping or rushing this phase is one of the most commonly cited root causes of ERP implementation failure, because it leads organizations to select platforms based on vendor marketing, peer recommendations, or feature checklists rather than a rigorous fit assessment against their own documented needs.

### Key Points

- **Sequencing**: Requirements gathering must precede vendor selection, not run in parallel with or after it; requirements defined in response to a vendor's demo are biased toward that vendor's capabilities rather than the organization's actual needs.
- **Stakeholder breadth**: Requirements must be gathered from every functional area the ERP will touch — finance, procurement, manufacturing/operations, sales, warehouse, IT, and executive leadership — since a requirements set gathered only from IT or only from finance systematically underrepresents operational reality.
- **Current-state documentation**: Before defining future-state requirements, the current-state process landscape (including workarounds, spreadsheets, and shadow systems) must be documented, since these often reveal unmet needs the current system silently fails to serve.
- **Requirements categorization**: Requirements are typically organized into functional (what the system must do), technical (integration, performance, security), and organizational (training, change management capacity) categories.
- **Prioritization discipline**: Not all requirements carry equal weight; a disciplined prioritization method (e.g., MoSCoW — Must have, Should have, Could have, Won't have) prevents "requirements creep" from inflating the evaluation criteria into an unrealistic wish list.

### Requirements Gathering Process Flow

```mermaid
flowchart TD
    A[Define Project Scope and Objectives] --> B[Identify Stakeholders Across All Functional Areas]
    B --> C[Document Current-State Processes and Pain Points]
    C --> D[Conduct Stakeholder Interviews and Workshops]
    D --> E[Compile Raw Requirements List]
    E --> F[Categorize: Functional / Technical / Organizational]
    F --> G[Prioritize via MoSCoW or Weighted Scoring]
    G --> H[Validate Requirements with Stakeholders]
    H --> I[Finalize Requirements Document / RFP Input]
    I --> J[Proceed to Vendor Evaluation]
```

### Stakeholder Interview and Workshop Techniques

- **One-on-one interviews**: Best for understanding individual role-specific pain points and workarounds, particularly useful with senior staff who may not speak candidly in group settings.
- **Cross-functional workshops**: Best for surfacing process handoff gaps between departments (e.g., how a sales order actually flows into production scheduling versus how the org chart implies it should), and for building early stakeholder buy-in.
- **Process walkthroughs / shadowing**: Observing actual work as performed (rather than as described) frequently reveals undocumented manual steps, spreadsheet-based workarounds, and informal escalation paths that formal interviews miss.
- **Survey instruments**: Useful for gathering broad, quantifiable input from a large user population (e.g., "how often do you currently need to manually reconcile inventory counts?") to supplement qualitative interview findings.

### Requirements Categories for MRP/ERP Context

| Category | Example Requirements |
| --- | --- |
| **Functional — Planning/MRP** | Multi-level BOM support, lot-sizing rules needed, forecast-driven vs. order-driven planning, capacity planning depth required |
| **Functional — Manufacturing** | Discrete vs. process vs. mixed-mode support, shop floor data collection method, quality/compliance workflow needs |
| **Functional — Finance** | Multi-entity/multi-currency consolidation, project accounting, regulatory reporting (e.g., tax jurisdictions) |
| **Technical** | Integration requirements (EDI, e-commerce, existing systems), data migration volume/complexity, uptime/performance SLAs |
| **Organizational** | User training capacity, change management readiness, internal IT staffing to support the platform post-go-live |

### Diagram: Requirements Gathering Input Sources (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 240">
<text x="450" y="20" text-anchor="middle" font-size="14" font-weight="bold">Requirements Gathering — Convergent Input Sources (svg_diagram)</text>
<g font-size="11" text-anchor="middle">
<rect x="20" y="50" width="150" height="55" fill="#dbeafe" stroke="#1e3a8a" />
<text x="95" y="80">Stakeholder<tspan x="95" dy="14">Interviews</tspan></text>



```
<rect x="190" y="50" width="150" height="55" fill="#dcfce7" stroke="#166534" />
<text x="265" y="80">Process<tspan x="265" dy="14">Walkthroughs</tspan></text>

<rect x="360" y="50" width="150" height="55" fill="#fef3c7" stroke="#92400e" />
<text x="435" y="80">Cross-Functional<tspan x="435" dy="14">Workshops</tspan></text>

<rect x="530" y="50" width="150" height="55" fill="#ede9fe" stroke="#5b21b6" />
<text x="605" y="80">Survey<tspan x="605" dy="14">Instruments</tspan></text>

<rect x="700" y="50" width="150" height="55" fill="#fee2e2" stroke="#991b1b" />
<text x="775" y="80">Current System<tspan x="775" dy="14">Data/Reports Review</tspan></text>

<rect x="250" y="150" width="400" height="60" fill="#e5e7eb" stroke="#374151" />
<text x="450" y="180">Consolidated, Categorized, Prioritized Requirements Document</text>

<line x1="95" y1="105" x2="350" y2="150" stroke="black" />
<line x1="265" y1="105" x2="400" y2="150" stroke="black" />
<line x1="435" y1="105" x2="450" y2="150" stroke="black" />
<line x1="605" y1="105" x2="500" y2="150" stroke="black" />
<line x1="775" y1="105" x2="550" y2="150" stroke="black" />
```

</g>
</svg>

### Example: Requirements Document Excerpt (MoSCoW Prioritization)

**Manufacturing Planning Requirements — Sample**

| Requirement | Priority |
| --- | --- |
| System must support multi-level BOM explosion with at least 5 levels | Must have |
| System must support both make-to-stock and make-to-order production | Must have |
| System should support lot/serial genealogy tracking for regulatory traceability | Should have |
| System should provide native EDI integration with top 3 customer trading partners | Should have |
| System could support IoT-based real-time shop floor data capture | Could have |
| System will not need multi-plant constraint-based optimization at current scale | Won't have (this phase) |

### Common Pitfalls

- **Vendor-driven requirements gathering**: Allowing a vendor's sales team to help "define requirements" during the evaluation process biases the requirements toward that vendor's existing feature set rather than the organization's genuine needs — requirements should be finalized before any vendor engagement begins.
- **IT-only or finance-only requirements gathering**: A requirements set gathered from a narrow stakeholder base systematically misses operational realities in manufacturing, warehouse, or field operations — as this product study's manufacturing-vs-distribution ERP comparisons illustrate, functional depth needs vary enormously by department.
- **Documenting current-state process as-designed rather than as-performed**: Relying only on documented SOPs rather than observing actual work often misses the informal workarounds and shadow systems that reveal the most valuable improvement opportunities.
- **Requirements creep without prioritization discipline**: Without a structured prioritization method like MoSCoW, stakeholder wish-list items accumulate into an unrealistic "must have everything" requirements set that no platform can satisfy within budget and timeline constraints.
- **Treating requirements gathering as a one-time event**: Requirements should be validated and refined iteratively as the selection process proceeds and stakeholders see concrete vendor capabilities, rather than frozen permanently after the initial gathering phase — though core priorities should remain stable to avoid scope drift.

### Related Topics

- MoSCoW prioritization method and weighted scoring models for requirements ranking
- RFP (Request for Proposal) development as the direct downstream output of requirements gathering
- Vendor evaluation and scoring methodology against documented requirements
- Change management and organizational readiness assessment as a parallel workstream
- Current-state process mapping techniques (as-is vs. to-be process documentation)
- ERP total cost of ownership modeling informed by requirements-driven scope definition