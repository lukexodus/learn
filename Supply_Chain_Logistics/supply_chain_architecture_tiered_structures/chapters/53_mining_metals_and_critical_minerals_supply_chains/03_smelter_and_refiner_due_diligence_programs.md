## Smelter and Refiner Due Diligence Programs


### Overview

Smelter and refiner due diligence programs are formal frameworks requiring companies purchasing metals or minerals to verify that the smelters and refiners in their supply chain are not sourcing material linked to armed conflict, human rights abuses, or other high-risk conduct. These programs sit at a specific structural chokepoint in the mining value chain — the refining tier, already established as the point of maximum geographic concentration — making smelters and refiners a natural and practical control point for supply chain-wide due diligence verification, since a relatively small number of these facilities aggregate material from a much larger and more fragmented number of upstream mine sites.

### Regulatory and Standards Foundation

**OECD Due Diligence Guidance**

The **OECD Due Diligence Guidance for Responsible Supply Chains of Minerals from Conflict-Affected and High-Risk Areas** provides the internationally referenced due diligence framework underlying most current industry and regulatory programs, establishing a five-step framework: establishing strong company management systems, identifying and assessing supply chain risk, designing and implementing a risk mitigation strategy, conducting independent third-party audits, and publicly reporting on due diligence efforts. [Confirmed]

**Regulatory Implementations**

Various jurisdictions have implemented due diligence obligations referencing or building on the OECD framework, historically including conflict minerals disclosure requirements in the United States (originating from Section 1502 of the Dodd-Frank Act, focused originally on tin, tantalum, tungsten, and gold — the "3TG" minerals) and, more recently, broader supply chain due diligence regulation in the European Union. [Confirmed] **[Inference]** The current status, scope, and enforcement posture of these specific regulatory frameworks are subject to ongoing legislative and administrative change; current applicable requirements should be verified against current, authoritative regulatory text rather than assumed from general historical characterization, particularly given the potential for amendment or repeal of specific provisions over time.

### Smelter/Refiner-Level Due Diligence Programs

**Responsible Minerals Assurance Process (RMAP)**

An industry-run audit program (administered by the Responsible Minerals Initiative) under which smelters and refiners undergo independent third-party audits against defined sourcing criteria, with compliant facilities added to a published list that downstream purchasers can reference to verify their supply chain includes only audited, compliant facilities. [Confirmed] **[Inference]** Specific current audit criteria, scope (which minerals are covered), and the current compliant facility list are maintained and updated by the administering body; current details should be verified against the current, authoritative program documentation rather than relied upon from general description.

**Extended Mineral Scope Beyond 3TG**

While early due diligence program focus centered on tin, tantalum, tungsten, and gold, industry and regulatory attention has extended to cobalt (given the human rights due diligence concerns already noted in the context of battery mineral supply from the Democratic Republic of Congo) and, in some frameworks, additional minerals. [Confirmed]

### Due Diligence Program Structure

```mermaid
flowchart TD
    MINE["Upstream Mine Sites<br/>(Numerous, Fragmented)"]
    SMELTER["Smelter/Refiner<br/>(Concentration Chokepoint)"]
    AUDIT["Independent Third-Party<br/>Audit (e.g., RMAP)"]
    LIST["Published Compliant<br/>Facility List"]
    PURCHASER["Downstream Purchaser<br/>(Component/Product Manufacturer)"]
    REPORT["Public Due Diligence<br/>Reporting"]
    REGULATOR["Regulatory Compliance<br/>Verification"]

    MINE --> SMELTER
    SMELTER --> AUDIT --> LIST
    LIST --> PURCHASER
    PURCHASER --> REPORT --> REGULATOR
    PURCHASER -.->|Sourcing decision informed by| LIST
```



