## Responsible Mining Standards and Assurance Schemes


### Definitions and Purpose

Responsible mining standards and assurance schemes are voluntary or regulatory frameworks that define, audit, and certify environmental, social, and governance (ESG) performance across mineral supply chains. They serve two distinct functions that are often conflated: **standards** define the substantive requirements a site or supply chain must meet (e.g., water management thresholds, labor practices, community consent processes), while **assurance schemes** provide the audit, verification, and chain-of-custody mechanisms that generate a credible claim of compliance with a standard. A standard without independent assurance is effectively self-certification, which materially weakens its evidentiary value to downstream buyers and regulators.

### Landscape of Major Standards and Schemes

```mermaid
flowchart TD
    A[Responsible Mining Frameworks] --> B[Site-Level Performance Standards]
    A --> C[Chain-of-Custody / Traceability Schemes]
    A --> D[Conflict Mineral Regulatory Frameworks]
    A --> E[Industry Association Codes]
    B --> B1[IRMA: Initiative for Responsible Mining Assurance]
    B --> B2[ICMM: International Council on Mining and Metals]
    C --> C1[RMI: Responsible Minerals Initiative / CMRT]
    C --> C2[LBMA Responsible Sourcing Program]
    C --> C3[RJC: Responsible Jewellery Council]
    D --> D1[OECD Due Diligence Guidance]
    D --> D2[Dodd-Frank Section 1502 / EU Conflict Minerals Regulation]
    E --> E1[Copper Mark]
    E --> E2[Aluminium Stewardship Initiative ASI]
    E --> E3[World Gold Council Responsible Gold Mining Principles]
```

**Key Points**

