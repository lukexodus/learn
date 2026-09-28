## Export Controls on Advanced Technology


### Definition and Scope

**Export controls** on advanced technology are government-imposed legal restrictions on the transfer of specific goods, software, or technology to particular destinations, end users, or end uses, administered in the U.S. context primarily by the **Bureau of Industry and Security (BIS)** under the Commerce Department, acting through the **Export Administration Regulations (EAR)**. In the semiconductor and electronics domain, these controls specifically target **dual-use technologies** — items with legitimate commercial application but also potential military or strategic utility — restricting their flow to recipients considered national-security or foreign-policy risks.

This topic sits as the regulatory capstone layered atop nearly every other structural risk documented throughout this chapter: the equipment, materials, and gases tier; the geographic concentration of advanced-node manufacturing; and the rare earth and critical material dependencies all become direct targets and instruments of export control policy, meaning this topic functions less as an independent risk category and more as a **cross-cutting policy layer** that can reshape access to every other tier examined in this chapter.

### Core Regulatory Mechanisms

```mermaid
flowchart TD
    BIS[Bureau of Industry and Security] --> EL[Entity List:<br/>Named restricted recipients]
    BIS --> FDPR[Foreign Direct Product Rule:<br/>Extraterritorial reach]
    BIS --> LIC[License Review:<br/>Performance-threshold-based]
    EL -->|Licensing required for named entities| MFG[Chip Manufacturers/Equipment Suppliers]
    FDPR -->|Reaches foreign-made products using US technology| MFG
    LIC -->|Threshold-based restriction| MFG
    MFG -.->|Compliance burden flows down| SUP[Sub-Tier Suppliers/Distributors]
```

**The Entity List** identifies specific organizations — companies, research institutions, government bodies — believed to be involved, or posing a risk of becoming involved, in activities contrary to U.S. national security or foreign policy interests. Once added, these named entities, and companies conducting business with them, become subject to licensing requirements and supplemental regulatory obligations, effectively creating a formal roster of restricted trading partners that suppliers throughout the tiered structure must screen against before completing transactions.

**The Foreign Direct Product Rule (FDPR)** extends U.S. export control jurisdiction extraterritorially to foreign-produced items that were made using U.S.-origin technology, software, or equipment, even when the final product itself is manufactured entirely outside the United States. This mechanism directly targets the geographic concentration dynamics documented elsewhere in this chapter, since it allows control over semiconductor equipment and chips manufactured by non-U.S. companies if U.S. technology was used anywhere in their production process — a deliberately broad reach designed to prevent circumvention through offshore manufacturing alone.

**Performance-threshold-based licensing** restricts specific categories of advanced computing chips based on measurable technical specifications rather than named products, using metrics such as Total Processing Performance (measured in operations per second for AI workloads), performance density, interconnect bandwidth, and high-bandwidth memory configuration thresholds. These thresholds are periodically updated based on technological advancement curves, meaning the regulatory boundary is a moving target that tracks the pace of chip performance improvement rather than a fixed, permanent specification. [Unverified: specific threshold values change through periodic regulatory updates and should be verified against current Federal Register publications for any compliance-critical application.]

### Evolution of the Control Regime

The current export control framework has developed through a sequence of escalating rule updates rather than a single comprehensive action:

- **October 2022**: Initial controls on advanced computing chips and semiconductor manufacturing equipment destined for China took effect, establishing the foundational framework subsequent rules have built upon.
- **October 2023**: Expanded controls on advanced AI chips and equipment, adding a new notification mechanism and additional entities to the Entity List for involvement in advanced computing chip development.
- **December 2024/January 2025**: A substantial expansion added 24 new equipment categories and 3 software tool categories to controlled status, extended controls to high-bandwidth memory (HBM) products under the Foreign Direct Product Rule given their essential role in AI servers, and added 140 entities and 14 modifications to the Entity List, including PRC semiconductor fabs, tool manufacturers, and investment companies supporting China's advanced chip development goals. This update also enhanced controls on design software categories including Electronic Computer Aided Design (ECAD) and Technology Computer Aided Design (TCAD) tools, and clarified that controls extend to software keys used to access otherwise-restricted hardware or software — closing a potential technical circumvention path.
- **January 2025**: A separate rule established an "AI Diffusion" framework creating expanded export licensing requirements for advanced computing integrated circuits and, notably, certain closed AI model weights — extending control scope beyond physical hardware into software/model artifacts themselves.
- **May 2025 and subsequent 2026 developments**: The prior AI diffusion rule was reported rescinded with a replacement rule foreshadowed, and by January 2026, some reporting indicates mid-tier chips were moved from a presumption of denial toward more permissive licensing treatment for certain products, illustrating that the regime continues to evolve in both restrictive and liberalizing directions depending on the specific product category and prevailing policy priorities. [Unverified: the precise current state of the AI diffusion framework and mid-tier chip licensing policy remains an actively developing area; verify against current BIS publications for compliance-critical determinations.]

