## Vendor Long List and Short List Criteria

### Overview

Vendor long-listing and short-listing is the structured narrowing process that sits between initial market scanning (informed by the RFI process) and detailed RFP evaluation. It applies objective, weighted screening criteria to reduce an initially broad universe of potential ERP vendors — often dozens, drawing on the full landscape of platforms surveyed in this chapter (SAP, Oracle, Microsoft, Infor, Epicor, IFS, Sage, Acumatica, Odoo/ERPNext, and vertical specialists like QAD, Plex, DELMIAworks, and SYSPRO) — down to a long list of viable candidates, and then further down to a short list suitable for the resource-intensive RFP and demo stages.

### Purpose of the Two-Stage Narrowing

- **Long list**: Establishes the full set of vendors that plausibly meet the organization's basic size, industry, and deployment criteria — typically 10–20 vendors drawn from market research, analyst reports (e.g., Gartner Magic Quadrant), peer recommendations, and RFI responses.
- **Short list**: Applies deeper, weighted criteria to the long list to identify the 3–6 vendors that merit the significant time and resource investment of a full RFP process, detailed demos, and reference checks.

### Long List Development Criteria

The long list is built from broad screening criteria intended to be inclusive rather than restrictive at this stage:

- **Organizational size fit**: Does the vendor's typical customer profile (employee count, revenue range) match the requesting organization, as documented across this chapter's product profiles (e.g., SAP Business One's 10–250 users vs. Infor LN's 500–50,000+ employees)?
- **Industry/vertical alignment**: Does the vendor serve the organization's industry natively, or would achieving fit require heavy customization (as discussed in the Industry-Specific Vertical ERP Solutions topic)?
- **Deployment model compatibility**: Does the vendor offer the required deployment model (cloud, on-premise, hybrid) — noting, as covered elsewhere in this chapter, that some platforms (e.g., Epicor Prophet 21) are moving toward cloud-only roadmaps with dated on-premises sunset schedules?
- **Basic budget alignment**: Does the vendor's general pricing tier fall within an order-of-magnitude match to the organization's budget expectations?
- **Market presence and stability**: Does the vendor have sufficient market presence, financial stability, and analyst recognition (e.g., Gartner Magic Quadrant Leader/Challenger positioning) to represent a reasonably low platform continuity risk?

### Long List to Short List Narrowing Process

```mermaid
flowchart TD
    A[Market Scan: Analyst Reports, Peer Recommendations, RFI Responses] --> B[Apply Broad Screening Criteria]
    B --> C{Size fit? Industry fit? Deployment fit? Budget order-of-magnitude?}
    C -- Pass --> D[Long List: 10-20 vendors]
    C -- Fail --> E[Excluded from further consideration]
    D --> F[Apply Weighted Short-List Scoring Criteria]
    F --> G{Score above threshold?}
    G -- Yes --> H[Short List: 3-6 vendors]
    G -- No --> I[Excluded - documented rationale retained]
    H --> J[Proceed to Detailed RFP Process]
```

### Short List Weighted Scoring Criteria

Short-listing applies a more rigorous, weighted evaluation than the long list's binary pass/fail screening. Typical weighted criteria categories:

| Criteria Category | Example Sub-Criteria | Typical Relative Weight |
| --- | --- | --- |
| Functional fit | Coverage of Must-have requirements from FRS; MRP/manufacturing depth appropriate to production type | High |
| Technical fit | Integration capability, architecture alignment, scalability headroom | Medium-High |
| Vendor viability | Financial stability, market tenure, analyst positioning, vendor lifecycle/roadmap risk | Medium |
| Implementation risk | Partner ecosystem depth in the organization's region/industry, typical implementation timeline and success rate | Medium |
| Total cost of ownership | License/subscription cost, implementation cost, ongoing support cost, relative to budget | High |
| Reference quality | Availability and quality of comparable reference customers | Medium |

