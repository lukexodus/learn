## Training and Learning Services Sourcing


### Overview

Training and Learning Services Sourcing addresses the make-or-buy decision applied to employee learning and development functions — onboarding programs, skills training, compliance training, leadership development, and learning management infrastructure. Organizations evaluate whether these functions are designed and delivered by an internal learning and development (L&D) team, purchased as off-the-shelf content and platforms from external providers, or delivered through a hybrid model combining internally curated strategy with externally sourced content and delivery capability.

### The Sourcing Spectrum for Training and Learning Functions

| Model | Description | Typical Fit |
| --- | --- | --- |
| Fully in-house L&D team | Internal instructional designers and trainers create and deliver all training content | Organizations with highly specialized, proprietary, or continuously evolving training needs (e.g., product-specific technical training) |
| Off-the-shelf content licensing | Licensing pre-built course libraries and content from commercial learning content providers | Organizations needing broad, standardized skills training (compliance, general professional development) not requiring customization |
| Custom content development outsourcing | External instructional design firms build custom training content or programs tailored to the organization's specific needs | Organizations needing specialized or proprietary content but lacking internal instructional design capability |
| Managed Learning Services (outsourced L&D administration) | A third-party manages the full training function including content curation, platform administration, and program logistics | Organizations seeking to fully delegate L&D operational management while retaining strategic input on training priorities |
| Hybrid in-house strategy + outsourced content/delivery | An internal L&D team sets strategy and curates a mix of custom and licensed content, delivered through internal and external channels | Common model balancing strategic control, cost efficiency, and access to specialized external content |

```mermaid
flowchart TD
    A["Training/Learning
Function Sourcing Decision"] --> B{"Is the content highly
specialized/proprietary to
the organization?"}
    B -- Yes --> C{"Internal instructional
design capability available?"}
    C -- Yes --> D["In-House Content
Development"]
    C -- No --> E["Custom Content
Development Outsourcing"]
    B -- No, standardized --> F{"Broad, widely available
training topic
(compliance, soft skills)?"}
    F -- Yes --> G["Off-the-Shelf Content
Licensing"]
    F -- No --> H["Hybrid In-House Strategy +
Outsourced Content Mix"]
```

### Comparative Analysis

| Dimension | In-House L&D | Off-the-Shelf Content | Custom Outsourced Development | Managed Learning Services |
| --- | --- | --- | --- | --- |
| Content specificity to organization | Highest — fully tailored | Lowest — generic, broadly applicable | High — tailored but built externally | Variable, depends on provider scope |
| Time to deploy new training | Slower — requires internal design capacity | Fastest — pre-built and ready to license | Moderate — requires development cycle with external partner | Depends on provider's existing infrastructure and content library |
| Cost structure | Salaries, instructional design tools | Per-seat or subscription licensing fees | Project-based development fees | Comprehensive service fees, often bundled |
| Scalability across large, dispersed workforces | Requires internal platform and delivery infrastructure investment | Generally highly scalable via licensed platforms | Scalability depends on delivery format designed by the external partner | Typically designed for scale as part of the provider's core offering |
| Currency/freshness of content | Requires ongoing internal maintenance effort | Vendor-maintained and updated as part of licensing relationship | Requires separate maintenance arrangement or ongoing engagement | Vendor-managed as part of service scope |

### TCO Modeling: In-House vs Outsourced Training and Learning

$$TCO_{in-house} = \sum_{t=1}^{n}\left(C_{LD\_staff,t} + C_{content\_development\_tools,t} + C_{platform\_licensing,t} + C_{content\_maintenance,t}\right)$$



$$TCO_{outsourced} = \sum_{t=1}^{n}\left(C_{content\_licensing\_fees,t} + C_{custom\_development\_project\_fees,t} + C_{internal\_LD\_oversight,t}\right) + C_{integration\_platform}$$

