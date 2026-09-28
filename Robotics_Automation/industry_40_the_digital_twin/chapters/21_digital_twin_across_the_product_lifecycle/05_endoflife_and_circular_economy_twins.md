## End-of-Life and Circular Economy Twins

### Definition and Scope

An end-of-life (EOL) and circular economy twin is a digital twin variant focused on supporting decisions related to an asset's decommissioning, disassembly, material recovery, remanufacturing, or reuse. Unlike operational or MRO twins, whose primary purpose is sustaining an asset in service, EOL/circular economy twins are oriented toward extracting maximum value from an asset at or near the end of its useful life, and toward feeding accurate material and component data back into circular supply chains.

This twin variant sits at the terminus of the product lifecycle but is architecturally dependent on data accumulated throughout the asset's entire life, from as-designed material composition through as-maintained configuration history, making it one of the most data-intensive twin types to populate accurately.

### Key Characteristics

- **Material passport integration**: Maintains a detailed inventory of materials, components, and their provenance, often called a "material passport" or "digital product passport," used to determine recyclability, hazardous material handling requirements, and recovery value.
- **Disassembly sequencing**: Encodes or references disassembly plans, including fastener types, joint accessibility, and recommended sequence, to optimize recovery time and component condition.
- **Condition-adjusted residual value estimation**: Combines the as-designed component specification with the accumulated operational and maintenance history (wear, repairs, replacements) to estimate the residual value or remaining life of individual components, not just the whole asset.
- **Cross-lifecycle data dependency**: Requires continuity of the digital thread from design through operation; gaps in earlier lifecycle twin data (e.g., undocumented repairs) directly degrade the accuracy of EOL decisions.
- **Regulatory and compliance linkage**: Frequently must satisfy extended producer responsibility (EPR) regulations, RoHS/WEEE-type directives, or emerging digital product passport mandates (e.g., under the EU Ecodesign for Sustainable Products Regulation framework).

### Architecture

```mermaid
flowchart TD
    DESIGN[As-Designed Twin: Material BOM] --> THREAD[Digital Thread]
    OPS[Operational Twin: Usage History] --> THREAD
    MRO[MRO Twin: Repair/Replacement History] --> THREAD
    THREAD --> EOLTWIN[EOL / Circular Economy Twin]
    EOLTWIN --> PASSPORT[Material Passport Generation]
    EOLTWIN --> RESIDUAL[Component Residual Value Estimation]
    EOLTWIN --> DISASSEMBLY[Disassembly Sequence Planning]
    PASSPORT --> DECISION{Recovery Pathway Decision}
    RESIDUAL --> DECISION
    DISASSEMBLY --> DECISION
    DECISION -->|High Residual Value| REMAN[Remanufacturing]
    DECISION -->|Component Reusable| REUSE[Direct Reuse / Resale]
    DECISION -->|Material Recoverable| RECYCLE[Material Recycling]
    DECISION -->|No Recovery Value| DISPOSE[Controlled Disposal]
```

**Component roles:**

- **Digital Thread**: The continuous, traceable data linkage connecting design, manufacturing, operational, and maintenance records for a specific asset instance; this is the foundational dependency for any EOL twin.
- **Material Passport Generation**: Compiles a structured record of material composition, often aligned to emerging standards such as the EU's Digital Product Passport framework or the Ellen MacArthur Foundation's circular economy data principles.
- **Component Residual Value Estimation**: Uses accumulated condition data (from the MRO twin) rather than assuming uniform degradation across the whole asset, since individual components typically degrade at different rates.
- **Disassembly Sequence Planning**: May be informed by Design for Disassembly (DfD) principles established during the design-phase twin, referenced here as a concise refresher: design-phase twins that encode fastener accessibility and modular architecture directly reduce EOL disassembly cost and time.

### Residual Value and Recovery Decision Modeling

**Key Points**

- Component-level residual value is commonly modeled as a function of original value, degradation, and market conditions for recovered material or refurbished parts:

$$V_{residual} = V_{original} \times (1 - D(t)) \times M_{factor}$$

where $D(t)$ is the cumulative degradation fraction derived from the operational/MRO twin history, and $M_{factor}$ is a market adjustment factor reflecting current demand for the recovered component or material.

- Recovery pathway selection is often framed as a multi-criteria decision combining residual value, recovery cost, and environmental impact (e.g., embodied carbon avoided through reuse versus recycling versus disposal).

### Practical Example: Electric Vehicle Battery Pack Circular Twin

**Scenario**: An EV battery pack reaches end-of-first-life (below the state-of-health threshold for automotive use, commonly around 70–80% of original capacity) and its circular economy twin determines the optimal recovery pathway.

**Example** (simplified decision logic):