### Compliance Burden and Flow-Down Through the Tiered Structure

Because export controls attach legal liability not only to the entity making the initial restricted transfer but potentially to downstream parties who knowingly facilitate a restricted transaction, compliance obligations propagate through the tiered supply chain in a manner structurally similar to the cybersecurity and quality flow-down mechanisms documented elsewhere in this domain:

**Entity List screening** requires organizations throughout the supply chain — not just direct exporters — to screen counterparties against the current Entity List before completing transactions, since doing business with a listed entity can itself trigger licensing obligations or violations regardless of the screening party's own primary business location.

**Foundry due diligence obligations** have been specifically strengthened to address diversion risk — the concern that chips or technology licensed for one legitimate end use or customer could be redirected to a restricted end user through intermediate parties, requiring foundries and equipment suppliers to implement enhanced verification of true end-use and end-user identity rather than relying solely on the immediate contractual counterparty's representations.

**Equipment and software supplier exposure** extends control obligations deep into the equipment, materials, gases, and chemicals tier documented earlier in this chapter, since semiconductor manufacturing equipment itself — not just finished chips — falls within controlled categories, meaning equipment suppliers face their own independent compliance obligations layered on top of, and sometimes more restrictive than, the obligations facing their chip-manufacturing customers.

### Supply Chain Restructuring Effects

**Manufacturing footprint diversification.** Equipment and materials suppliers have been reported increasing non-U.S.-origin manufacturing and component sourcing as a strategy to reduce Foreign Direct Product Rule exposure, illustrating how export control policy can directly reshape sourcing and manufacturing location decisions independent of ordinary commercial cost or capability considerations — a distinct driver of supply chain restructuring separate from, though sometimes overlapping with, the natural-disaster and capacity-concentration risk mitigation motivations documented under geographic concentration.

**Accelerated indigenous capability development.** Export control pressure has been cited as accelerating affected countries' investment in domestic semiconductor design and manufacturing capability, aiming to reduce dependency on controlled foreign technology — an outcome that, if realized over time, could itself reshape the geographic concentration patterns documented elsewhere in this chapter, though the pace and ultimate success of such indigenous capability development remains a matter of ongoing assessment rather than settled fact.

**Reciprocal and retaliatory control regimes.** As documented under rare earth and critical material dependencies, export control dynamics are not unidirectional — countries subject to technology export restrictions have themselves imposed reciprocal controls on materials and technologies where they hold comparative supply chain leverage, creating a broader pattern of mutual supply chain weaponization extending well beyond semiconductors alone into the critical materials layer underlying chip manufacturing.

### Structural Risk for Program and Supply Chain Managers

$$\text{Compliance Exposure} = f(\text{Product Classification}) \times f(\text{Counterparty Screening}) \times f(\text{Manufacturing Origin Chain})$$

Export control compliance exposure is not a single determination made once, but an ongoing function of three continuously shifting variables: which technical category a given product or component falls into (subject to periodic threshold updates), whether any counterparty anywhere in the transaction chain has since been added to a restricted list, and where in the geographically complex, multi-tier manufacturing chain the product's inputs actually originated — meaning static, one-time compliance assessments become stale as any of these three variables changes, requiring continuous rather than point-in-time monitoring.

### Common Design Errors in Export Control Risk Management

- Treating export control compliance as a one-time classification exercise rather than an ongoing monitoring obligation given periodic threshold updates and Entity List additions
- Failing to extend counterparty screening deep enough into the tiered supply chain, missing restricted-entity exposure introduced through sub-tier suppliers or distributors rather than only direct customers
- Underestimating Foreign Direct Product Rule exposure for products manufactured entirely outside the country of origin whose technology was still used somewhere in the production chain
- Assuming a currently permissive licensing posture for a given product category will remain stable, rather than monitoring for the kind of periodic threshold and policy revision documented throughout this control regime's evolution
- Neglecting to coordinate export control compliance monitoring with the broader supply chain risk functions tracking geographic concentration, critical material dependency, and allocation dynamics, despite these areas being deeply structurally interconnected

**Related Topics:**

- Foreign Direct Product Rule Extraterritorial Application
- Entity List Screening and Diversion Risk Due Diligence
- Rare Earth and Critical Material Upstream Dependencies
- Geographic Concentration and Advanced Node Dependence
- Defense Industrial Base Cybersecurity Requirements