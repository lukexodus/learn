## Human Rights and Modern Slavery Compliance


### Overview

Human Rights and Modern Slavery Compliance addresses the specific legal disclosure and due diligence obligations organizations face regarding forced labor, human trafficking, child labor, and broader human rights abuses within their operations and supply chains. While Ethical Sourcing and Supply Chain Due Diligence covers the general due diligence process across labor, environmental, and human rights risk categories, this topic focuses specifically on the modern slavery and human rights compliance regime — its distinct legal instruments, disclosure formats, and enforcement mechanisms — as a discrete legal and reputational risk category within Make-or-Buy analysis.

### Core Definitions

**Modern Slavery**

An umbrella term covering forced labor, debt bondage, human trafficking, slavery, and servitude — situations where a person cannot refuse or leave work due to threats, violence, coercion, deception, or abuse of power.

**Forced Labor**

Work performed involuntarily under threat of penalty, as defined by ILO Convention No. 29, including through debt bondage (bonded labor), where a worker's freedom is constrained by an unpayable debt to an employer or recruiter.

**Human Trafficking**

The recruitment, transport, transfer, or harboring of persons through coercion or deception for the purpose of exploitation, distinguished from forced labor by its emphasis on the trafficking process itself, though the two frequently co-occur in practice.

### Key Legal Frameworks

**UK Modern Slavery Act 2015**

- Requires commercial organizations above a defined turnover threshold operating in the UK to publish an annual Modern Slavery Statement describing the steps taken (or a statement that no steps were taken) to ensure slavery and human trafficking are not occurring in their business or supply chains. Notably a **disclosure-based** requirement rather than a substantive due diligence mandate — an organization can technically comply by disclosing that it has done little, though this carries reputational risk.

**Australian Modern Slavery Act 2018**

