## Manual Mapping Methods and Workshop Approaches

### Definition and Scope

Manual mapping methods and workshop approaches encompass the human-driven, low-to-moderate technology techniques for constructing supply chain maps — relying on structured interviews, collaborative workshops, direct supplier engagement, and analyst-driven research rather than automated data aggregation or algorithmic inference. These methods represent the traditional starting point for most mapping initiatives and remain relevant even in organizations that later adopt more automated approaches, particularly for validating, interpreting, and contextualizing data that automated methods surface.

**Key Points**

- Manual methods generally provide higher contextual accuracy and relationship nuance per node mapped, but scale poorly across large or deep supply bases
- Workshop and interview-based approaches are particularly valuable for capturing tacit knowledge that does not exist in any structured supplier database or disclosure record
- Manual mapping is frequently the appropriate method for the highest-priority, most critical nodes identified through prioritization frameworks, even in programs that use more automated approaches for broader, lower-priority scope

### Core Manual Mapping Techniques

#### 1. Structured Supplier Interviews

Direct, guided conversations with supplier personnel (procurement, engineering, or quality contacts) to elicit information about their own upstream sourcing relationships.

**Typical interview content areas:**

- Identification of key material/component inputs and their sources
- Facility locations and production processes involved
- Known sub-tier relationships and, where the supplier is willing to share, the identity of their own key suppliers
- Awareness of any known risk factors (single-source dependencies, geographic concentration, past disruptions)

[Inference] Interview effectiveness likely depends significantly on the interviewer's ability to build trust and ask targeted follow-up questions rather than relying solely on a fixed script, since suppliers may be more forthcoming with information in a conversational format than in a purely written questionnaire — though this is a reasonable inference about interview methodology rather than a documented comparative finding.

#### 2. Facilitated Mapping Workshops

Structured, in-person or virtual sessions bringing together internal stakeholders (procurement, engineering, quality, sustainability) and sometimes key supplier representatives to collaboratively construct or validate supply chain maps for a specific product, material, or category.

**Typical workshop structure:**

1. **Scoping session** — defining the specific product/material/category boundary for the mapping exercise
2. **Known-relationship documentation** — capturing existing knowledge from participants about direct and known sub-tier relationships
3. **Gap identification** — identifying where knowledge gaps exist requiring further investigation
4. **Assignment of follow-up research** — allocating specific gap-filling tasks (supplier outreach, documentation review) to participants
5. **Iterative refinement** — reconvening to incorporate follow-up findings into a progressively more complete map

```mermaid
flowchart TD
    A[Scoping Session] --> B[Known-Relationship Documentation]
    B --> C[Gap Identification]
    C --> D[Follow-up Research Assignment]
    D --> E[Supplier Outreach / Document Review]
    E --> F[Iterative Refinement Session]
    F --> C
    F --> G[Validated Map for Priority Segment]
```

#### 3. Document and Contract Review

Manual analysis of existing procurement records, purchase orders, bills of materials, quality certifications, and prior audit reports to extract supply chain relationship information already present in existing organizational documentation but not previously aggregated into a mapping view.

**Example**

A sourcing analyst reviews bills of materials (BOMs) alongside procurement records for a specific product line to identify which Tier 1 suppliers provide which components, then cross-references existing supplier-submitted certifications (e.g., material certifications) to identify named sub-tier material sources already disclosed in prior compliance submissions but not previously compiled into a coherent map.

#### 4. On-Site Facility Visits and Physical Tracing

Direct observation at a supplier's facility, sometimes extending to physical tracing of material flow, to verify claimed sourcing relationships and identify sub-tier connections not otherwise disclosed.

[Unverified] The relative frequency with which on-site visits reveal previously undisclosed sub-tier relationships, versus confirming already-known relationships, is not something that can be stated as a general figure without organization-specific data; this varies considerably based on the maturity of prior disclosure relationships with the facility being visited.

#### 5. Industry and Trade Association Engagement

Leveraging relationships with industry bodies, trade associations, and sector-specific working groups to access aggregated or anonymized mapping insight developed through collective member engagement — connecting manual mapping effort to the collective-action mechanisms discussed elsewhere in this curriculum.

### Advantages of Manual Methods

**Key Points**