- No single scheme covers all minerals, all supply chain tiers, and all geographies; most companies must layer multiple schemes to cover their actual material portfolio.
- Site-level standards (e.g., IRMA) audit a specific mine against detailed performance criteria, while chain-of-custody schemes (e.g., RMI's smelter/refiner audit program) focus on tracing material flow and verifying sourcing, not on-site environmental performance per se.

### The OECD Due Diligence Framework

The OECD Due Diligence Guidance for Responsible Supply Chains of Minerals from Conflict-Affected and High-Risk Areas is the foundational reference framework that most subsequent industry schemes explicitly map to or derive from. It defines a five-step process:

1. **Establish strong company management systems**: policies, internal traceability systems, grievance mechanisms.
2. **Identify and assess risk** in the supply chain, informed by on-the-ground context in the sourcing area.
3. **Design and implement a strategy to respond to identified risks**, including risk mitigation or supplier disengagement.
4. **Carry out independent third-party audits** of smelter/refiner due diligence practices.
5. **Report annually** on supply chain due diligence.

**Key Points**

- The OECD framework is risk-based rather than prescriptive: it does not mandate specific outcomes but requires a documented, auditable process for identifying and responding to risk.
- This framework underpins regulatory instruments including the US Dodd-Frank Act Section 1502 (conflict minerals disclosure for tin, tantalum, tungsten, and gold — collectively "3TG") and the EU Conflict Minerals Regulation, both of which reference OECD-aligned due diligence as the compliance benchmark.

### Chain-of-Custody Models

Traceability schemes generally implement one of several chain-of-custody models, each with different cost and assurance trade-offs:

| Model | Mechanism | Assurance Level | Typical Use |
| --- | --- | --- | --- |
| Identity preserved | Physical material never mixed with other sources | Highest | High-value, low-volume (e.g., certified conflict-free gold bars) |
| Segregated | Certified and non-certified material kept physically separate but may be mixed within the certified pool | High | Certified cobalt/copper streams |
| Mass balance | Certified and non-certified material physically mixed; certification tracked via accounting/allocation | Moderate | Common in smelting/refining stages of base and battery metals |
| Book and claim | Certificates traded independently of physical material flow | Lowest physical linkage, administratively simplest | Emerging in some battery-material and renewable-energy-linked claims |

**Key Points**

- Mass balance is the dominant practical model at the smelter/refiner tier for base and battery metals because physically segregating certified from non-certified ore/concentrate at that scale is often not cost-viable.
- Book-and-claim systems generate the most controversy among assurance-scheme critics, since a certified claim can be made about material that never physically passed through the certified facility a given buyer sourced from. [Inference: acceptance of book-and-claim models is evolving and contested across different mineral and buyer contexts]

### Major Scheme Profiles

**IRMA (Initiative for Responsible Mining Assurance)**

- An independent, multi-stakeholder-governed (not industry-controlled) standard covering a comprehensive set of environmental and social criteria at the individual mine-site level, including business integrity, social performance, and environmental responsibility.
- Notable for having a public, detailed audit report requirement, giving downstream buyers and civil society direct visibility into site-level audit findings rather than a pass/fail certification alone.

**RMI (Responsible Minerals Initiative) and the CMRT/EMRT**

- Operates the Conflict Minerals Reporting Template (CMRT) and Extended Minerals Reporting Template (EMRT), standardized data-collection instruments used by downstream manufacturers (particularly electronics OEMs) to request smelter/refiner sourcing disclosure up their supply chain.
- Runs the Responsible Minerals Assurance Process (RMAP), which audits smelters and refiners directly, functioning as a chokepoint-level verification approach: rather than auditing every mine, it audits the midstream processing facilities through which nearly all material of a given mineral must pass.

**ICMM (International Council on Mining and Metals)**

- An industry association of major mining companies with a set of Mining Principles that member companies commit to; distinguished from IRMA by being member-driven rather than independently governed, which affects how third parties weigh its assurance value relative to fully independent schemes.

**Copper Mark and Aluminium Stewardship Initiative (ASI)**

- Metal-specific assurance schemes that emerged to fill gaps left by conflict-mineral-focused frameworks (historically centered on 3TG and gold), extending due-diligence-style assurance to base metals increasingly implicated in battery and electrification supply chains.

### Chokepoint-Based Auditing Strategy

**Key Points**

- A recurring structural pattern across schemes (RMI's smelter audits, similar approaches for cobalt refining) is targeting the midstream processing tier rather than the upstream mine tier, because processing facilities represent a natural aggregation chokepoint through which material from many mines must pass.
- This approach trades comprehensiveness (it does not directly verify conditions at every individual mine) for tractability (auditing a few hundred smelters/refiners globally is operationally feasible in a way that auditing tens of thousands of mine sites, including artisanal and small-scale sites, is not).
- Artisanal and small-scale mining (ASM), particularly relevant for cobalt and gold, is the segment most poorly covered by chokepoint-based auditing, since ASM material can enter formal supply chains at various points and blend with formally-audited material before reaching the processing chokepoint.

### Regulatory Landscape

**Key Points**

- The EU Conflict Minerals Regulation (in force since 2021) imposes mandatory due diligence obligations on EU importers of 3TG above certain volume thresholds, referencing OECD guidance as the compliance standard.
- The EU Corporate Sustainability Due Diligence Directive (CSDDD) extends due diligence obligations beyond conflict minerals to a broader set of human rights and environmental impacts across value chains for large companies operating in the EU, representing a shift from mineral-specific to enterprise-wide due diligence obligation. [Unverified: implementation timelines and scope thresholds for CSDDD have been subject to ongoing legislative negotiation; verify current status against current EU official sources for time-sensitive compliance decisions]
- US Dodd-Frank Section 1502 requires SEC-reporting companies to disclose whether their products contain 3TG sourced from the Democratic Republic of Congo or adjoining countries and to conduct related due diligence, though enforcement posture has varied over different periods.

### Worked Example: Downstream OEM Compliance Workflow

**Example**

An electronics OEM sourcing tantalum capacitors requires its component suppliers to complete the CMRT, which requests disclosure of the specific smelters used in the supply chain. The OEM cross-references disclosed smelter names against RMI's published list of RMAP-conformant facilities. Smelters not on the conformant list trigger a supplier engagement process (requesting the supplier switch sourcing, or requesting the smelter undergo RMAP audit) rather than an immediate business relationship termination, reflecting the OECD five-step framework's emphasis on risk response and engagement over blanket exclusion.

### Limitations and Critiques

**Key Points**

- Audit frequency and depth vary significantly across schemes; a passed audit represents a point-in-time assessment and does not guarantee continuous compliance between audit cycles.
- Self-reported data (as in CMRT submissions) is a foundational input to many schemes, and data quality is dependent on supplier good-faith disclosure and internal traceability system maturity, which varies considerably by supplier size and sophistication.
- Overlapping and non-interoperable schemes (a mine site or smelter potentially needing separate audits for multiple standards to satisfy different buyers) create a recognized industry cost burden, motivating ongoing efforts toward scheme harmonization and mutual recognition agreements.

**Next Steps**

- Conflict Minerals Reporting Template (CMRT) Data Structure and Submission Workflow
- Artisanal and Small-Scale Mining (ASM) Formalization Challenges
- EU Corporate Sustainability Due Diligence Directive (CSDDD) Scope and Timeline
- Mass Balance vs. Segregated Chain-of-Custody Cost-Benefit Analysis
- Cobalt Supply Chain Due Diligence in the Democratic Republic of Congo
- Copper Mark and Battery Metal Assurance Scheme Development