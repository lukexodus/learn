## Export Controls and Sanctions Compliance


### Definition and Scope

Export controls and sanctions compliance governs the legal restrictions that limit which goods, technology, software, and services may be transferred to which parties, jurisdictions, or end-uses in the context of a sourcing decision. Where data sovereignty addresses where information may reside and defense sourcing addresses vendor eligibility for national-security-sensitive procurement, this topic addresses a broader and often more immediately consequential compliance layer: transactions with a sanctioned party, prohibited jurisdiction, or restricted end-use can trigger severe civil and criminal liability regardless of whether the underlying goods or services have any defense-specific character at all, making this a compliance concern relevant to a much wider range of commercial sourcing decisions than defense or critical infrastructure alone.

Scope typically includes:

- Export control classification of goods, software, and technology
- Sanctions screening of counterparties, including ownership structure analysis
- Deemed export and technology transfer risk in cross-border service delivery
- Extraterritorial reach of certain sanctions and export control regimes

### Export Control Classification

Before any cross-border sourcing arrangement involving goods, software, or technical data can proceed, the items involved must be classified under the applicable export control regime to determine what restrictions, if any, apply to their transfer.

- **Export Control Classification Number (ECCN), US Export Administration Regulations (EAR)**: Commercial and dual-use items are assigned a classification number determining licensing requirements based on the item's technical characteristics, destination country, end-user, and end-use.
- **US Munitions List, International Traffic in Arms Regulations (ITAR)**: Defense articles, defense services, and related technical data are separately classified under a more restrictive regime, generally requiring export licenses for most foreign transfers regardless of destination, as referenced in the defense sourcing discussion.
- **EU Dual-Use Regulation**: Establishes an EU-wide control list for items with both civilian and potential military application, requiring export authorization for controlled items leaving the EU customs territory to certain destinations or end-users.
- **Software and technology-specific triggers**: Export control regimes frequently apply not only to physical goods but to software, source code, and technical data, meaning a cross-border sourcing arrangement involving software development, technical documentation transfer, or even remote technical support can trigger export control obligations that are easy to overlook if the arrangement is not initially perceived as an "export" in the traditional physical-goods sense.

**Key Points**

- Classification is item-specific and technically detailed; a sourcing team should not assume a general commercial product or service is uncontrolled without a documented classification determination, since even seemingly ordinary technology can fall under a control category due to specific technical parameters (encryption strength, for example, is a commonly triggering characteristic).
- The same underlying item can require different licensing depending on destination country and named end-user, meaning classification is not a one-time determination for a product in the abstract but must be reassessed for each specific transaction context.

### Sanctions Screening Framework

Independent of export control classification, sanctions regimes restrict or prohibit transactions with specific designated individuals, entities, sectors, or entire jurisdictions, requiring active screening of a prospective vendor and its ownership structure before a sourcing arrangement proceeds.

```mermaid
flowchart TD
    A[Prospective Vendor Identified] --> B[Screen Vendor Against Designated Party Lists]
    B --> C{Vendor or Direct Owner Matches a Designated List?}
    C -- Yes --> D[Transaction Prohibited or Requires Specific License]
    C -- No --> E[Assess Beneficial Ownership Structure]
    E --> F{Ownership Threshold Triggers Aggregate Designation Rule?}
    F -- Yes, e.g. 50% Aggregate Rule --> D
    F -- No --> G[Assess Jurisdiction-Level Sanctions/Embargo]
    G --> H{Vendor or Transaction Located in Comprehensively Sanctioned Jurisdiction?}
    H -- Yes --> D
    H -- No --> I[Assess Sectoral Sanctions Applicability]
    I --> J{Transaction Falls Within a Restricted Sector?}
    J -- Yes --> K[Sector-Specific Restriction or License Requirement Applies]
    J -- No --> L[Proceed, Subject to Ongoing Periodic Re-Screening]
```

**Key Points**

- Many sanctions regimes apply an aggregate ownership rule, under which an entity is treated as designated if one or more designated persons collectively own a specified threshold (commonly 50%) of the entity, even if no single owner individually crosses that threshold; this means beneficial ownership analysis must look beyond the immediate contracting entity's direct ownership to identify aggregate exposure.
- Sanctions screening is not a one-time onboarding step; designated party lists are updated on an ongoing basis, and a vendor compliant at contract signature can become designated during the contract term, requiring periodic re-screening as a standing compliance obligation rather than a single gate at procurement.

### Deemed Export and Technology Transfer Risk

A frequently underappreciated risk in cross-border sourcing, particularly for technical or engineering services, is the "deemed export" concept: the release of controlled technology or technical data to a foreign national is generally treated as an export to that person's home country, even if the release occurs entirely within the buyer's own domestic facility or systems, and even if no physical item crosses a border at all.

**Key Points**

- A sourcing arrangement involving foreign national contractors, offshore development teams, or vendor personnel with access to controlled technical data can trigger deemed export licensing requirements based purely on the personnel's nationality, independent of where the work is physically performed, meaning nationality-based access control can be a genuine compliance requirement rather than merely a security best practice.
- Cloud-based collaboration and remote access arrangements common in modern IT outsourcing can inadvertently create deemed export exposure if controlled technical data becomes accessible to foreign national personnel at the vendor, a risk that requires deliberate access control design rather than being automatically addressed by standard cybersecurity controls, which are typically not designed with nationality-based restrictions in mind.

