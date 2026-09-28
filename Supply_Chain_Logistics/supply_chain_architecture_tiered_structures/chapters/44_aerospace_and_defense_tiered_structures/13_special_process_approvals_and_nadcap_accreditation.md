## Special Process Approvals and Nadcap Accreditation

### Definition and Scope

A **special process** is a manufacturing process whose output quality cannot be fully verified by inspecting the finished part alone — the process itself must be controlled and validated, because defects (subsurface cracking, improper metallurgical transformation, inadequate bond strength) may be invisible or undetectable through standard dimensional or visual inspection. Common aerospace special processes include heat treating, welding, chemical processing (plating, anodizing), non-destructive testing (NDT), composite manufacturing, non-conventional machining (electrical discharge machining, chemical milling), and coatings.

**Nadcap** (originally an acronym for National Aerospace and Defense Contractors Accreditation Program, now used as a standalone brand name) is the industry-managed accreditation program, administered by the **Performance Review Institute (PRI)**, that qualifies suppliers performing these special processes against consensus-based aerospace industry standards. Nadcap accreditation exists specifically to solve a structural inefficiency in the tiered aerospace supply chain: without it, every prime and Tier 1 integrator would need to individually audit every special-process sub-tier supplier, creating massive redundant audit burden across an industry where the same plating shops, heat treaters, and NDT labs typically serve dozens of different aerospace customers simultaneously.

### Why Special Processes Require a Distinct Tiering Logic

Ordinary machined or fabricated parts can be verified through final inspection — dimensional checks, functional testing — regardless of which supplier produced them. Special processes break this assumption, because the process parameters themselves (furnace temperature uniformity, weld heat input, bath chemistry concentration) determine part integrity in ways that cannot be reverse-verified from the finished article. This means special process suppliers occupy a **cross-cutting position in the tiered structure**: they are frequently sub-tier suppliers by commercial relationship (a Tier 3 heat treater serving a Tier 1 structures supplier) but function as a **process-integrity gate** that the entire upstream assembly's airworthiness depends on, regardless of their position in the commercial hierarchy.

```mermaid
flowchart TD
    OEM[OEM / Type Certificate Holder] --> T1[Tier 1: Structures/Systems Integrator]
    T1 --> T2[Tier 2: Component Manufacturer]
    T2 -->|Sends parts out for special process| SP[Special Process Supplier: Heat Treat / NDT / Plating]
    SP -->|Nadcap-accredited, audited by PRI| PRI[Performance Review Institute]
    SP -->|Returns processed parts with certification| T2
    T2 --> T1
    T1 --> OEM
    style SP fill:#fdeaea,stroke:#c0392b
```

### The Nadcap Model: Shared Supplier-Managed Audits

Nadcap operates on a **shared, industry-consensus audit model** that fundamentally differs from conventional customer-led supplier audits:

1. **Task groups** composed of subject matter experts from participating prime contractors and suppliers, organized by process discipline (e.g., Heat Treating, Chemical Processing, Welding, NDT, Composites), develop and continuously refine the audit checklists and acceptance criteria for each special process category.
2. **PRI-managed auditors**, trained and calibrated to the task group's checklists, conduct the actual on-site audits at the special process supplier's facility — not employees of any single prime customer.
3. **Subscriber companies** (primes and Tier 1 integrators who pay to participate in the Nadcap system) accept the resulting accreditation in lieu of conducting their own redundant audits of that supplier, provided the supplier holds accreditation for the specific process and specification scope they require.
4. **Supplier Support Committees** review nonconformances and audit results, with subscriber representatives voting on corrective action adequacy before accreditation is granted or renewed.

This structure converts what would otherwise be an **N×M audit problem** (every prime auditing every special process supplier it uses) into a shared-cost, single-accreditation model — a critical scalability mechanism given how concentrated special process capability tends to be across the aerospace supply base.

### Scope Specificity of Accreditation

