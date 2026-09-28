## Energy Efficiency and Renewable Sourcing


### Overview

Energy Efficiency and Renewable Sourcing address the operational-phase energy dimension of Total Cost of Ownership (TCO) and Make-or-Buy analysis — how much energy an asset or service consumes to deliver its function, and how that energy's carbon intensity varies depending on its generation source. These two factors compound: reducing energy consumption lowers the base cost and impact, while shifting to renewable sourcing lowers the emissions intensity per unit of energy still consumed, and both feed directly into the environmental and carbon-adjusted TCO terms developed elsewhere in this chapter.

### Core Concepts

**Energy Efficiency**

The ratio of useful output delivered per unit of energy input. Improving efficiency reduces the energy quantity term ($A_i$ in emissions and cost formulas) independent of the energy source's carbon intensity.

**Renewable Sourcing**

The proportion of consumed energy derived from renewable generation (solar, wind, hydro, geothermal) versus fossil-fuel-based generation. Improving renewable sourcing reduces the emissions factor ($EF_i$) applied to a given quantity of energy consumed, independent of efficiency.

**Grid Carbon Intensity**

A measure (typically in g $CO_2e$/kWh) of the average emissions associated with electricity drawn from a given grid, varying substantially by region and time of day based on the generation mix feeding that grid. This is the default emissions factor applied to Scope 2 emissions unless the organization has direct renewable procurement (see below).

### Key Metrics

**Power Usage Effectiveness (PUE)**

- The standard metric for data center energy efficiency, defined as:

$$PUE = \frac{Total\ Facility\ Energy}{IT\ Equipment\ Energy}$$

A PUE of 1.0 represents a theoretical ideal where all facility energy goes directly to IT equipment with zero overhead (cooling, lighting, power conversion losses). Industry-leading hyperscale data centers report PUE values approaching 1.1–1.2, while older or less efficient facilities can exceed 2.0. PUE is directly relevant to comparing on-premises ("Make") infrastructure against cloud vendor ("Buy") infrastructure, since it quantifies the overhead efficiency gap between the two.

**Renewable Energy Percentage / Coverage**

- The proportion of an organization's or facility's total electricity consumption matched by renewable generation, typically reported as an annual average. Distinguishing between different procurement mechanisms (below) matters because "100% renewable" claims vary substantially in rigor.

### Renewable Energy Procurement Mechanisms

**Renewable Energy Certificates (RECs) / Guarantees of Origin (GOs)**

- Tradable certificates representing proof that one unit of renewable electricity was generated and fed into the grid somewhere, purchased separately from the organization's actual physical electricity supply. Lowest-rigor mechanism for claiming renewable sourcing, since the certificate does not guarantee the organization's actual consumed electricity was renewable at the time of use.

**Power Purchase Agreements (PPAs)**

- Long-term contracts directly with a renewable generator, often financing new renewable capacity (additionality). Considered a stronger claim than unbundled RECs because it creates direct demand for new renewable generation rather than merely purchasing existing certificates.

**On-Site Generation**

- Direct on-site renewable generation (e.g., rooftop solar), providing the highest-confidence claim since consumption and generation are physically co-located, though typically only covers a partial share of total energy needs.

**24/7 Carbon-Free Energy (Hourly Matching)**

- An emerging, higher-rigor standard requiring renewable generation to match consumption on an hourly basis within the same grid region, rather than annual net matching — addresses the limitation that annual-average renewable claims can mask periods where an organization is drawing high-carbon-intensity grid power despite an annual "100% renewable" claim.

[Inference: Vendor marketing claims of "100% renewable" or "carbon neutral" data centers most commonly rely on annual REC or PPA matching rather than 24/7 hourly matching, meaning the actual hourly carbon intensity of a given workload can differ meaningfully from the headline claim; this distinction is often not surfaced in standard vendor sustainability marketing and may require direct inquiry to clarify.]

### Efficiency and Sourcing Decision Flow for Make-or-Buy