- Similar disclosure-based structure to the UK Act, with a lower reporting threshold and additional mandatory reporting criteria (e.g., description of the entity's structure, operations, and supply chains; risk identification; actions taken; effectiveness assessment).

**California Transparency in Supply Chains Act**

- An earlier disclosure-based law requiring covered retailers and manufacturers to disclose efforts to eradicate slavery and human trafficking from their direct supply chains, generally considered a precursor to the broader modern slavery statement regimes.

**EU Corporate Sustainability Due Diligence Directive (CSDDD)**

- As noted in Ethical Sourcing and Supply Chain Due Diligence, represents a shift from disclosure-only obligations toward substantive due diligence duties with civil liability exposure, explicitly covering human rights impacts including forced labor.

**US Trafficking Victims Protection Reauthorization Act (TVPRA) and Federal Acquisition Regulation (FAR) Human Trafficking Clauses**

- Impose direct contractual prohibitions on human trafficking-related conduct for organizations holding US federal government contracts, with certification and compliance plan requirements for contracts above defined value thresholds.

**Import-Specific Enforcement: Withhold Release Orders (WROs) and UFLPA**

- As discussed in Ethical Sourcing and Supply Chain Due Diligence, US Customs and Border Protection can block importation of goods suspected of being produced with forced labor, with the Uyghur Forced Labor Prevention Act establishing a rebuttable presumption for goods from specified regions.

### Compliance Obligation Mapping

```mermaid
flowchart TD
    A[Organization Profile] --> B{Jurisdiction/Turnover Thresholds}
    B -->|UK/Australia Threshold Met| C[Modern Slavery Statement Required]
    B -->|EU CSDDD Scope| D[Substantive Due Diligence Required]
    B -->|US Federal Contractor| E[TVPRA/FAR Compliance Plan Required]
    B -->|Importer to US| F[UFLPA/WRO Exposure Screening]
    C --> G[Annual Public Disclosure]
    D --> H[Ongoing Due Diligence + Civil Liability Exposure]
    E --> I[Contractual Certification]
    F --> J[Import Documentation & Evidentiary Burden]
    G --> K[Reputational Risk if Inadequate]
    H --> L[Legal Risk if Non-Compliant]
    I --> L
    J --> M[Financial Risk: Shipment Blockage]
```

### Distinguishing Disclosure-Based vs. Due-Diligence-Based Regimes

A key technical distinction for compliance planning is between:

- **Disclosure-based regimes** (UK/Australia Modern Slavery Acts, California Transparency Act): legally satisfied by publishing a statement meeting formal content requirements, even if the substantive actions described are limited — compliance risk here is primarily reputational and market-driven (investor, customer, and public scrutiny of statement quality) rather than directly punitive.
- **Due-diligence-based regimes** (EU CSDDD, and increasingly proposed legislation in other jurisdictions): impose a substantive obligation to actually identify, prevent, and remediate risk, with civil liability for failures — compliance risk here is directly legal and financial, not merely reputational.

[Inference: Organizations operating across multiple jurisdictions increasingly design a single, higher-rigor due diligence program calibrated to the strictest applicable regime (typically EU CSDDD where in scope) rather than maintaining separate, lower-effort compliance tracks per jurisdiction, since the marginal cost of a unified program is often lower than managing fragmented, jurisdiction-specific processes — though this is an organizational efficiency choice rather than a universal legal requirement.]

### Integration into Make-or-Buy and TCO Analysis

Human rights and modern slavery compliance risk is typically incorporated into Make-or-Buy analysis as a contingent cost category, consistent with the treatment of other regulatory and reputational risks discussed throughout this chapter:

$$C_{contingent,\ HR} = P_{violation} \cdot (C_{legal} + C_{remediation} + C_{reputational} + C_{import\ disruption})$$

Where $P_{violation}$ is an estimated probability of a compliance failure being identified in the vendor's operations or supply chain (informed by the risk screening approach described in Ethical Sourcing and Supply Chain Due Diligence), and the cost terms represent the range of potential consequences across legal, remediation, reputational, and — for import-exposed goods — shipment disruption categories.

### Key Points

- **Disclosure compliance is not equivalent to risk elimination** — an organization can be fully compliant with a Modern Slavery Act's statement requirement while still carrying substantial undisclosed or unaddressed supply chain risk, since these regimes mandate transparency about effort, not a specific standard of outcome.
- The **shift toward due-diligence-based regimes** (CSDDD and similar emerging legislation) is progressively converting what was previously a reputational risk category into a direct legal liability category, which changes how this risk should be weighted in a Make-or-Buy financial model over a multi-year time horizon.
- **Federal contractor compliance obligations** (TVPRA/FAR) apply contractually and independently of general corporate disclosure laws, meaning an organization's Make-or-Buy decision involving vendors that supply or subcontract to government contracts may carry compliance obligations beyond its own primary jurisdiction's requirements.
- Import-specific enforcement mechanisms (UFLPA, WROs) create a distinct and immediate financial risk — shipment blockage — that is independent of and can precede any confirmed human rights violation, making documentation and traceability a direct risk mitigation measure rather than only a compliance formality.
- Modern slavery compliance risk should be assessed with the same third-party assurance skepticism applied elsewhere in this chapter: self-attested vendor statements carry materially weaker evidentiary weight than independently verified audit findings, consistent with the assurance hierarchy discussed in Audit, Assurance, and Third-Party Risk Standards.

### Example

A government IT office evaluating an offshore vendor for hardware components used in a document management system assesses modern slavery compliance risk by: (1) confirming whether the vendor or its parent entity is subject to a Modern Slavery Act disclosure requirement and reviewing the substantive content of its published statement (not merely its existence), (2) determining whether any components originate from regions subject to import restrictions such as UFLPA, requiring enhanced sourcing documentation, and (3) incorporating an estimated contingent cost for compliance risk into the Buy-side TCO based on the vendor's risk profile. If the vendor's modern slavery statement is found to be a boilerplate disclosure with minimal substantive detail and its supply chain includes components from a UFLPA-restricted region without clear rebuttal evidence, the organization would apply a substantially higher contingent risk cost — or seek documentation sufficient to rebut the presumption — before proceeding with the Buy option.

### Related Topics

- ILO Forced Labor Convention (No. 29) and Indicators of Forced Labor
- EU Corporate Sustainability Due Diligence Directive (CSDDD) Scope and Liability
- Uyghur Forced Labor Prevention Act (UFLPA) and Import Documentation Requirements
- Federal Acquisition Regulation (FAR) Human Trafficking Compliance Clauses
- Ethical Sourcing and Supply Chain Due Diligence