### Diagram: Long List / Short List Funnel with Criteria Weighting (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260">
<text x="450" y="20" text-anchor="middle" font-size="14" font-weight="bold">Vendor Narrowing Funnel — Long List to Short List (svg_diagram)</text>
<g font-size="11" text-anchor="middle">
<rect x="30" y="50" width="380" height="80" fill="#dbeafe" stroke="#1e3a8a" />
<text x="220" y="75" font-weight="bold">Long List Criteria (Binary Pass/Fail)</text>
<text x="220" y="95">Size fit, Industry fit, Deployment fit,</text>
<text x="220" y="115">Budget order-of-magnitude, Market presence</text>



```
<rect x="470" y="50" width="400" height="80" fill="#dcfce7" stroke="#166534" />
<text x="670" y="75" font-weight="bold">Short List Criteria (Weighted Scoring)</text>
<text x="670" y="95">Functional fit, Technical fit, Vendor viability,</text>
<text x="670" y="115">Implementation risk, TCO, Reference quality</text>

<rect x="250" y="170" width="400" height="60" fill="#fef3c7" stroke="#92400e" />
<text x="450" y="200">3-6 Vendors Advance to Detailed RFP Process</text>

<line x1="220" y1="130" x2="400" y2="170" stroke="black" />
<line x1="670" y1="130" x2="500" y2="170" stroke="black" />
```

</g>
</svg>

### Applying This Chapter's Product Landscape as an Example

Using the product profiles already developed in this chapter, a mid-market discrete manufacturer with 300 employees, $60M revenue, and moderate mixed-mode manufacturing needs might build a long list including SAP Business One, NetSuite, Epicor Kinetic, SYSPRO, CloudSuite Industrial, Dynamics 365 Business Central, and Acumatica — while immediately excluding platforms clearly mismatched on size (Infor LN, Oracle Fusion Cloud ERP, SAP S/4HANA) or industry (Epicor Prophet 21, if the organization is not primarily a distributor). Applying weighted short-list criteria — particularly manufacturing/MRP depth and total cost of ownership — might then narrow this to a short list of three: Epicor Kinetic (strong manufacturing depth), SYSPRO (strong MRP/BOM/lot traceability), and Acumatica (flexible consumption-based pricing with strong make-to-order manufacturing).

### Documentation and Audit Trail

A disciplined long-list and short-list process should document the rationale for both inclusion and exclusion decisions at each stage — not only which vendors advanced, but why others were excluded. This documentation serves several purposes:

- Provides an audit trail for procurement governance and stakeholder accountability, particularly important in public-sector or heavily regulated procurement contexts
- Protects against later second-guessing or vendor challenges regarding the fairness of the selection process
- Creates institutional memory that can inform future ERP re-evaluation cycles

### Common Pitfalls

- **Building the long list from vendor familiarity rather than objective market scanning**: Defaulting to only the vendors a selection committee happens to already know, rather than conducting genuine market research (analyst reports, peer benchmarking, RFI responses), risks missing a genuinely better-fit platform.
- **Applying short-list-level scrutiny at the long-list stage**: Long-listing should remain a relatively fast, inclusive screening pass; applying detailed weighted scoring too early wastes effort on vendors likely to be excluded anyway on basic fit grounds.
- **Insufficient weighting of vendor lifecycle/roadmap risk**: As this chapter's Vendor Roadmaps and Product Lifecycle Policies topic establishes, a vendor's product lifecycle trajectory (active investment vs. sunsetting) is a material short-list criterion that is easy to underweight relative to more visible functional feature comparisons.
- **Failing to document exclusion rationale**: Without documented reasoning for why a vendor was excluded at either stage, the organization loses the ability to defend its process later or to revisit that exclusion rationale in a future re-evaluation cycle.
- **Short-listing too many or too few vendors**: A short list larger than roughly 6 vendors dilutes the organization's evaluation bandwidth across too many detailed RFP responses and demos; a short list smaller than 3 vendors risks insufficient competitive tension and reduces negotiating leverage.

### Related Topics

- Business Needs Assessment and Requirements Gathering as the source of long-list/short-list screening criteria
- Request for Information and Request for Proposal Processes as the vendor-facing mechanisms following short-listing
- Vendor Roadmaps and Product Lifecycle Policies as a critical short-list weighting criterion
- Industry Specific Vertical ERP Solutions for assessing industry/vertical alignment during long-listing
- Total cost of ownership modeling for short-list-stage budget fit evaluation
- Reference checking methodology for validating short-listed vendors before final selection