```mermaid
flowchart TD
    A[Make Alternative: On-Premises Infrastructure] --> B[Measure/Estimate PUE]
    C[Buy Alternative: Cloud/Vendor Infrastructure] --> D[Obtain Vendor PUE Disclosure]
    B --> E[Determine Energy Consumption per Functional Unit]
    D --> E
    E --> F[Identify Applicable Grid/Renewable Mix]
    F --> G{Renewable Procurement Mechanism}
    G --> H[Unbundled RECs - Lower Rigor]
    G --> I[PPA - Higher Rigor]
    G --> J[24/7 Hourly Matching - Highest Rigor]
    H --> K[Apply Corresponding Emissions Factor]
    I --> K
    J --> K
    K --> L[Feed into Carbon-Adjusted TCO]
```

### Integration into Cost and Emissions Models

$$E_{energy} = \frac{Q_{output}}{Efficiency} \cdot EF_{grid} \cdot (1 - R_{renewable})$$

Where $Q_{output}$ is the functional output delivered (e.g., documents processed, transactions completed), $Efficiency$ captures the energy-per-unit-output relationship (with PUE as a facility-level multiplier for data center contexts), $EF_{grid}$ is the grid carbon intensity, and $R_{renewable}$ is the effective renewable coverage ratio, weighted by the rigor of its procurement mechanism. This emissions estimate then feeds into the carbon pricing and Life Cycle Assessment integration formulas developed elsewhere in this chapter.

### Key Points

- **Efficiency and renewable sourcing are independent levers** that both reduce the same emissions outcome through different mechanisms; a Make-or-Buy comparison should assess both separately rather than treating "green" as a single undifferentiated attribute, since a highly efficient facility on a high-carbon-intensity grid can outperform an inefficient facility claiming 100% renewable sourcing via low-rigor RECs.
- **PUE disclosure asymmetry** is a common practical constraint: on-premises ("Make") PUE can typically be measured directly, while cloud vendor ("Buy") PUE is disclosed voluntarily and varies in transparency and audit rigor across providers.
- The **rigor hierarchy of renewable procurement mechanisms** (RECs < PPAs < on-site generation < 24/7 hourly matching) should inform how much weight a vendor's renewable energy claim receives in a Make-or-Buy sustainability comparison — a headline percentage alone is insufficient without knowing the underlying mechanism.
- Grid carbon intensity varies geographically and temporally; a Make alternative located in a low-carbon-intensity grid region may outperform a Buy alternative in a higher-carbon-intensity region even without any renewable procurement, making location a material factor independent of sourcing strategy.
- Energy efficiency improvements often carry direct financial TCO benefits (lower utility costs) independent of any sustainability objective, meaning efficiency-focused Make-or-Buy criteria frequently align with, rather than trade off against, conventional cost minimization — unlike some other sustainability criteria that may carry a cost premium.

### Example

An organization comparing on-premises server infrastructure ("Make") against a cloud hosting vendor ("Buy") for its document management system finds that its own data center operates at a PUE of 1.8 on a grid with moderate carbon intensity, while the cloud vendor discloses a PUE of 1.15 and claims 90% renewable energy coverage. Investigating further, the organization determines the vendor's renewable claim is based on annual PPA matching rather than 24/7 hourly matching, meaning actual hourly carbon intensity during peak processing hours may be higher than the annual average suggests. Despite this caveat, the vendor's substantially lower PUE alone is likely to result in materially lower energy-related emissions and cost per functional unit compared to the Make alternative, illustrating how efficiency gains can dominate the comparison even when renewable sourcing claims require qualification.

### Related Topics

- Data Center Power Usage Effectiveness (PUE) Benchmarking
- Renewable Energy Certificates, PPAs, and 24/7 Carbon-Free Energy Standards
- Grid Carbon Intensity Data Sources and Regional Variation
- Supply Chain Emissions Accounting (Scope 2 Methodology)
- Carbon Pricing and Internal Carbon Prices