## Engineer Procure Construct Structures


### Definitions and Position Among Delivery Models

Engineer-Procure-Construct (EPC) is a construction delivery model in which a single contractor (the EPC contractor) holds integrated responsibility for the design (engineering), material and equipment sourcing (procurement), and physical construction of a project under a single contract with the owner, typically for a fixed or guaranteed maximum price. This structurally distinguishes EPC from delivery models covered under the general owner/GC/subcontractor tier structure (such as Design-Bid-Build, where the owner separately contracts design and construction) by consolidating design and construction responsibility into one contractually accountable party, transferring substantially more project risk to the contractor than a traditional design-bid-build arrangement.

### EPC Structure and Function Flow

```mermaid
flowchart TD
    A[Owner] -->|Single EPC Contract| B[EPC Contractor]
    B --> C[Engineering Function]
    B --> D[Procurement Function]
    B --> E[Construction Function]
    C --> F[Detailed Design & Specifications]
    F --> D
    D --> G[Equipment/Material Sourcing]
    D --> H[Long-Lead Item Procurement]
    G --> E
    H --> E
    E --> I[Subcontracted Construction Trades]
    E --> J[Commissioning & Handover]
    J --> A
```

**Key Points**

- The EPC contractor's integration of engineering and procurement functions is the model's defining structural feature: because the same organization controls both detailed design and equipment/material sourcing, it can make design decisions with direct visibility into procurement lead times, cost, and availability constraints, rather than a separate design professional making specification decisions without direct accountability for the resulting procurement or construction consequences.
- EPC is most commonly applied to large, technically complex, capital-intensive projects — power generation facilities, petrochemical and refining plants, large industrial facilities, and major infrastructure projects — where the technical interdependency between design and equipment selection is high, and where an owner often lacks the in-house technical capability to manage separate design and construction contracts effectively for such complex, specialized project types.

### Risk Allocation Under EPC

**Key Points**

- EPC contracts typically transfer substantially more risk to the contractor than traditional delivery models, commonly structured with a fixed lump-sum or guaranteed maximum price covering the full engineering, procurement, and construction scope, meaning the EPC contractor (rather than the owner) bears cost-overrun risk for most categories of cost escalation once the contract price is set, in exchange for a contract price that reflects the contractor's own risk premium for accepting this exposure.
- This risk transfer is a primary reason owners select EPC delivery for large, complex projects: it provides greater cost and schedule certainty from the owner's perspective relative to models where the owner retains more direct risk exposure, though this certainty comes at the cost of a higher contract price reflecting the contractor's risk premium, and reduced owner control over specific design and procurement decisions once the contract is set.
- EPC contracts nonetheless typically retain specific risk-allocation carve-outs and change-order mechanisms for defined categories of owner-driven scope change, unforeseen site conditions, or force majeure events, since a purely absolute fixed-price, no-exception risk transfer would generally be commercially unattractive for contractors to accept, particularly on large, long-duration, technically complex projects where some risk categories are genuinely outside contractor control.

### Procurement Function Detail Within EPC

**Key Points**

- The procurement function within an EPC structure typically operates as an integrated project procurement organization managing the full material and equipment sourcing scope for the specific project, distinct from the owner/GC-tier model's more decentralized approach in which individual subcontractors often manage their own trade-specific material procurement.
- **Long-lead-time equipment procurement** (major process equipment, specialized components with extended manufacturing timelines, as discussed under the owner/GC/subcontractor tier structure) is a particularly consequential activity within EPC procurement, since the EPC contractor's overall project schedule commitment to the owner is directly exposed to any procurement delay in these critical-path items, making early procurement sequencing and supplier selection for long-lead items a major project-planning priority from very early in the engineering phase.
- EPC procurement organizations frequently maintain more centralized and standardized supplier relationships and framework agreements (particularly for contractors executing multiple similar projects across different owners) than would be typical in a project-by-project, subcontractor-managed procurement model, potentially yielding procurement cost and lead-time advantages from accumulated supplier relationship and purchasing-volume leverage.

### EPC Contractor's Internal Subcontracting Structure

**Key Points**

