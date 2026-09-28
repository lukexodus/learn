## Human Rights Due Diligence Process


### Conceptual Foundations

Human rights due diligence (HRDD) is the ongoing process by which an organization identifies, prevents, mitigates, and accounts for how it causes, contributes to, or is directly linked to adverse human rights impacts through its own operations and its supply chain. The authoritative reference framework is the UN Guiding Principles on Business and Human Rights (UNGPs), endorsed by the UN Human Rights Council in 2011, which establishes the "Protect, Respect, Remedy" framework: states have a duty to protect human rights, businesses have a responsibility to respect them, and both must ensure access to remedy for those harmed.

HRDD is structurally distinct from environmental due diligence covered under emissions and climate disclosure, though the two increasingly converge in mandatory legislation: HRDD centers on impacts to people (forced labor, child labor, unsafe working conditions, discrimination, freedom of association) rather than impacts to the environment, and its primary data challenge is not measurement precision but *access* — human rights violations are often deliberately concealed, and affected individuals frequently lack safe channels to report them.

**Key Points**

- The UNGPs distinguish three relationship types to an adverse impact: a company **causes** an impact through its own activities, **contributes** to an impact through its actions combined with another party's, or is **directly linked** to an impact through a business relationship (e.g., a supplier) even without contributing to it — each triggering a different appropriate response (cease/remedy vs. use leverage vs. prevent/mitigate).
- HRDD is a process obligation, not an outcome guarantee: the UNGPs and derivative legislation require companies to demonstrate a credible, ongoing due diligence *process*, not to certify a zero-violation supply chain, since perfect prevention is not achievable given the depth and opacity of multi-tier chains.
- Unlike environmental data (which can often be measured via sensors or invoices), human rights impacts frequently require direct engagement with affected stakeholders and workers, making worker voice mechanisms a structurally necessary, not optional, component.

### The UNGP Due Diligence Cycle

```mermaid
flowchart TD
    A["Policy Commitment (svg_diagram)"] --> B[Identify and Assess<br/>Actual and Potential Impacts]
    B --> C[Integrate Findings and<br/>Act on Them]
    C --> D[Track Effectiveness<br/>of Response]
    D --> E[Communicate How<br/>Impacts Are Addressed]
    E --> F[Provide/Cooperate in<br/>Remediation]
    F --> B
    D -.->|Continuous cycle| B
```

**Policy Commitment**: a publicly stated human rights policy, approved at the most senior level, informed by relevant internal/external expertise, and communicated to staff, business partners, and other relevant stakeholders — establishing the organizational mandate the remaining steps operationalize.

**Identify and Assess Impacts**: the risk-assessment step, covering both the company's own operations and its supply chain, drawing on internal expertise and external stakeholder consultation (including with potentially affected groups) rather than desk-based assessment alone.

**Integrate and Act**: embedding findings across relevant internal functions (procurement, legal, HR) and taking appropriate action — which the UNGPs explicitly link to the causal relationship (cause/contribute/directly linked) established above, since the appropriate response differs by relationship type.

**Track Effectiveness**: monitoring whether responses are actually working, using both qualitative and quantitative indicators, drawing where possible on feedback from affected stakeholders directly rather than solely from internal or supplier self-reporting.

**Communicate**: external reporting on how impacts are being addressed, particularly where concerns have been raised by or on behalf of affected stakeholders — now increasingly formalized as a disclosure requirement under mandatory legislation.

**Remediation**: where the company has caused or contributed to an adverse impact, it should provide for or cooperate in legitimate remediation processes; where directly linked without contribution, the UNGPs describe a responsibility to use leverage rather than a direct remediation obligation.

### Risk Identification and Prioritization

**Salience-Based Prioritization**

Given resource constraints, HRDD prioritizes impacts by **salience** — severity and likelihood to people, not materiality to the business (a deliberate contrast with financial risk frameworks such as those used in climate transition risk disclosure, which center financial materiality to the company). Severity is typically assessed across three sub-factors per UNGP guidance:

- **Scale**: how grave the impact is
- **Scope**: how many individuals are or could be affected
- **Irremediability**: how difficult it would be to restore those affected to their prior state

```mermaid
flowchart LR
    A["Map Supply Chain<br/>by Tier and Geography (svg_diagram)"] --> B[Screen for Sector/<br/>Geographic Risk Indicators]
    B --> C{High-Risk Flag?}
    C -->|Yes| D[Prioritize for<br/>Deep Assessment]
    C -->|No| E[Standard Monitoring<br/>Cycle]
    D --> F[On-Site Audit /<br/>Worker Engagement]
    F --> G[Severity Assessment:<br/>Scale, Scope, Irremediability]
    G --> H[Integrate into<br/>Action Plan]
```

**Standard Risk Indicators**

Sector and geographic risk screening typically draws on recognized indices and databases:

- Sectors historically associated with elevated forced/bonded labor risk (e.g., certain agricultural, apparel, electronics, and extractives supply chains) per bodies such as the International Labour Organization (ILO) and the U.S. Department of Labor's List of Goods Produced by Child Labor or Forced Labor.
- Geographic risk indices reflecting governance quality, rule of law, and known prevalence of labor rights violations, such as those maintained by the Global Slavery Index.
- Business-model risk factors independent of geography: extensive use of subcontracting, migrant or seasonal labor, piece-rate compensation, or recruitment-fee-based hiring — each independently correlated with elevated forced labor risk regardless of location.

**Example**

A supply chain mapping exercise might flag Tier 2 raw material suppliers in a region with weak labor inspection enforcement and known reliance on migrant labor as high-salience risk, warranting on-site assessment, even where the same suppliers pose comparatively low financial or operational risk to the buying company — illustrating the salience-over-materiality prioritization principle distinguishing HRDD from most financial risk frameworks.