Nadcap accreditation is never a blanket organizational certification; it is granted against a **specific combination of process, specification, and scope**. A supplier accredited for aluminum heat treatment per one specification is not automatically accredited for titanium heat treatment or for a different customer's proprietary specification, even using the same equipment. This granularity has direct tiering consequences:

- Primes and Tier 1 buyers must verify not merely that a supplier "has Nadcap," but that the specific accreditation scope matches the part's actual specification callout
- A special process supplier can lose accreditation for one process scope while retaining it for others, requiring buyers to track approval status at the process-specification level rather than the supplier level
- Adding a new special process capability at an existing supplier requires a full new accreditation cycle for that scope, independent of the supplier's standing accreditation in other areas

### Relationship to AS9100 and Prime-Specific Approvals

Nadcap accreditation is typically layered on top of, not a substitute for, a supplier's broader **AS9100** quality management system certification (covered under airworthiness certification and supplier approval). The two serve different functions in the tiered structure: AS9100 certifies the supplier's overall quality management discipline, while Nadcap certifies conformance for a specific special process against detailed technical parameters. Many primes additionally require supplier-specific process approval on top of Nadcap accreditation — meaning Nadcap functions as a **necessary but not always sufficient** gate, with individual customers retaining the right to impose additional proprietary requirements or source-specific qualification before releasing production to a given special process supplier.

### Process Categories Under Nadcap

| Category | Representative Processes | Primary Integrity Risk Addressed |
| --- | --- | --- |
| Heat Treating | Solution heat treat, aging, stress relief | Mechanical property degradation, distortion |
| Chemical Processing | Anodizing, plating, chemical conversion coating | Corrosion protection failure, hydrogen embrittlement |
| Welding | Fusion welding, resistance welding, brazing | Undetected weld defects, joint strength loss |
| Non-Destructive Testing | Radiographic, ultrasonic, penetrant, eddy current inspection | Failure to detect subsurface/surface defects |
| Composites | Layup, curing, bonding | Delamination, void content, cure incompleteness |
| Non-Conventional Machining | Electrical discharge machining, chemical milling, electrochemical machining | Recast layer defects, microstructural damage |
| Coatings | Thermal spray, chemical vapor deposition | Coating adhesion failure, thickness non-uniformity |
| Materials Testing Laboratories | Mechanical/chemical/metallurgical testing | Inaccurate material property verification feeding downstream accept/reject decisions |

### Structural Risk Concentration in Special Process Networks

Because Nadcap-accredited capacity for certain niche processes (specific alloy heat treatment cycles, specialized NDT methods) is concentrated among a small number of suppliers globally, special process networks introduce a distinct form of **sole-source risk** layered underneath the conventional tiered commercial structure. Losing accreditation at a single critical special process supplier — due to an adverse audit finding, capacity loss, or facility closure — can simultaneously disrupt production for multiple unrelated primes who all depend on that same accredited process capability, a systemic risk pattern not typically visible in conventional spend-based or criticality-based supplier tiering frameworks.

### Common Design Errors in Special Process Supplier Management

- Verifying that a supplier holds "Nadcap accreditation" generally without confirming the specific process, specification, and scope match the part requirement
- Treating Nadcap accreditation as equivalent to full production approval, neglecting additional customer-specific special process approval requirements layered on top
- Failing to track special process supplier concentration risk across the extended (often invisible, sub-tier) supply chain, where a single accredited heat treater or NDT lab may serve many unrelated prime contractors
- Inadequate monitoring of accreditation expiration and renewal cycles, resulting in production continuing against a lapsed accreditation without buyer awareness
- Underestimating requalification lead time when a special process supplier loses accreditation, since alternate sourcing requires both Nadcap accreditation and prime-specific approval before parts can resume flowing

**Related Topics:**

- AS9100 Quality Management System Requirements
- Performance Review Institute Audit and Task Group Structure
- Supplier Concentration Risk in Niche Process Capability
- First Article Inspection and Engineering Change Propagation
- Counterfeit and Unapproved Parts Risk Controls