### Extraterritorial Reach of Sanctions Regimes

Certain sanctions and export control regimes, most notably US secondary sanctions and certain EAR provisions, are designed to reach conduct by non-US persons outside the United States, creating compliance exposure for organizations with no direct US nexus in the traditional sense.

- **Secondary sanctions**: Rather than directly prohibiting a transaction, secondary sanctions expose a non-US party to being cut off from the US financial system or market if it engages in specified transactions with a sanctioned target, creating a powerful indirect compliance incentive even for entities with no US operations.
- **US-origin content/de minimis rules under EAR**: Foreign-made items incorporating a certain threshold percentage of controlled US-origin content or technology can themselves become subject to US export control jurisdiction when re-exported from a third country, a frequently surprising source of compliance exposure for international supply chains that do not directly involve the United States as an origin or destination.

[Inference] The precise thresholds and applicability of extraterritorial secondary sanctions and de minimis rules are subject to periodic regulatory change and specific case-by-case interpretation; an organization with any international supply chain touching US-origin technology, even indirectly, should confirm current applicability with specialized trade compliance counsel rather than relying on a general understanding of these rules, since this is an area where regulatory guidance and enforcement posture has shifted meaningfully over time.

### Example: Offshore Software Development Arrangement

A US-headquartered company engages an offshore development vendor to build a software product that includes an encryption module and will be delivered to customers globally.

**Export control classification step**: The encryption module's technical parameters must be assessed against applicable classification criteria before development work is delegated, since encryption functionality is a commonly triggering characteristic under multiple export control regimes; if classified as controlled, this affects not only the eventual product's exportability but potentially the development arrangement itself.

**Deemed export consideration**: If the offshore vendor's development team includes personnel who are nationals of a country subject to specific licensing requirements for the relevant technology, providing those individuals access to the controlled source code or technical specifications could itself require an export license, independent of the final product's own export status.

**Sanctions screening step**: The vendor entity and its immediate parent company are screened against applicable designated party lists and assessed for aggregate ownership exposure; a finding that the vendor's ownership structure includes a minority stake held by a now-designated investment entity would require further analysis of whether the aggregate ownership threshold is triggered.

[Inference] This layered analysis — classification, deemed export assessment based on personnel nationality, and sanctions screening of the corporate vendor including its ownership structure — illustrates why offshore technical sourcing arrangements involving any potentially controlled technology typically require dedicated trade compliance review as a distinct workstream in vendor selection, rather than being addressed solely through standard commercial and cybersecurity due diligence, which generally do not cover these specific regulatory dimensions.

### Illustration: Layered Export Control and Sanctions Risk Assessment (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="30" text-anchor="middle" font-size="16" font-weight="bold">Layered Compliance Risk Assessment (svg_diagram)</text>
<rect x="60" y="70" width="150" height="220" fill="#f4cccc" stroke="#990000" stroke-width="2" />
<text x="135" y="95" text-anchor="middle" font-size="12">Item</text>
<text x="135" y="110" text-anchor="middle" font-size="12">Classification</text>
<text x="135" y="150" text-anchor="middle" font-size="10">ECCN / Munitions</text>
<text x="135" y="170" text-anchor="middle" font-size="10">List / Dual-Use</text>
<rect x="245" y="70" width="150" height="220" fill="#fff2cc" stroke="#bf9000" stroke-width="2" />
<text x="320" y="95" text-anchor="middle" font-size="12">Deemed Export</text>
<text x="320" y="110" text-anchor="middle" font-size="12">(Personnel)</text>
<text x="320" y="150" text-anchor="middle" font-size="10">Nationality-Based</text>
<text x="320" y="170" text-anchor="middle" font-size="10">Access Control</text>
<rect x="430" y="70" width="150" height="220" fill="#cfe2f3" stroke="#1155cc" stroke-width="2" />
<text x="505" y="95" text-anchor="middle" font-size="12">Sanctions</text>
<text x="505" y="110" text-anchor="middle" font-size="12">Screening</text>
<text x="505" y="150" text-anchor="middle" font-size="10">Entity + Ownership</text>
<text x="505" y="170" text-anchor="middle" font-size="10">+ Jurisdiction</text>
</svg>

### Common Pitfalls

- Assuming a service-based or software-based sourcing arrangement falls outside export control scope because no physical goods cross a border, overlooking software, technical data, and deemed export triggers
- Screening only the immediate contracting vendor entity without analyzing aggregate beneficial ownership, missing exposure created by an aggregate ownership designation rule
- Treating sanctions screening as a one-time onboarding step rather than an ongoing periodic re-screening obligation, missing designations that occur during the contract term
- Overlooking deemed export risk in offshore or remote development arrangements, where foreign national vendor personnel gaining access to controlled technical data can itself trigger licensing requirements
- Underestimating extraterritorial secondary sanctions exposure for international supply chains with no direct US operations but involving US-origin content or technology

**Related Topics**

- Encryption Export Control Classification Procedures
- Deemed Export License Requirements for Foreign National Personnel
- Beneficial Ownership Aggregate Designation Rules in Sanctions Screening
- Secondary Sanctions Exposure for Non-US Entities
- US-Origin Content De Minimis Rules in Global Supply Chains
- Trade Compliance Due Diligence as a Distinct Vendor Selection Workstream