## Vendor Roadmaps and Product Lifecycle Policies


### Overview

Vendor roadmaps and product lifecycle policies govern how long an ERP platform receives active development, when it transitions to maintenance-only status, and under what terms a vendor eventually sunsets or redirects a product line. Understanding these policies is a critical, often underweighted, dimension of ERP platform selection — an organization can select a functionally excellent platform today only to face a forced migration years later driven entirely by vendor strategic decisions rather than the software's fitness for purpose. This topic synthesizes concrete lifecycle events already surfaced across this product study into a general framework for evaluating vendor roadmap risk.

### Standard ERP Lifecycle Phases

Most enterprise software vendors define phased support tiers, though terminology varies by vendor:

| Phase | Typical Characteristics |
| --- | --- |
| **Active Development / Mainstream** | New features, active roadmap investment, marketed as the vendor's primary recommendation for new customers |
| **Premier / Extended Support** | Security patches, legal/compliance updates, and critical bug fixes continue; new feature development slows or stops |
| **Sustaining / Legacy Support** | Minimal support, often requiring additional fees; no new features; customers strongly encouraged to migrate |
| **End of Life / Delisting** | No new sales (in some cases); existing customers may retain support per contract terms, but no long-term roadmap commitment |

### Case Studies from This Product Study

This chapter has already documented several concrete vendor lifecycle events that illustrate these phases in practice:

- **SAP Business ByDesign**: SAP announced in September 2025 that ByDesign would be removed from the price list for new customers effective April 20, 2026. This is explicitly a **net-new sales delisting**, not a shutdown — existing customers continue receiving full support, security, and compliance updates with no announced end date for maintenance, but Oracle's — rather, SAP's — product strategy has shifted new-customer direction toward S/4HANA Cloud and SAP Business One.
- **Oracle E-Business Suite (EBS)**: Oracle has committed to extended support timelines for EBS but has directed all new development investment toward Fusion Cloud ERP, making EBS customers a primary migration target for Oracle's cloud initiatives — a "sustaining support" pattern distinct from ByDesign's more abrupt new-sales cutoff.
- **Epicor (Kinetic, Prophet 21, BisTrack)**: In January 2026, Epicor published a schedule of final on-premises feature releases across its platforms, with Prophet 21's final on-premises release tentatively scheduled for 2028 — a clear, dated cloud-only roadmap commitment communicated well in advance.
- **JD Edwards EnterpriseOne**: By contrast, JDE has historically received more sustained feature investment from Oracle relative to EBS, given its distinct and loyal manufacturing/distribution customer base, illustrating that a single vendor can run different lifecycle strategies for different product lines simultaneously.

### Lifecycle Event Timeline Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260">
<text x="450" y="20" text-anchor="middle" font-size="14" font-weight="bold">Vendor Lifecycle Event Patterns — Case Studies (svg_diagram)</text>
<g font-size="10" text-anchor="middle">
<rect x="20" y="50" width="260" height="70" fill="#fee2e2" stroke="#991b1b" />
<text x="150" y="75">SAP Business ByDesign<tspan x="150" dy="14">New-sales delisting Apr 2026</tspan><tspan x="150" dy="14">Existing customers: full support, no end date</tspan></text>



```
<rect x="320" y="50" width="260" height="70" fill="#fef3c7" stroke="#92400e" />
<text x="450" y="75">Oracle EBS<tspan x="450" dy="14">Sustaining/Extended Support</tspan><tspan x="450" dy="14">Dev investment shifted to Fusion Cloud</tspan></text>

<rect x="620" y="50" width="260" height="70" fill="#dbeafe" stroke="#1e3a8a" />
<text x="750" y="75">Epicor P21/Kinetic<tspan x="750" dy="14">Dated cloud-only roadmap</tspan><tspan x="750" dy="14">Final on-prem release: 2028.1</tspan></text>

<rect x="320" y="150" width="260" height="70" fill="#dcfce7" stroke="#166534" />
<text x="450" y="175">JD Edwards EnterpriseOne<tspan x="450" dy="14">Continued active investment</tspan><tspan x="450" dy="14">Loyal niche customer base retained</tspan></text>
```

</g>
</svg>

### A General Framework for Assessing Vendor Roadmap Risk