### Supply Chain Mapping and Tiered Visibility

HRDD confronts the same tiered-visibility challenge structurally described in environmental data collection: risk and leverage both diminish as tier distance from the focal company increases, but for human rights specifically, the highest-severity risks (forced labor, child labor) are frequently concentrated at Tier 2 and beyond — raw material extraction and primary processing — rather than at Tier 1 assembly, where buyer visibility and contractual leverage are strongest.

```mermaid
flowchart LR
    subgraph T3["Tier 3+ (svg_diagram)<br/>Raw Material Extraction"]
        A[Highest severity risk<br/>Lowest visibility]
    end
    subgraph T2["Tier 2<br/>Primary Processing"]
        B[Elevated risk<br/>Limited visibility]
    end
    subgraph T1["Tier 1<br/>Assembly/Finishing"]
        C[Direct contractual relationship<br/>Highest visibility and leverage]
    end
    subgraph Focal["Focal Company"]
        D[Reporting Entity]
    end
    A -.->|Cascading mapping challenge| B
    B -.-> C
    C --> D
```

This inverse relationship between visibility/leverage and risk severity is the central structural challenge of supply chain HRDD, and is the primary justification for mandatory legislation requiring companies to actively map beyond Tier 1 rather than relying on passive supplier self-certification.

### Assessment Mechanisms

**Social Audits**

Third-party or first-party facility audits against a labor standards checklist (working hours, wages, health and safety, freedom of association, absence of child/forced labor indicators). Social audits are the most widely used HRDD mechanism but carry well-documented methodological limitations: announced audits allow facilities to temporarily alter conditions, auditors may lack the language skills or trust needed for candid worker interviews, and audit scope frequently excludes subcontracted or homeworker labor occurring off-site — limitations that have driven increased emphasis on worker-voice mechanisms as a complement rather than a replacement.

**Worker Voice Mechanisms**

Direct channels for workers to report grievances or conditions without relying solely on management-mediated audit processes — including confidential hotlines, third-party-operated grievance mechanisms, and digital worker-survey tools. The UNGPs' access-to-remedy pillar establishes operational-level grievance mechanisms as an expected component, with effectiveness criteria (legitimacy, accessibility, predictability, equitability, transparency, rights-compatibility, being a source of continuous learning, and being based on engagement/dialogue) specified in UNGP Principle 31.

**Unannounced and Worker-Interview-Centric Audits**

An evolution beyond standard scheduled social audits, incorporating unannounced visit timing and off-site worker interviews (interviewing workers away from the facility and management presence) to mitigate the coaching and concealment risks associated with announced, on-site-only audit models.

### Response and Remediation

**Key Points**

- Response must match the UNGP relationship categorization: where a company **causes** an impact, direct remedy is expected; where it **contributes**, it should use its own leverage and contribute to remedy; where **directly linked** via a supplier relationship without contribution, the expected response centers on using leverage to prevent/mitigate, potentially in collaboration with other buyers sharing the same supplier.
- Immediate contract termination upon discovering a violation is not the default UNGP-recommended response for most cases — the UNGPs and derivative guidance generally favor remediation-focused engagement over disengagement, since termination can remove the buyer's leverage entirely and often harms the affected workers further (e.g., a factory closure eliminating the income of the very workers the response was meant to protect), except in cases of severe, ongoing harm where continued engagement provides no credible path to remedy.
- **Leverage** in UNGP terms refers to the buyer's ability to effect change in a supplier's practices, and is a function of factors including the buyer's proportion of the supplier's business, contract duration, and the availability of alternative buyers to the supplier — meaning leverage must be assessed per relationship, not assumed uniform across a supply base.

### Mandatory HRDD Legislation

**Key Points**

- The EU Corporate Sustainability Due Diligence Directive (CSDDD) mandates human rights (and environmental) due diligence across the value chain for in-scope large companies, formalizing elements of the previously voluntary UNGP framework into binding legal obligation with associated civil liability exposure.
- National mandatory due diligence laws — such as Germany's Supply Chain Due Diligence Act (Lieferkettensorgfaltspflichtengesetz) and France's Loi de Vigilance — preceded and informed elements of the EU-level directive, each with somewhat different scope, tier-depth requirements, and enforcement mechanisms.
- Disclosure-only regimes (e.g., the UK Modern Slavery Act, the Australian Modern Slavery Act) require companies to publish a statement on steps taken to address modern slavery risk, but — unlike CSDDD or the German/French laws — do not mandate that a due diligence process actually be undertaken, only that its presence or absence be disclosed, a materially weaker legal obligation frequently conflated with true mandatory HRDD in general discussion.

[Inference]: The specific scope thresholds, tier-depth requirements, enforcement timelines, and liability mechanisms of any named piece of legislation above are subject to ongoing transposition, amendment, and judicial interpretation; current requirements should be verified against the issuing jurisdiction's current official legal text rather than assumed static.

### Related Topics

- UN Guiding Principles on Business and Human Rights: Full Pillar Structure (Protect, Respect, Remedy)
- Forced and Bonded Labor Risk Indicators in Deep-Tier Sourcing
- Operational-Level Grievance Mechanism Design per UNGP Principle 31
- EU CSDDD Scope, Liability, and Enforcement Mechanics
- Social Audit Methodology Limitations and the Case for Worker-Voice Complementary Tools
- Leverage Assessment and Use in Supplier Relationship Management
- Access to Remedy: Judicial and Non-Judicial Grievance Mechanisms