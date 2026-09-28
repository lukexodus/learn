## Intellectual Property and Tooling Ownership Clauses


### Overview

Intellectual Property and Tooling Ownership Clauses define who owns the designs, know-how, and physical production assets created or used during a supply relationship, and under what conditions each party may use, license, or restrict access to them. This matters acutely in tiered supply chains because the parties who conceive a design, the parties who pay for its development, and the parties who physically build the tooling that produces it are frequently three different organizations across three different tiers — and without precise contractual clarity, both IP ownership and tooling ownership become sources of dispute exactly at the moments they matter most: when a buyer wants to re-source production to a different supplier, or when a supplier wants to reuse a design element elsewhere.

### Intellectual Property Ownership Categories

**Background IP**

Intellectual property each party brought into the relationship, developed independently before or outside the specific engagement. Background IP ownership is typically straightforward: each party retains what it already owned, and the contract's role is primarily to define what limited license, if any, the other party receives to use it for purposes of the specific engagement.

**Foreground IP (Developed IP)**

Intellectual property created specifically during and as a result of the engagement — a new design, a novel manufacturing process, a specific tooling design. Foreground IP ownership is the more contested category and is typically allocated according to one of several models:

- **Buyer owns all Foreground IP**: common where the buyer funded the development (paid Non-Recurring Engineering costs) and the IP is specific to the buyer's product — the supplier performs work but the resulting design belongs to the buyer, often with the supplier retaining only a limited license to manufacture it under the current supply agreement.
- **Supplier owns all Foreground IP**: common where the supplier develops the IP using its own funding and general expertise, offering the resulting design or process to the buyer as a licensed or purchased solution rather than a custom-developed one — the buyer receives usage rights but not ownership.
- **Split ownership by category**: a common negotiated middle ground where the buyer owns IP specific to the end product's form, fit, and function (the part design itself), while the supplier retains ownership of its own underlying process IP, manufacturing know-how, and any general-purpose innovations developed incidentally while performing the work.
- **Joint ownership**: both parties hold ownership rights, typically requiring the agreement to separately address each party's right to use, license, or exploit the jointly owned IP without the other's consent, since joint ownership without clear usage rights can create a functional deadlock.

```mermaid
flowchart TD
    A["IP created during engagement"] --> B{"Who funded development?"}
    B -->|"Buyer funded
(NRE paid)"| C["Buyer typically owns
part/design-specific IP"]
    B -->|"Supplier funded
(own R&D)"| D["Supplier typically owns
resulting IP;
buyer receives license"]
    B -->|"Jointly funded"| E["Split or joint ownership;
requires explicit usage rights"]
    C --> F["Supplier receives license
to manufacture under
current agreement"]
    D --> F
    E --> F
```

**Licensing Structures**

Where a party receives usage rights without ownership, the license terms matter as much as the ownership determination itself:

- **Exclusive vs. non-exclusive**: whether the licensor can grant the same rights to other parties (a supplier licensed to manufacture a buyer-owned design non-exclusively could see the buyer license the same design to a competing supplier).
- **Field of use restrictions**: limiting the license to a specific application, product line, or market, preventing the licensee from exploiting the IP beyond the originally intended scope.
- **Duration and survival**: whether the license terminates with the supply agreement or survives it (a critical point for a buyer needing continued manufacturing rights from a design after switching to a different supplier — see Tooling Ownership below).
- **Sublicensing rights**: whether the licensee may extend the license to its own sub-tier suppliers, relevant when a Tier 1 needs to sublicense an OEM-owned design to a Tier 2 sub-supplier performing part of the actual manufacturing.

### Tooling Ownership

**Definition and Why It's Contractually Distinct from IP**

Tooling — dies, molds, jigs, fixtures, and other production-specific equipment — is a physical asset distinct from the intellectual property (the design) it embodies, and its ownership is negotiated separately, even though the two are closely related: owning the design does not automatically confer ownership of tooling built to produce it, and owning tooling does not automatically confer rights to the design it was built from.

**Common Ownership and Payment Structures**

