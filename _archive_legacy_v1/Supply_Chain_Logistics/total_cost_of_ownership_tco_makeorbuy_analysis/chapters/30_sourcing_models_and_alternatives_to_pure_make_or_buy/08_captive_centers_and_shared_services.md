## Captive Centers and Shared Services


### Overview

Captive centers and shared services are internal organizational structures that consolidate a function's execution, but they represent distinct architectural approaches to organizing the "make" side of the make-or-buy spectrum. Both are frequently discussed alongside outsourcing alternatives because they are the internal-consolidation options an organization compares against external outsourcing when scale, cost, and control considerations are evaluated together.

### Definitions

**Key Points**

- **Captive center**: a wholly owned subsidiary or dedicated facility established by an organization in a specific location (often offshore or nearshore) to perform a function exclusively for that organization, using its own employees under its own management, rather than a third-party provider's staff.
- **Shared services**: a centralized internal unit that consolidates a common function (finance operations, HR administration, IT support, procurement) previously duplicated across multiple business units or divisions, serving all internal "customers" from a single internal organization rather than each unit performing the function independently.
- The two concepts address different axes: captive centers are primarily a **geographic/ownership** structure (an internal alternative to offshoring via a third party), while shared services are primarily an **organizational consolidation** structure (an internal alternative to functional duplication across business units). The two are frequently combined — a shared services organization is commonly located within a captive center.

### Comparative Framework

| Dimension | Captive Center | Shared Services | Third-Party Outsourcing (for contrast) |
| --- | --- | --- | --- |
| Ownership | Wholly owned by parent organization | Wholly owned by parent organization | External provider |
| Primary objective | Access labor cost/talent advantages while retaining ownership control | Eliminate functional duplication, standardize processes | Transfer execution and often risk to external specialist |
| Typical location driver | Offshore/nearshore labor cost or talent pool access | Often centralized regardless of location; may or may not be offshore | Wherever the vendor operates |
| IP and data control | Full internal control retained | Full internal control retained | Governed by contract; inherently less direct control |
| Cost structure | Fixed cost (own facility, own payroll) with offshore labor advantage | Fixed cost, but reduced via elimination of redundant units | Variable, contract-priced |
| Talent management | Full internal responsibility for recruiting/retention | Full internal responsibility | Vendor's responsibility |
| Typical rationale for adoption | Preserve control/IP while capturing offshore labor economics | Standardize and reduce cost of duplicated internal functions | Access specialized capability or lowest-cost provider |

### Captive Centers in Detail

#### Rationale

- Organizations seeking offshore labor cost or specialized talent-pool access (e.g., technical talent concentrations in specific regions) sometimes prefer captive centers over full third-party offshoring specifically to retain direct control over IP, data security, quality standards, and employee culture — addressing the control and IP-leakage risks discussed under offshoring in **Onshoring, Nearshoring, Offshoring, and Friendshoring**.
- A captive center is functionally a **make** decision executed at an offshore/nearshore location, distinct from **offshoring as typically understood**, which usually implies outsourcing execution to a third-party provider located offshore rather than owning the facility directly.

#### Captive Center Lifecycle Models

| Model | Description |
| --- | --- |
| Pure captive (build from scratch) | Organization establishes and staffs the facility entirely independently |
| Build-Operate-Transfer captive | A third-party specialist establishes and initially operates the facility, then transfers full ownership/operation to the parent organization — directly analogous to the **Build Operate Transfer Models** structure applied specifically to captive-center establishment |
| Hybrid/managed captive | Facility is wholly owned by the parent but day-to-day management is contracted to a specialized third-party operator under a management services agreement, without transferring ownership |
| Captive-to-divest conversion | An existing captive center is later sold to a third-party provider, which then services the original organization under an outsourcing contract — effectively reversing the captive structure into an outsourcing relationship |

**[Inference]** The BOT-captive model has become more common as a risk-mitigation approach for organizations uncertain whether they possess the specialized site-selection, facility-setup, and local-market expertise to establish a captive center independently, allowing them to defer full internal accountability until the facility has proven viable.

#### Captive Center TCO Considerations