```mermaid
flowchart TD
    A[Evaluating a platform's lifecycle risk] --> B{Has vendor published a dated roadmap commitment?}
    B -- "Yes, with specific dates" --> C[Lower ambiguity - plan around published timeline]
    B -- "No, or vague language only" --> D[Higher ambiguity - monitor vendor communications closely]
    A --> E{Is this the vendor's flagship/actively marketed product?}
    E -- Yes --> F[Lower near-term risk, but confirm cloud vs on-prem investment split]
    E -- No, positioned as legacy/niche --> G{Does it retain a loyal, distinct customer base?}
    G -- Yes, like JD Edwards --> H[May receive continued targeted investment despite non-flagship status]
    G -- No --> I[Higher long-term sunset risk]
    A --> J{Existing customer or new customer?}
    J -- Existing --> K[Delisting for new sales does not typically force immediate migration]
    J -- New --> L[A delisted or sunsetting product should generally be avoided for new implementations]
```

### Key Distinctions to Evaluate

- **New-sales delisting vs. full end-of-life**: As the SAP Business ByDesign case demonstrates, these are meaningfully different events. A delisting stops new customer acquisition while typically preserving existing customer support; a full end-of-life eventually stops all support, including security and compliance updates.
- **Flagship status vs. active investment**: A product does not need to be a vendor's primary marketing focus to receive meaningful ongoing investment — JD Edwards' continued development despite Oracle's Fusion Cloud emphasis illustrates that flagship status and investment level are not perfectly correlated.
- **Dated commitments vs. vague reassurance**: Epicor's published schedule of final on-premises releases with specific version numbers and target dates provides materially more planning certainty than a vendor's general assurance that a product "has no planned end date," which, while meaningful, does not commit to a specific timeline the way a dated roadmap does.
- **Cloud migration pressure as an indirect signal**: Even without an explicit sunset announcement, a vendor's marketing emphasis, partner ecosystem investment, and talent pool concentration shifting toward a cloud successor product is itself a signal of relative long-term investment priority, as noted for both SAP ByDesign and Oracle EBS.

### Implications for ERP Selection Methodology

- **For new implementations**: A product currently undergoing new-sales delisting or an announced on-premises sunset should generally be avoided regardless of its current functional fit, since the organization would be adopting a platform on a declining investment trajectory from day one.
- **For existing customers evaluating whether to migrate**: A new-sales delisting alone does not typically justify an urgent forced migration if the platform currently meets operational needs and the vendor maintains support commitments — but it is a natural prompt to begin evaluating successor platforms and budgeting for an eventual transition.
- **For long-term platform strategy**: Organizations should periodically reassess vendor roadmap signals (dated release schedules, delisting announcements, partner ecosystem health, talent pool availability) as part of ongoing ERP governance, not only at initial selection time.

### Common Pitfalls

- **Conflating "not being retired" with "no risk"**: As seen with SAP Business ByDesign, a vendor's explicit statement that a product is "not being retired" is accurate but incomplete — the shift of new-customer sales, partner investment, and talent pool toward a successor product still represents a meaningful long-term risk trajectory.
- **Assuming all legacy/non-flagship products face the same trajectory**: Oracle EBS and JD Edwards, both non-flagship relative to Fusion Cloud ERP, follow different investment trajectories; a blanket assumption that "legacy Oracle products are all being phased out" would be inaccurate for JDE specifically.
- **Waiting for a formal end-of-life announcement before planning migration**: By the time a formal end-of-life is announced, the migration planning window is often shorter and more pressured than if an organization had begun evaluating alternatives at the first new-sales delisting or roadmap-shift signal.
- **Underestimating the planning value of dated vendor commitments**: Epicor's specific 2028.1 final on-premises release date is a materially more actionable planning input than assuming a vague timeline; organizations should seek out and document such specific commitments wherever a vendor publishes them.

### Related Topics

- SAP Business ByDesign delisting timeline as a detailed case study (covered in the SAP Business One and ByDesign topic)
- Oracle EBS and JD Edwards EnterpriseOne lifecycle divergence within the same vendor's portfolio
- Epicor Kinetic/Prophet 21 on-premises sunset schedule and cloud-only roadmap
- Open source vs. proprietary ERP comparison, including vendor/maintainer roadmap dependency risk
- ERP migration planning methodology: budgeting and timeline development ahead of forced platform transitions
- Legacy-to-cloud ERP migration strategies and customization re-architecture considerations