```python
def determine_recovery_pathway(soh, cell_uniformity, contamination_risk, market_price_recycled_li):
    """
    soh: state of health (0-1), from accumulated operational twin data
    cell_uniformity: variance across cell modules, from MRO twin history
    contamination_risk: flag from material passport (e.g., damage/leak history)
    """
    if contamination_risk:
        return "controlled_disposal"
    if soh >= 0.60 and cell_uniformity < 0.10:
        return "second_life_stationary_storage"
    elif soh >= 0.40:
        return "module_level_remanufacturing"
    else:
        return "material_recycling"
```

**Output**: A battery pack with 65% state-of-health and low cell-to-cell variance is routed to second-life stationary energy storage rather than immediate recycling, extracting additional years of use before eventual material recovery, and the decision along with the supporting condition data is logged to the material passport for the next lifecycle stage's traceability.

### Material Passport Data Structure

| Field | Source Twin | Purpose |
| --- | --- | --- |
| Material composition (by mass/type) | As-designed twin | Recyclability and hazard classification |
| Hazardous substance flags | As-designed twin | Regulatory compliance (RoHS/WEEE-type) |
| Component replacement history | MRO twin | Identifies non-original parts, adjusted material inventory |
| Cumulative usage/stress profile | Operational twin | Residual value and degradation estimation |
| Repair/damage incidents | MRO twin | Contamination or structural risk flagging |
| Disassembly instructions | As-designed twin | Recovery process planning |

[Inference] The specific regulatory format required for material passports is still evolving in several jurisdictions as of this writing, and organizations should verify current requirements against applicable regional regulations rather than assuming a single universal schema.

### Common Pitfalls

- **Incomplete digital thread continuity**: If operational or MRO twin data was not consistently captured across the asset's life, the EOL twin's residual value and material composition estimates default to conservative (often lower-value) assumptions, undermining circular economy value capture.
- **Static material data**: Treating the original as-designed bill of materials as authoritative without incorporating actual repair/replacement history can misclassify recovered material composition, creating downstream recycling contamination risk.
- **Ignoring market volatility**: Residual value models that do not account for fluctuating secondary material or component markets can produce recovery-pathway recommendations that are economically outdated by the time of actual disassembly.
- **Underestimating disassembly cost**: Recovery pathway decisions that weigh only material value against recycling cost, without accounting for labor-intensive disassembly time, can lead to selecting a recovery pathway that is not actually cost-positive.

### Illustrative Diagram: Circular Economy Twin Data Dependency

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280" font-family="sans-serif">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle">Digital Thread Feeding the EOL Twin (svg_diagram)</text>
<rect x="20" y="60" width="150" height="50" rx="6" fill="#dbe9f6" stroke="#2c5f8a" stroke-width="1.5" />
<text x="95" y="90" font-size="12" text-anchor="middle">As-Designed Twin</text>
<rect x="20" y="140" width="150" height="50" rx="6" fill="#d9f0da" stroke="#3a8a3a" stroke-width="1.5" />
<text x="95" y="170" font-size="12" text-anchor="middle">Operational Twin</text>
<rect x="20" y="220" width="150" height="50" rx="6" fill="#f7e6c4" stroke="#a3771a" stroke-width="1.5" />
<text x="95" y="250" font-size="12" text-anchor="middle">MRO Twin</text>
<rect x="290" y="140" width="180" height="60" rx="6" fill="#ece3f6" stroke="#6a3fa0" stroke-width="1.5" />
<text x="380" y="165" font-size="12" text-anchor="middle" font-weight="bold">EOL / Circular</text>
<text x="380" y="183" font-size="12" text-anchor="middle" font-weight="bold">Economy Twin</text>
<rect x="560" y="80" width="120" height="45" rx="6" fill="#f6d9d9" stroke="#a02c2c" stroke-width="1.5" />
<text x="620" y="107" font-size="11" text-anchor="middle">Remanufacture</text>
<rect x="560" y="140" width="120" height="45" rx="6" fill="#f6d9d9" stroke="#a02c2c" stroke-width="1.5" />
<text x="620" y="167" font-size="11" text-anchor="middle">Reuse</text>
<rect x="560" y="200" width="120" height="45" rx="6" fill="#f6d9d9" stroke="#a02c2c" stroke-width="1.5" />
<text x="620" y="227" font-size="11" text-anchor="middle">Recycle</text>
<line x1="170" y1="85" x2="290" y2="155" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="170" y1="165" x2="290" y2="168" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="170" y1="245" x2="290" y2="185" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="470" y1="155" x2="560" y2="103" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="470" y1="168" x2="560" y2="163" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="470" y1="185" x2="560" y2="222" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
</svg>

### Related Topics

- Design for Disassembly (DfD) principles in as-designed twins
- Digital Product Passport regulatory frameworks
- Second-life applications for retired energy storage components
- Digital thread continuity and data governance across lifecycle phases
- Multi-criteria decision analysis for recovery pathway selection
- Embodied carbon accounting in circular economy decision models
- Extended Producer Responsibility (EPR) compliance data requirements