- **Facility and infrastructure investment**: unlike outsourcing, the organization bears full capital responsibility for real estate, IT infrastructure, and facility setup, which must be modeled as upfront capital expenditure rather than variable operating cost.
- **Local regulatory and employment law compliance**: operating a wholly owned entity in a foreign jurisdiction requires direct compliance responsibility (versus a third-party vendor absorbing this burden), including entity registration, local tax compliance, and employment law adherence.
- **Talent acquisition and retention cost**: the organization directly bears recruiting, training, and retention cost/risk rather than transferring workforce management to a vendor — attrition risk in competitive offshore labor markets is a frequently cited captive-center challenge.
- **Reduced markup versus outsourcing**: because there is no third-party margin embedded in the cost structure, captive centers can achieve lower steady-state unit cost than equivalent outsourced arrangements at sufficient scale, though this advantage must be weighed against the higher fixed-cost/capital commitment and reduced flexibility to scale down quickly if demand contracts.

### Shared Services in Detail

#### Rationale

- Large organizations with multiple business units, divisions, or geographic entities often find the same support function (accounts payable, payroll, IT helpdesk, procurement operations) independently replicated in each unit, leading to duplicated headcount, inconsistent processes, and lost economies of scale.
- Consolidating these functions into a single shared services organization standardizes process design, enables investment in shared technology/automation that would not be individually justifiable per business unit, and typically reduces aggregate headcount through elimination of redundancy.

#### Shared Services Governance Models

| Model | Description |
| --- | --- |
| Cost center model | Shared services unit's cost is allocated to business units via a defined allocation methodology (headcount, revenue, transaction volume) without a formal internal pricing mechanism |
| Internal service provider model | Shared services unit charges business units via internal transfer pricing or service-level agreements, functioning similarly to an external vendor relationship but remaining internal |
| Center of excellence (CoE) hybrid | Shared services unit combines transactional service delivery with a specialized advisory/expertise function for more complex, judgment-intensive work |

**Key Points**

- The **internal service provider model** is structurally significant for make-or-buy analysis because it creates an internal "market price" against which the organization can directly benchmark external outsourcing bids — a mature shared services organization operating under this model essentially runs its own internal TCO comparison against the external market on an ongoing basis.
- Shared services centralization is frequently a **precursor decision** to a subsequent full outsourcing evaluation: organizations often first consolidate a duplicated function into shared services to standardize and gain cost/process visibility, then use that visibility to make a more informed subsequent make-or-buy decision about whether to outsource the now-consolidated function.

#### Shared Services TCO Considerations

- **Migration/consolidation cost**: transitioning business units onto a shared services model incurs one-time process standardization, systems integration, and change-management cost that must be amortized against the ongoing efficiency gains.
- **Governance and SLA management overhead**: internal service provider models require internal SLA definition, performance measurement, and dispute resolution mechanisms — a lighter-weight but structurally similar governance overhead to the vendor management required in outsourcing (see **Sourcing Committees and Decision Rights**).
- **Loss of business-unit-specific customization**: standardization inherent to shared services can reduce responsiveness to individual business unit needs, a qualitative cost that should be weighed against quantified savings, particularly for business units with genuinely differentiated requirements.

### Illustrative Decision Structure

```mermaid
flowchart TD
    A[Function currently duplicated across business units or performed at high cost] --> B{Primary objective?}
    B -->|Eliminate internal duplication, standardize process| C[Consolidate into Shared Services]
    B -->|Access offshore/nearshore labor economics while retaining ownership| D[Establish Captive Center]
    C --> E{Post-consolidation: is external outsourcing now more attractive given standardized process visibility?}
    D --> F{Is offshore ownership complexity justified vs third-party offshore outsourcing?}
    E -->|Yes| G[Evaluate outsourcing under full Make-or-Buy Analysis]
    E -->|No| H[Retain and optimize Shared Services model]
    F -->|Yes| I[Proceed with Captive Center, consider BOT establishment model]
    F -->|No| J[Third-party offshore outsourcing preferred]
```

### Example

**Example**

A multinational company initially operates finance and accounting functions independently within each of its six regional business units, resulting in duplicated headcount and inconsistent close-cycle timing. It first consolidates these functions into a shared services organization operating under an internal service provider model, standardizing processes and establishing internal SLAs. After two years of operation, the shared services unit's internal transfer-pricing data reveals its cost per transaction is meaningfully above external BPO benchmarks for comparable standardized transactional work, prompting a formal make-or-buy re-evaluation. Rather than fully outsourcing, the organization decides to establish an offshore captive center for the shared services function to capture labor cost advantages while retaining direct control over financial data and process IP — using a Build-Operate-Transfer arrangement with a specialized facility operator to reduce initial setup risk, consistent with the captive-center BOT variant described above.

### Related Topics

- Internal transfer pricing and SLA design for shared services organizations
- Build-Operate-Transfer models applied to captive center establishment
- Talent retention strategies in offshore captive center operations
- Center of excellence hybrid governance structures
- Post-consolidation make-or-buy re-evaluation triggers