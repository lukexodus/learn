## Stakeholder Theory and Supply Chain Responsibility


### Conceptual Foundations

**Key Points**

- Stakeholder theory, formalized by R. Edward Freeman in 1984, holds that organizations must create value for all parties affected by or capable of affecting their objectives — not shareholders alone.
- In supply chain contexts, this reframes the chain as a network of interdependent stakeholder relationships rather than a linear cost-minimization pipeline.
- Core stakeholder categories in supply chains: suppliers (Tier 1 through Tier N), employees (own and suppliers'), customers, local communities, regulators, NGOs, shareholders/investors, and — in extended frameworks — the natural environment and future generations.

The theory sits in explicit contrast to Milton Friedman's shareholder primacy doctrine, which held that a firm's sole social responsibility is to increase profits within legal bounds. Stakeholder theory instead argues that long-run value creation depends on managing a portfolio of relationships whose interests sometimes align and sometimes conflict.

### Stakeholder Classification in Supply Chains

**Primary vs. Secondary Stakeholders**

| Type | Definition | Supply Chain Examples |
| --- | --- | --- |
| Primary | Formal, contractual relationship; withdrawal threatens firm viability | Direct suppliers, distributors, employees, buyers |
| Secondary | Influence or are influenced by the firm without formal contracts | Communities near supplier factories, environmental NGOs, media, industry regulators |

**Mitchell, Agle, and Wood (1997) Salience Model**

Stakeholder salience — how much managerial attention a stakeholder receives — is theorized as a function of three attributes:

$$Salience = f(Power, Legitimacy, Urgency)$$

- **Power**: ability to impose will (e.g., a sole-source raw material supplier)
- **Legitimacy**: socially accepted and expected claim (e.g., a labor rights NGO documenting factory conditions)
- **Urgency**: time-sensitivity and criticality of the claim (e.g., a supplier facing imminent bankruptcy)

Stakeholders possessing all three attributes are classified as "definitive" and receive the highest priority; those with only one attribute are "latent" (dormant, discretionary, or demanding) and are more easily deprioritized — a pattern frequently criticized for allowing firms to systematically under-attend to low-power but high-legitimacy claims, such as those of workers in lower supply chain tiers.

### Extending Responsibility Across Tiers

**The Extended Enterprise Problem**

A firm's direct stakeholder obligations are relatively well-governed through contracts (Tier 1). Responsibility becomes contested as it extends to Tier 2, Tier 3, and raw-material-origin tiers, where the focal firm has no direct contractual leverage. This is the central tension in supply chain stakeholder theory: does moral and reputational responsibility extend beyond legal privity of contract?

```mermaid
flowchart LR
    FocalFirm["Focal Firm"] -->|Contract| T1["Tier 1 Supplier"]
    T1 -->|Contract| T2["Tier 2 Supplier"]
    T2 -->|Contract| T3["Tier 3 / Raw Material"]
    FocalFirm -.->|"Reputational & Moral Responsibility (contested)"| T2
    FocalFirm -.->|"Reputational & Moral Responsibility (contested)"| T3
    NGO["NGOs / Media / Regulators"] -->|"Scrutiny & Pressure"| FocalFirm
    Community["Local Communities"] -->|"Impact Claims"| T2
    Community -->|"Impact Claims"| T3
```

Empirically, consumer and regulatory pressure has increasingly attributed responsibility to focal firms for sub-tier violations — labor abuses, environmental damage, conflict-mineral sourcing — even absent direct contracts. This is the theoretical basis for cascading due-diligence obligations (see Regulatory Mechanisms below).

### Theoretical Variants

**Normative, Instrumental, and Descriptive Stakeholder Theory**

Donaldson and Preston (1995) distinguish three justificatory bases, each implying different supply chain practices:

- **Normative**: Stakeholders have intrinsic moral claims regardless of financial impact on the firm. Implies supply chain responsibility is an ethical obligation independent of business case.
- **Instrumental**: Stakeholder management is pursued because it correlates with superior financial performance (reduced supply disruption risk, brand equity protection, employee retention). Implies responsibility programs are justified by risk-adjusted ROI.
- **Descriptive**: An empirical account of how managers actually behave toward stakeholders, without prescribing how they should. Used primarily in academic modeling of observed firm behavior.

Most corporate supply chain responsibility programs are instrumentally framed (e.g., "supplier diversity reduces single-source risk"), even when publicly communicated in normative language ("we care about worker dignity").

**Stakeholder Theory vs. Transaction Cost Economics (TCE)**

| Dimension | Stakeholder Theory | Transaction Cost Economics |
| --- | --- | --- |
| Unit of analysis | Relationship/claim | Discrete transaction |
| Governance driver | Trust, legitimacy, mutual value | Asset specificity, opportunism risk |
| Supplier selection logic | Alignment of values, capacity for partnership | Minimization of contracting + monitoring costs |
| Failure mode addressed | Neglect of affected parties | Hold-up problem, contractual incompleteness |

[Inference] These frameworks are frequently blended in practice — firms often use TCE logic for tier-1 sourcing decisions while layering stakeholder-theoretic CSR programs on top for reputational risk management, rather than treating the two as a unified governance model.

### Operationalizing Responsibility: Mechanisms

**1. Supplier Codes of Conduct**

Contractual instruments extending the focal firm's ethical standards to Tier 1 (and sometimes Tier 2+) suppliers, typically covering labor standards, environmental compliance, anti-corruption, and health & safety. Enforcement mechanisms include:

- Self-assessment questionnaires (SAQs)
- Third-party social audits (e.g., SMETA, SA8000 certification)
- Corrective Action Plans (CAPs) with remediation timelines

**2. Multi-Stakeholder Initiatives (MSIs)**

Industry-wide collaborations that pool leverage across competing firms to establish shared standards, reducing audit fatigue and free-rider problems. Examples include the Fair Labor Association, Responsible Business Alliance (electronics), and Better Cotton Initiative.

**3. Traceability and Chain-of-Custody Systems**

Technical infrastructure enabling responsibility claims to be substantiated:

- **Identity preservation**: physical segregation of certified material through the chain
- **Mass balance**: certified and non-certified material may mix, but volumes are tracked administratively
- **Book-and-claim**: certificates are traded independently of physical material flow

$$\text{Traceability Depth} = \frac{\text{Tiers with verified chain-of-custody}}{\text{Total tiers to raw material origin}}$$

**4. Regulatory Mechanisms**

- EU Corporate Sustainability Due Diligence Directive (CSDDD) — mandates human rights and environmental due diligence across the value chain for large firms operating in the EU
- Uyghur Forced Labor Prevention Act (UFLPA, US) — rebuttable presumption that goods from Xinjiang involve forced labor
- Dodd-Frank Section 1502 — conflict minerals disclosure (tin, tantalum, tungsten, gold)

[Unverified] The precise enforcement stringency and penalty regimes of CSDDD implementation vary by EU member state and are subject to ongoing legislative refinement; firms should consult current legal counsel rather than treat this summary as compliance guidance.

### Worked Example: Stakeholder Salience Mapping

Consider a consumer electronics firm sourcing cobalt for batteries.

**Step 1 — Identify stakeholders**: Tier 1 battery assembler, Tier 3 cobalt refiner, artisanal mining communities (DRC), international NGOs (e.g., Amnesty International), EU/US regulators, end consumers, shareholders.

**Step 2 — Score attributes** (illustrative, 0–3 scale):

| Stakeholder | Power | Legitimacy | Urgency | Classification |
| --- | --- | --- | --- | --- |
| Tier 1 Assembler | 3 | 3 | 2 | Definitive |
| Mining Communities | 1 | 3 | 3 | Dependent (high legitimacy+urgency, low power) |
| NGOs | 2 | 3 | 2 | Dominant/Definitive (via media leverage) |
| Shareholders | 3 | 3 | 1 | Dominant |

**Step 3 — Interpret**: Mining communities score highest on legitimacy and urgency but lowest on power — the classic "dependent stakeholder" profile. Under a purely power-driven managerial logic, they would be deprioritized; stakeholder theory's normative branch argues this is precisely the failure mode responsible sourcing programs must correct, often by using NGO and regulatory pressure as a proxy power-amplification mechanism on the community's behalf.

### Critiques and Limitations

- **Vagueness of "stakeholder"**: Critics (e.g., Sternberg) argue the concept is defined so broadly it provides no actionable decision rule when stakeholder interests conflict — it cannot tell a manager whose interest wins.
- **Accountability dilution**: If managers are accountable to all stakeholders, they may become accountable to none, since no single group can enforce a mandate.
- **Audit theater risk**: [Inference] Heavy reliance on third-party social audits has been criticized in supply chain literature as producing compliance documentation without proportionate on-the-ground improvement, particularly where audits are announced in advance or paid for by the audited party.
- **Power asymmetry persistence**: Even well-designed salience frameworks can encode existing power structures rather than correct for them, since scoring "legitimacy" and "urgency" is itself performed by the powerful party.

### Related Topics

- Transaction Cost Economics in Supplier Governance
- Institutional Theory and Supply Chain Isomorphism
- Resource Dependence Theory in Buyer-Supplier Relationships
- Conflict Minerals Regulation and Traceability Systems
- Multi-Tier Supply Chain Risk Mapping
- Corporate Social Responsibility (CSR) vs. ESG Reporting Frameworks
- Base-of-the-Pyramid Sourcing Models