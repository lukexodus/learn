## Sub Tier Nomination and Directed Buy Practices

### Definition and Scope

Sub-Tier Nomination refers to the practice in which an OEM (or a Tier 1 supplier under OEM direction) mandates that a specific Tier 2 or Tier 3 supplier be used for a given component, rather than allowing the Tier 1 integrator to select its own sub-supplier through standard competitive sourcing. Directed Buy is the related contractual and procurement mechanism through which this mandate is executed: the OEM directs the Tier 1 supplier to purchase a specified component from a designated sub-tier source, often at pricing and terms negotiated directly between the OEM and that sub-tier supplier.

### Why Directed Buys Occur

- **Technology control**: The OEM wants to lock in a specific proprietary technology, material, or component design (e.g., a particular battery cell chemistry, semiconductor part, or safety-critical sensor) regardless of which Tier 1 ultimately integrates it
- **Cost leverage**: The OEM's aggregate purchasing volume across multiple Tier 1 programs may secure better pricing directly from a Tier 2/3 supplier than any individual Tier 1 could negotiate independently
- **Quality/reliability assurance**: For safety-critical or high-failure-consequence components, the OEM may mandate a specific, previously validated sub-tier source rather than accepting Tier 1 discretion
- **Strategic supplier relationship management**: The OEM may be cultivating a strategic relationship with an emerging sub-tier supplier (e.g., a battery cell startup) and uses directed buy mandates across multiple Tier 1 programs to guarantee that supplier sufficient volume
- **Risk mitigation for single-source technology**: When only one or few sub-tier suppliers possess a required capability, the OEM may standardize on that source across all Tier 1 relationships rather than allowing fragmented, uncoordinated qualification efforts

### Structural Comparison

```mermaid
flowchart TD
    subgraph Standard["Standard Tier 1 Sourcing Discretion"]
        OEM1[OEM]
        T1A[Tier 1 Supplier]
        T2A[Tier 2 Supplier A]
        T2B[Tier 2 Supplier B]
        OEM1 -->|Component spec only| T1A
        T1A -->|Tier 1 selects via own sourcing process| T2A
    end

    subgraph Directed["Directed Buy Arrangement"]
        OEM2[OEM]
        T1B[Tier 1 Supplier]
        T2C[Nominated Tier 2 Supplier]
        OEM2 -->|Component spec plus mandated source| T1B
        OEM2 -->|Direct commercial terms negotiation| T2C
        T1B -->|Required purchase, terms set by OEM| T2C
    end
```

Under standard sourcing, the Tier 1 supplier retains discretion to select and negotiate with its own sub-tier suppliers, subject only to meeting OEM specifications. Under a directed buy, the OEM inserts itself into the Tier 1-to-Tier 2 relationship, mandating both the specific supplier and often the commercial terms.

### Contractual Mechanics

**[MECHANISM] OEM-to-Tier 2 Commercial Agreement**

The OEM negotiates pricing, capacity commitments, and technical specifications directly with the nominated Tier 2/3 supplier, then instructs the Tier 1 to execute a purchase order reflecting these pre-negotiated terms.

**[MECHANISM] Flow-Down of Terms**

The Tier 1 supplier is contractually obligated to purchase from the nominated source under the OEM-negotiated terms, with the Tier 1's own margin typically applied on top of, or alongside, the directed component cost rather than being embedded within a freely negotiated price.

**[MECHANISM] Liability and Warranty Allocation**

Directed buy arrangements require explicit contractual clarity on liability: since the Tier 1 did not select the sub-tier supplier, disputes can arise over which party bears responsibility for a component defect — the OEM (as the party who mandated the source), the Tier 1 (as the integrator), or the nominated Tier 2 (as the manufacturer). This allocation is typically addressed through specific contract clauses distinguishing "directed" from "design responsibility" liability.

### Key Points

- Directed buy arrangements shift sourcing decision authority for a specific component from the Tier 1 integrator to the OEM, while the Tier 1 typically retains integration and assembly responsibility
- Liability allocation is a critical and often contentious element of directed buy contracts, since the party selecting the sub-tier supplier (the OEM) differs from the party integrating it (the Tier 1), creating potential disputes when defects occur
- Directed buys are most common for safety-critical components, proprietary/strategic technologies, and situations where OEM aggregate volume delivers meaningful cost leverage unavailable to individual Tier 1 firms
- Tier 1 suppliers generally view directed buys as a constraint on their sourcing flexibility and margin capture, since they lose negotiating leverage over a component embedded within a module they are otherwise fully responsible for delivering

### Example

An OEM developing an electric vehicle program mandates that all participating Tier 1 battery pack integrators source battery cells from a specific, OEM-qualified Tier 2 cell manufacturer, rather than allowing each Tier 1 pack integrator to select its own cell supplier. The OEM negotiates cell pricing and capacity allocation directly with the cell manufacturer across its entire vehicle lineup, then directs each Tier 1 pack integrator to execute purchase orders under these pre-set terms. This ensures consistent cell quality and chemistry across the OEM's full EV range and secures better aggregate pricing than fragmented Tier 1-level negotiation would achieve, while requiring explicit contract language to allocate liability if a cell-level defect later causes a pack-level failure.

### Risks and Trade-offs

- **Tier 1 margin compression**: Directed buys can reduce the Tier 1 supplier's ability to capture sourcing margin on a component it is nonetheless responsible for integrating and warranting
- **Liability ambiguity**: Without precise contractual allocation, disputes over defect responsibility between OEM, Tier 1, and nominated Tier 2 can be prolonged and costly
- **Reduced Tier 1 sourcing flexibility**: If the nominated sub-tier supplier experiences capacity or quality issues, the Tier 1 has limited contractual ability to switch sources independently, since the arrangement is OEM-mandated
- **Relationship friction**: Tier 1 suppliers may perceive directed buy mandates as undermining their systems-integrator value proposition, particularly when applied broadly rather than reserved for genuinely strategic or safety-critical components [Inference: the degree of friction varies significantly by individual supplier relationship and contract structure]

### Related Topics

- OEM, Tier 1, Tier 2, and Tier 3 Roles
- Single-Source and Sole-Source Risk Management
- Battery Supply Chain Architecture (Cell-to-Pack)
- Advanced Product Quality Planning (APQP) and PPAP Frameworks
- Liability and Warranty Allocation in Multi-Tier Contracts
- Multi-Tier Supply Chain Visibility and Mapping