```
### Key Points

- **The smelter/refiner chokepoint strategy directly leverages the concentration pattern already established structurally**: Because refining and smelting capacity is markedly more concentrated than the numerous, geographically dispersed mine sites feeding into it, auditing and monitoring at the smelter/refiner tier allows due diligence programs to achieve much broader upstream supply chain coverage per unit of audit effort than would be possible auditing individual mines directly — a practical design choice that turns the refining concentration risk discussed elsewhere into a due diligence efficiency advantage. [Confirmed]
- **Due diligence obligation falls on downstream purchasers, not directly on the smelters/refiners themselves in most frameworks**: Most current regulatory and industry frameworks place the affirmative due diligence obligation on the company sourcing and using the mineral/metal (e.g., an electronics or automotive manufacturer), who must then, in turn, verify their suppliers' sourcing back through the smelter/refiner tier — meaning smelter/refiner audit compliance functions as a tool that downstream purchasers rely upon to fulfill their own due diligence obligation, rather than the smelters/refiners themselves being the primary regulatory target. [Inference] This general allocation of obligation reflects the structure of the OECD framework and most derivative regulations, though specific regulatory frameworks may allocate obligations somewhat differently; current specific obligation allocation should be verified against the applicable regulatory text.
- **Traceability challenges increase substantially for byproduct and co-mingled minerals**: Given that cobalt is frequently produced as a byproduct of copper/nickel mining (established in the battery mineral concentration discussion) and often processed through facilities handling material from multiple, sometimes co-mingled, source mines, tracing cobalt back to a specific mine of origin can be technically more difficult than for a mineral extracted and processed through more segregated single-commodity supply chains — adding a layer of due diligence complexity specific to byproduct-sourced minerals beyond the general smelter/refiner audit approach. [Inference] The specific degree of this traceability difficulty and current industry solutions/workarounds is a technical and evolving area that should be assessed against current responsible sourcing industry reporting.
- **Due diligence program effectiveness and coverage remain genuinely debated rather than uniformly established**: [Inference] Policy and civil society analysis has raised ongoing questions about the actual on-the-ground effectiveness of smelter/refiner-level due diligence programs in fully preventing conflict-linked or human-rights-abusive sourcing, given documented challenges including audit scope limitations, potential for non-compliant material to be laundered through compliant facilities, and the inherent difficulty of verifying claims deep in complex, multi-tier supply chains — this is a matter of ongoing debate and evaluation rather than a settled, uniformly positive assessment, and should be treated as such rather than asserted as either fully effective or fully ineffective.
- **Digital traceability technology is being explored as a complement to audit-based due diligence**: Some industry initiatives have explored blockchain or other digital ledger technologies to strengthen chain-of-custody documentation from mine to smelter to downstream purchaser, conceptually related to the digital traceability infrastructure challenges already identified in the battery passport discussion, though applied here specifically to conflict-mineral and responsible-sourcing due diligence rather than to carbon footprint or recycled content disclosure. [Unverified] The current scale, adoption, and demonstrated effectiveness of such digital traceability initiatives specifically for smelter/refiner due diligence is an evolving and not yet fully established area that should be verified against current industry reporting.

### Due Diligence Program Comparison

| Program/Framework | Primary Mineral Scope | Mechanism | Obligation Holder |
|---|---|---|---|
| OECD Due Diligence Guidance | General framework, broadly applicable | Five-step risk management framework | Company sourcing minerals (guidance, not binding law itself) |
| US Dodd-Frank Section 1502 (historical) | Tin, Tantalum, Tungsten, Gold (3TG) | Disclosure requirement for certain public companies | Publicly traded companies using 3TG |
| RMAP (Responsible Minerals Initiative) | 3TG, extended to cobalt and others | Independent third-party smelter/refiner audit | Smelters/refiners (audited); referenced by downstream purchasers |
| EU Supply Chain Due Diligence Regulation | Varies by specific regulation; broader scope in some frameworks | Mandatory due diligence and reporting obligation | Companies meeting applicable scope criteria |

**[Inference]** Specific current scope, applicability thresholds, and enforcement status of each listed framework are detailed and subject to ongoing legislative/regulatory change; this comparison should be treated as a general orientation rather than a current compliance reference, and current applicable requirements should be verified against authoritative, current regulatory and program text.

### Example: Downstream Manufacturer Due Diligence Process (Illustrative)

1. An electronics or automotive manufacturer sourcing tantalum capacitors (or cobalt-containing battery materials) establishes an internal due diligence management system consistent with the **OECD five-step framework**.
2. The manufacturer requests sourcing information from its direct component or material suppliers, asking them to identify which smelters/refiners process the relevant mineral within their supply chain.
3. The manufacturer cross-references identified smelters/refiners against a published **compliant facility list** (such as an RMAP-audited facility list) to verify those facilities have undergone independent third-party audit against responsible sourcing criteria.
4. Where a supplier's smelter/refiner is not on a compliant list, or where sourcing information is unavailable, the manufacturer conducts further risk assessment and may require supplier engagement or sourcing changes to mitigate identified risk.
5. The manufacturer publishes a due diligence report (where required by applicable regulation) documenting its due diligence process and findings, contributing to the broader regulatory compliance verification and public transparency objectives of the overall framework.

### Supply Chain Risk Characteristics

- **Audit and verification limitations create residual due diligence risk even for compliant supply chains**: Because due diligence programs rely substantially on documentary evidence, supplier attestation, and periodic (rather than continuous) third-party audits, a downstream purchaser's due diligence process can be reasonably diligent by program standards while still carrying some residual risk that all program limitations noted above have not been fully addressed — a risk profile more accurately characterized as risk mitigation than risk elimination.
- **Reputational and market access risk for non-compliance**: Beyond direct regulatory penalty, failure to conduct adequate due diligence (or association with a non-compliant smelter/refiner) carries reputational risk and, in some markets or customer relationships, direct commercial consequence (customer requirements to source only from due-diligence-compliant supply chains) — a market-access risk dynamic structurally similar to the battery passport compliance market-access risk discussed elsewhere in this domain.
- **Compliance cost burden may fall disproportionately on smaller supply chain participants**: As with the battery passport administrative burden discussion, smaller smelters/refiners or their upstream mine suppliers may face proportionally higher compliance costs relative to their scale than large, well-resourced facilities, potentially creating consolidation pressure or market access barriers for smaller-scale operations regardless of their actual underlying sourcing practices. [Inference] This is a general concern raised in policy discussion of due diligence program design rather than a precisely quantified, universally documented outcome.
- **Regulatory scope expansion risk**: As due diligence regulatory frameworks have historically expanded mineral scope over time (from initial 3TG focus toward cobalt and other minerals), companies should anticipate potential further scope expansion to additional critical minerals discussed elsewhere in this domain (lithium, nickel, rare earths), representing a forward-looking compliance planning consideration rather than a current, settled final scope. [Unverified] Whether and how quickly such scope expansion might occur for any specific mineral is a matter of ongoing regulatory development that should be tracked against current legislative and regulatory proposals rather than assumed.

### Conclusion

Smelter and refiner due diligence programs leverage the geographic and structural concentration of the refining tier — established as a general pattern across mining and metals supply chains — as a practical control point for verifying responsible sourcing across a much larger and more fragmented base of upstream mine sites, with the OECD Due Diligence Guidance framework and derivative programs like RMAP providing the primary current mechanisms. While these programs represent a meaningful institutional response to conflict-mineral and human-rights sourcing risk, their actual effectiveness in fully preventing non-compliant material from entering supply chains remains a genuinely debated question given inherent audit and verification limitations, and companies should expect continued evolution in both regulatory scope (potentially extending to additional critical minerals) and verification technology (including exploratory digital traceability approaches) as this due diligence infrastructure continues to mature.

**Related Topics**
- OECD Due Diligence Guidance Five-Step Framework Implementation
- Responsible Minerals Assurance Process (RMAP) Audit Criteria and Compliant Facility Lists
- Cobalt-Specific Due Diligence Challenges Given Byproduct Sourcing Complexity
- Blockchain and Digital Traceability Applications in Conflict Mineral Sourcing
- Regulatory Scope Expansion Trends in Critical Minerals Due Diligence Law
- Audit Limitation and Verification Gap Analysis in Responsible Sourcing Programs


```