- **Buyer-owned, buyer-paid tooling**: the buyer pays for and owns the tooling outright, typically retaining the contractual right to remove the tooling from the supplier's facility and relocate it to an alternate supplier if the relationship ends — this is the structure that most directly protects the buyer's ability to re-source production.
- **Buyer-paid, supplier-owned tooling**: the buyer funds the tooling but the supplier retains legal title, often used where the tooling has value the supplier can amortize across other customers or where the buyer's leverage in negotiation was more limited — this structure creates meaningfully weaker re-sourcing protection for the buyer.
- **Supplier-owned, supplier-amortized tooling**: the supplier funds and owns the tooling, recovering the investment through the per-unit piece price over the expected production volume (tooling amortization, related to the NRE amortization concept in Should-Cost Modeling) — common for lower-value or more generic tooling not specific enough to justify buyer ownership.
- **Tooling tagging and identification**: buyer-owned tooling is typically required to be physically tagged or marked as buyer property, both for the buyer's own asset tracking and to make ownership unambiguous during an audit or a supplier transition dispute.

**The Re-Sourcing Dependency**

Tooling ownership becomes commercially decisive precisely at the moment a buyer wants to switch suppliers: if the buyer owns the tooling, physical relocation to a new supplier is a logistics and requalification exercise; if the supplier owns the tooling, the buyer's re-sourcing options are constrained to either negotiating a purchase/release of that tooling (often at a price reflecting the incumbent supplier's negotiating leverage in that moment) or funding entirely new tooling at the new supplier — a substantial cost and schedule consequence directly attributable to the original tooling ownership clause.

### Data and Know-How Access Rights

**Key Points**

- Beyond formal IP ownership, supply agreements frequently separately address **technical data package (TDP)** rights — access to drawings, specifications, process routings, and inspection records — since a buyer may own the design IP but still lack practical re-sourcing ability without contractual assurance of access to the detailed technical data needed for a new supplier to actually build the part.
- "Manufacturing know-how" (process parameters, tuning, and tribal knowledge accumulated through production experience) is frequently the hardest category to contractually secure, since it often exists as accumulated operational experience rather than a discrete, transferable document — some agreements address this through a **technology transfer** obligation, requiring the incumbent supplier to actively support knowledge transfer to a successor supplier for a defined period and fee, rather than assuming a data package alone is sufficient.
- Export control classification (see Force Majeure and Change of Law Clauses for the related Change of Law risk) can restrict what technical data may actually be transferred across a jurisdictional boundary, meaning IP/data access rights negotiated in the contract may still require an export license to actually exercise in an international, multi-tier context.

### Interaction Across Tiers

**Key Points**

- IP and tooling ownership clauses should generally cascade with internal consistency: if an OEM owns the design IP and requires sublicensing rights to permit its Tier 1 to sublicense to a Tier 2 sub-manufacturer, the Tier 1's agreement with that Tier 2 must actually grant the corresponding sublicense — an OEM-level IP clause is not self-executing at lower tiers without matching contractual language at each subsequent boundary.
- A Tier 1 organization negotiating buyer-owned tooling with the OEM but supplier-owned tooling with its own Tier 2 sub-supplier creates a re-sourcing asymmetry: the OEM can relocate its owned tooling away from the Tier 1 if needed, but the Tier 1 itself may lack equivalent leverage to relocate tooling away from its own Tier 2 supplier if that relationship needs to change.
- Confidentiality and data-sharing restrictions in an upstream agreement can constrain what a downstream tier is permitted to disclose to its own sub-suppliers, requiring careful alignment between confidentiality clauses and the practical information-sharing needs of multi-tier collaborative engineering work.

### Common Failure Modes

- **Foreground IP ownership left ambiguous or unaddressed**: a development engagement proceeds without explicit IP allocation, leaving ownership to default to whatever the governing jurisdiction's general IP law provides — often not what either party actually intended or expected.
- **Tooling ownership assumed rather than contractually confirmed**: a buyer believing it owns tooling it paid for, without confirming the contract actually transfers title (payment alone does not automatically confer ownership in every jurisdiction or contract structure), discovered only when attempting to relocate the tooling during a supplier transition.
- **Data package rights secured without addressing manufacturing know-how**: a buyer with full legal rights to drawings and specifications still struggling to requalify a successor supplier because the accumulated tuning and process know-how was never contractually addressed as a transferable obligation.
- **Sublicense rights not mirrored through sub-tiers**: an OEM-level license permitting sublicensing not actually replicated in the Tier 1-to-Tier 2 agreement, leaving the Tier 2 sub-manufacturer technically without proper legal rights to the design it is producing under.

### Related Topics

- Liability, Warranty, and Indemnity Flow Down
- Should Cost and Cost Breakdown Modeling (NRE and tooling amortization)
- Change Notification and Engineering Change Control
- Supplier transition and requalification processes (PPAP at a new source)
- Export control and technical data transfer restrictions
- Confidentiality and Non-Disclosure Agreement (NDA) structuring in multi-tier collaboration