- $C_{content\_maintenance,t}$ in the in-house model reflects the recurring cost of keeping internally developed content current as processes, products, or regulations change — a cost that off-the-shelf licensed content shifts to the vendor as part of the subscription relationship.
- $C_{content\_licensing\_fees,t}$ in off-the-shelf models typically scale with the number of licensed seats or users, requiring cost projection against workforce size and growth trajectory.
- $C_{internal\_LD\_oversight,t}$ represents the retained internal capacity needed to curate content selection, manage vendor relationships, and ensure training programs align with organizational strategy, which remains necessary even under substantially outsourced delivery models.
- [Inference] Off-the-shelf content licensing tends to show favorable TCO for broadly standardized training needs (compliance, general professional skills) where the content does not require organization-specific customization, while custom development or in-house creation tends to be favored for highly specialized or proprietary training needs (product-specific technical training, organization-specific processes) where standardized content would not adequately address the requirement, though the appropriate mix depends on the specific training portfolio composition.

### Worked Example: Compliance and Product Training Portfolio

An organization needs both broad compliance training (workplace safety, harassment prevention) and specialized product training for its sales team on proprietary product features.

1. **Compliance training component**: Licensed from an off-the-shelf compliance training content provider at a per-seat annual cost, providing broadly applicable, regularly updated content covering regulatory requirements across multiple jurisdictions without requiring internal content development effort.
2. **Product training component**: Developed internally by a dedicated instructional designer familiar with the organization's proprietary product roadmap and sales process, since no external content provider could adequately address this highly specific, frequently evolving content need.

**Key Points**

- Broad, standardized training topics with well-established external content markets (compliance, general professional development) are generally well-suited to off-the-shelf licensing, avoiding the cost and effort of internally developing content that adds limited differentiation value over existing quality external options.
- Highly specialized, proprietary, or frequently evolving training content is generally better developed internally or through custom-development partnerships, since off-the-shelf content cannot adequately address organization-specific needs.
- A blended portfolio approach — applying different sourcing models to different training categories based on their specificity — is a common and often cost-efficient pattern rather than choosing a single sourcing model for the entire training function.

### Learning Management System (LMS) Considerations

- **Platform sourcing as a distinct decision**: The technology platform used to deliver and track training (an LMS) represents its own build-vs-buy decision, generally following the same Commercial Off-the-Shelf vs Custom Development considerations applicable to other software acquisitions
- **Content portability across platforms**: When licensing off-the-shelf content, verifying compatibility with the organization's LMS (commonly through standards such as SCORM or xAPI) helps avoid vendor lock-in to a specific content provider's proprietary delivery format
- **Reporting and compliance tracking requirements**: Especially for compliance training, the platform must support auditable completion tracking and reporting to satisfy regulatory or internal audit requirements

### Risk Considerations

- **Content relevance and quality variability**: Off-the-shelf content may not perfectly align with organization-specific terminology, processes, or culture, requiring evaluation of content quality and applicability before broad licensing commitment
- **Vendor content library discontinuation risk**: Reliance on a single content provider's library creates exposure if the provider discontinues specific courses, changes licensing terms, or experiences business disruption
- **Compliance accuracy accountability**: For regulatory compliance training, the organization typically retains accountability for ensuring training content accurately reflects applicable legal requirements, even when content is licensed from an external provider, warranting periodic content accuracy review
- **Engagement and completion tracking gaps**: Externally sourced content not well-integrated with internal performance management or engagement strategies may result in lower completion rates or reduced training effectiveness compared to internally championed programs
- **Customization limitations**: Off-the-shelf content's standardized nature inherently limits the ability to address highly specific organizational context, which should be weighed against its cost and speed advantages for appropriate use cases

**Next Steps**

- Total Cost of Ownership (TCO) Modeling for Business Support Functions
- Commercial Off-the-Shelf vs Custom Development
- Learning Management System (LMS) Selection and Content Portability Standards
- Vendor Management and Governance Frameworks for Outsourced Services
- Compliance Training Program Design and Audit Readiness