- **Contextual richness** — human-conducted interviews and workshops can capture nuance, uncertainty, and qualitative risk signals (e.g., a supplier's tone of hesitation about a particular sub-tier relationship) that structured data collection alone would miss
- **Relationship-building value** — the mapping engagement itself can strengthen the buyer-supplier relationship and open channels for future cooperation on disclosure and governance matters
- **Flexibility for ambiguous or evolving scope** — well-suited to situations where the mapping boundary or specific questions are still being refined, since human facilitators can adapt in real time
- **Effective for tacit knowledge capture** — particularly valuable where key supply chain knowledge resides in individual expertise (e.g., a long-tenured procurement manager's institutional knowledge) rather than structured records

### Limitations of Manual Methods

- **Scalability constraints** — interview and workshop-based approaches require substantial dedicated staff time per node mapped, making them impractical for mapping large numbers of suppliers or extending mapping depth broadly across an entire supply base
- **Currency/maintenance burden** — manually constructed maps require repeated manual effort to keep current as the underlying supply network evolves, without the automatic refresh capability that some automated/digital approaches can offer
- **Consistency and standardization challenges** — different interviewers or workshop facilitators may elicit and document information with varying depth, format, or terminology, complicating aggregation and comparison across mapped segments
- **Dependency on participant willingness and availability** — manual methods are inherently reliant on supplier personnel's time availability and willingness to engage candidly, intersecting with the cooperation challenges discussed in the non-cooperative sub-tier topic
- **Documentation and knowledge-transfer risk** — insights captured informally in interviews or workshops can be lost if not rigorously documented and transferred into a persistent, accessible record

### Appropriate Application Contexts

Given these trade-offs, manual mapping methods are generally best suited to specific contexts rather than as a comprehensive mapping strategy across an entire supply base:

| Context | Rationale for Manual Approach |
| --- | --- |
| Highest-priority/critical nodes | Contextual depth and relationship value justify the resource investment |
| Ambiguous or newly emerging risk areas | Flexibility to adapt inquiry as understanding develops |
| Validation of automated/digital mapping outputs | Human judgment to confirm accuracy of algorithmically inferred relationships |
| Early-stage mapping program design | Building initial organizational understanding before investing in automated infrastructure |
| Relationship-sensitive strategic suppliers | Workshop engagement doubles as relationship management, not just data collection |

### Combining Manual Methods with Broader Mapping Strategy

Manual mapping is rarely deployed as an organization's sole mapping methodology at scale; it typically functions within a broader strategy alongside automated and data-aggregation approaches (covered in subsequent topics), applied according to the prioritization logic established in the prior topic.

**Key Points**

- Manual workshop-based mapping is commonly reserved for the highest-priority tier of products/materials identified through prioritization frameworks, where depth and accuracy justify the resource cost
- Manual methods can serve a validation function for automated mapping outputs — confirming algorithmically inferred relationships through direct supplier conversation before relying on them for compliance or risk-critical decisions
- Insights and relationships documented through manual methods should be captured in structured, persistent systems (rather than remaining in workshop notes or interview transcripts alone) to preserve value and support future automated integration

### Common Pitfalls

- **Attempting comprehensive manual mapping at scale** — applying resource-intensive interview and workshop methods uniformly across an entire supply base rather than reserving them for prioritized, high-value segments
- **Inconsistent documentation practices** — allowing workshop and interview findings to remain in informal notes rather than systematically capturing them in a structured, persistent, and searchable format
- **One-time engagement without refresh** — treating a manual mapping workshop as a single completed exercise rather than establishing periodic re-engagement to maintain currency
- **Facilitator/interviewer skill variance** — underinvesting in interview and facilitation skill development, leading to inconsistent quality and depth of information capture across different mapped segments
- **Failure to integrate with digital systems** — capturing valuable manual mapping insight without feeding it into the broader mapping and disclosure data infrastructure (e.g., onboarding portals, MDM systems) discussed elsewhere in this curriculum, limiting its downstream utility

### Related Topics

- Mapping Scope, Depth, and Product Prioritization
- Sub Tier Onboarding Portals and Data Collection
- Managing Non Cooperative or Opaque Sub Tiers
- Purposes and Use Cases of Supply Chain Mapping
- Sub Tier Disclosure Obligations
- Collective Action and Industry Utilities for Shared Tiers
- Sub Tier Audit and Assessment Programs