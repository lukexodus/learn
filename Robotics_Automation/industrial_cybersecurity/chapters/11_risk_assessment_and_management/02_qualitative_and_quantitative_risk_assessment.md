## Qualitative and Quantitative Risk Assessment


### Overview

Risk assessment in industrial cybersecurity relies on two fundamentally different measurement approaches: **qualitative risk assessment**, which categorizes risk using descriptive, ordinal scales (low/medium/high), and **quantitative risk assessment**, which expresses risk in numerical terms, ideally monetary or probabilistic units enabling direct comparison and cost-benefit analysis. Most mature OT security programs use a blend of both, applying qualitative methods broadly for tractability and reserving quantitative rigor for high-consequence decisions where the additional analytical cost is justified.

### The Core Risk Equation

Both approaches build on the same underlying conceptual model: risk is a function of the likelihood of a threat exploiting a vulnerability and the resulting consequence.

$$Risk = Likelihood \times Consequence$$

In OT-specific risk models, consequence is frequently expanded to explicitly separate its dimensions, since a single "impact" figure often obscures the safety and availability priorities distinctive to industrial environments:

$$Risk = Threat \times Vulnerability \times Consequence_{(safety, environmental, operational, financial, reputational)}$$

```mermaid
flowchart LR
    T["Threat (svg_diagram)<br/>Actor & Capability"]
    V["Vulnerability<br/>Exploitable Weakness"]
    C["Consequence<br/>Safety/Environmental/<br/>Operational/Financial"]
    R["Risk"]

    T --> R
    V --> R
    C --> R
```

### Qualitative Risk Assessment

**Key Points**

- Uses descriptive, ordinal categories (commonly a 3x3 or 5x5 matrix of Likelihood × Consequence, e.g., Low/Medium/High or a 1–5 numeric scale used only for ranking rather than true quantitative calculation)
- Relies heavily on subject-matter expert judgment — engineers, operators, and security analysts assess likelihood and consequence based on experience, threat intelligence, and knowledge of the specific process rather than statistical modeling
- Fast to execute and requires comparatively little specialized data, making it well-suited to broad-coverage assessments across many assets/zones where quantitative rigor for every item would be impractical
- Primary weakness: **subjectivity and inconsistency** — different assessors can rate the same scenario differently, and ordinal categories ("High" vs. "Medium") do not support meaningful mathematical operations like aggregation, ROI calculation, or precise comparison across disparate risk types

#### Typical Qualitative Risk Matrix

| Likelihood \ Consequence | Minor | Moderate | Major | Severe |
| --- | --- | --- | --- | --- |
| **Rare** | Low | Low | Medium | Medium |
| **Unlikely** | Low | Medium | Medium | High |
| **Possible** | Medium | Medium | High | High |
| **Likely** | Medium | High | High | Critical |

**Example**

A qualitative assessment of a legacy HMI running an unsupported OS in a plant DMZ:

- **Vulnerability:** unpatched, end-of-life operating system with known exploitable vulnerabilities
- **Likelihood:** "Possible" — network-adjacent, moderate exposure, no direct internet access
- **Consequence:** "Major" — compromise could enable pivot toward basic process control zone, though not directly safety-critical
- **Resulting rating:** High — prioritized for compensating controls (network isolation, enhanced monitoring) pending replacement

### Quantitative Risk Assessment

**Key Points**

- Expresses risk in numerical, typically monetary, terms — enabling direct comparison across disparate risk scenarios and supporting cost-benefit analysis of proposed countermeasures
- Requires substantially more data: historical incident frequency, asset replacement/downtime costs, detailed vulnerability exploitability metrics, and defensible consequence valuation — data that is frequently scarce or difficult to obtain for OT-specific scenarios (industrial incidents are rarer and less publicly documented than generic IT breaches, limiting actuarial-style base rates)
- Produces outputs that are more defensible for executive/board-level risk communication and capital allocation decisions, since a dollar figure is more directly actionable for investment prioritization than an ordinal "High" rating

#### Core Quantitative Formulas

**Single Loss Expectancy (SLE)** — the expected monetary loss from a single occurrence of a risk event:

$$SLE = AssetValue \times ExposureFactor$$

Where Exposure Factor (EF) is the percentage of asset value expected to be lost in a single incident.

**Annualized Rate of Occurrence (ARO)** — the estimated frequency of the event per year.

**Annualized Loss Expectancy (ALE)** — the expected yearly monetary loss from the risk, combining severity and frequency:

$$ALE = SLE \times ARO$$

**Example**

A quantitative assessment of ransomware risk to a manufacturing line's control system:

- Asset value (production line, including downtime cost): $2,000,000 per incident-equivalent
- Exposure Factor: 40% (partial production loss and recovery costs, not full asset destruction)
- SLE = $2,000,000 × 0.40 = $800,000
- ARO: 0.25 (estimated once every 4 years, based on sector threat intelligence)
- ALE = $800,000 × 0.25 = **$200,000 per year**

This figure can then be directly compared against the annualized cost of a proposed countermeasure (e.g., a network segmentation project costing $150,000/year amortized) to support a cost-benefit-justified investment decision.

### Comparing the Two Approaches