- Despite holding integrated single-point responsibility to the owner, an EPC contractor typically still subcontracts significant portions of the actual construction execution to specialty trade subcontractors, meaning a tiered subcontractor structure analogous to the traditional owner/GC/subcontractor model still exists beneath the EPC contractor — the key structural difference from traditional delivery is that this entire subcontracted structure sits beneath a single integrated design-procurement-construction contractual umbrella with the owner, rather than the owner holding separate direct contracts for design and construction.
- This means EPC does not eliminate the tiered contractual and payment-flow dynamics, mechanic's lien exposure, or payment security considerations discussed under the general owner/GC/subcontractor tier structure — it relocates them one level down, beneath the EPC contractor rather than beneath a traditional GC, while adding the engineering and procurement integration as an additional structural layer above that traditional subcontracting tier.

### EPC vs. Related Delivery Models

| Model | Design Responsibility | Construction Responsibility | Procurement Integration | Owner Risk Exposure |
| --- | --- | --- | --- | --- |
| Design-Bid-Build | Separate design professional, owner contract | Separate GC contract | Not integrated | Higher (owner bears design-construction interface risk) |
| Design-Build | Single design-build entity | Same entity | Partially integrated | Moderate |
| CM-at-Risk | Separate design professional (often) | CM holds subcontracts, GMP pricing | Not typically integrated with design | Moderate |
| EPC | Integrated within EPC contractor | Integrated within EPC contractor (often subcontracted execution) | Fully integrated with design | Lower (highest risk transfer to contractor) |

**Key Points**

- EPC represents the most consolidated end of the risk-transfer and integration spectrum among common delivery models, reflecting its typical application to the most technically complex, capital-intensive project categories where owners most value cost/schedule certainty and where the design-procurement technical interdependency is highest.

### Common Contract Variants

**Key Points**

- **EPCM (Engineer-Procure-Construction-Management)**: a variant in which the contractor performs engineering and procurement but acts only as a construction manager/agent for the construction phase rather than holding direct construction subcontracts and full construction risk — this shifts more of the construction-phase risk back toward the owner relative to a full EPC arrangement, since the EPCM contractor's construction-phase role is more advisory/management-oriented than risk-bearing.
- **LSTK (Lump Sum Turnkey)**: often used interchangeably with or as a specific pricing-structure variant of EPC, emphasizing the fixed lump-sum pricing and full-scope "turnkey" delivery characteristic (owner receives a complete, ready-to-operate facility) rather than describing a structurally distinct delivery model.
- Specific EPC contract terms vary considerably by industry sector, project geography, and individual negotiation, meaning the general risk-allocation characterization above describes a typical pattern rather than a universally fixed contractual structure. [Inference: specific contract term variation is extensive across the EPC contracting landscape and individual project contracts should be reviewed directly for project-specific risk allocation]

### Worked Example: Power Plant EPC Project

**Example**

A utility owner contracts an EPC contractor for a new gas-fired power generation facility under a fixed-price, guaranteed-completion-date contract. The EPC contractor's engineering team develops detailed plant design specifications, which directly inform its procurement team's early ordering of the long-lead-time gas turbine generator units (often requiring ordering well over a year in advance of when the turbines will actually be installed, given manufacturing lead time), while simultaneously subcontracting civil, structural, electrical, and mechanical installation work to specialty trade subcontractors under the EPC contractor's own subcontracts. If the turbine supplier experiences a manufacturing delay, the EPC contractor — not the owner — bears the primary contractual and financial exposure for any resulting project schedule delay, consistent with the fixed-price, integrated-risk-transfer structure characteristic of the EPC model, though the EPC contractor may in turn pursue its own contractual remedies against the turbine supplier under their procurement contract.

**Next Steps**

- Owner, General Contractor, Subcontractor, and Supplier Tiers (underlying tier structure beneath EPC)
- Long-Lead-Time Equipment Procurement Strategy in Capital Projects
- Fixed-Price and Guaranteed Maximum Price Contract Structuring
- EPCM vs. Full EPC Risk Allocation Comparison
- Force Majeure and Change-Order Mechanisms in EPC Contracts
- Petrochemical and Power Generation Project EPC Market Structure