| Dimension | Qualitative | Quantitative |
| --- | --- | --- |
| Output format | Ordinal categories (Low/Medium/High) | Numerical/monetary values |
| Data requirements | Low — expert judgment sufficient | High — historical data, cost figures, exploitability metrics |
| Speed | Fast, scalable across many assets | Slower, resource-intensive per assessment |
| Consistency | Prone to inter-assessor variability | More consistent given same input data |
| Executive communication | Effective for general prioritization | Effective for capital allocation, ROI justification |
| OT-specific challenge | Risk of understating safety consequence if matrix doesn't weight it appropriately | Scarce actuarial data for OT-specific incident frequency/cost |

### Semi-Quantitative Approaches

Many mature OT risk programs adopt a middle ground — assigning numerical scores to qualitative categories to enable some mathematical aggregation while avoiding the full data burden of true quantitative modeling:

```mermaid
flowchart TD
    Q["Qualitative Category (svg_diagram)<br/>e.g., 'Major' consequence"]
    N["Assigned Numeric Score<br/>e.g., 4 (on 1-5 scale)"]
    CALC["Composite Risk Score<br/>Likelihood Score x Consequence Score"]

    Q --> N --> CALC
```

**Example**

A common semi-quantitative pattern assigns numeric weights to consequence categories reflecting OT priority (safety weighted more heavily than financial):

| Consequence Category | Weight |
| --- | --- |
| Safety/environmental impact | 5 |
| Operational/production impact | 3 |
| Financial impact | 2 |
| Reputational impact | 1 |

A composite score aggregating weighted consequence categories against a likelihood score allows relative prioritization across many assets without requiring full monetary ALE calculation for each.

### OT-Specific Considerations for Both Approaches

**Key Points**

- **Consequence dimensions unique to OT** — safety (injury/fatality risk), environmental (release, contamination), and operational (process disruption, product quality) consequences often dominate over the confidentiality-oriented consequences that traditional IT risk models emphasize; risk methodologies that default to generic IT-style CIA-weighted consequence scoring will systematically understate OT risk
- **Consequence-driven vs. threat-driven framing** — some OT risk methodologies (reflecting the general industry shift toward Consequence-driven Cyber-informed Engineering) intentionally begin from "what is the worst physical consequence possible" rather than starting from likelihood of a specific threat actor, since consequence is often more stable and knowable than the evolving threat landscape
- **Cascading/dependency risk** — OT risk assessment must often account for cascading consequences across interconnected physical processes (e.g., a compromised safety interlock enabling a downstream equipment failure), which is harder to model quantitatively than isolated IT asset loss

### Selecting an Approach in Practice

**Output**

A practical tiered application commonly used across a risk assessment program:

| Assessment Scope | Recommended Approach |
| --- | --- |
| Broad initial screening across all assets/zones | Qualitative — fast triage to identify priority areas |
| Zone/conduit SL-Target determination (IEC 62443-3-2) | Semi-quantitative or qualitative, consequence-weighted |
| High-consequence safety system risk decisions | Quantitative where data supports it, or detailed qualitative with SME/safety-engineering involvement |
| Capital investment justification (e.g., segmentation project ROI) | Quantitative — ALE/cost-benefit comparison |
| Regulatory reporting (e.g., NERC CIP risk-based categorization) | Follows the specific methodology mandated by the regulation, often qualitative/criteria-based |

### Relationship to Standards and Frameworks

- **IEC 62443-2-1/3-2:** requires risk analysis but does not itself mandate a specific qualitative or quantitative methodology — organizations select an approach appropriate to their risk tolerance and data maturity, documented within the CSMS
- **ISO/IEC 27005:** provides general information-security risk assessment methodology (supporting both qualitative and quantitative approaches) frequently referenced or adapted for the OT-specific risk analysis required under ISO/IEC 27001 alignment efforts
- **NIST SP 800-30:** a widely referenced U.S. government risk assessment methodology supporting qualitative, semi-quantitative, and quantitative approaches, often used as a starting template for OT risk programs

### Conclusion

Qualitative and quantitative risk assessment serve complementary rather than competing purposes in OT cybersecurity: qualitative methods provide the speed and broad coverage needed to triage risk across large, heterogeneous industrial environments, while quantitative methods provide the analytical rigor needed to justify significant capital investment and communicate risk in terms directly meaningful to financial decision-makers. Effective OT risk programs typically apply qualitative or semi-quantitative screening broadly, reserving full quantitative analysis for high-consequence decisions where sufficient data exists to support it, while ensuring both approaches explicitly weight safety and operational consequence dimensions that generic IT-oriented risk models often underrepresent.

**Related Topics**

- IEC 62443-3-2 Risk Assessment Methodology and Zone/Conduit Derivation
- Consequence-Driven Cyber-Informed Engineering (CCE)
- Single Loss Expectancy, ARO, and ALE Calculation in Practice
- ISO/IEC 27005 Risk Assessment Methodology Applied to OT
- NIST SP 800-30 Risk Assessment Guide
- Cascading Consequence Modeling for Interconnected Physical Processes
- Cost-Benefit Analysis for OT Security Countermeasure Investment