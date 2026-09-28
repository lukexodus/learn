## Direct Versus Indirect Relationships


### Definition and Scope

Direct and indirect relationships describe the nature of contractual and transactional linkage between a focal firm and any other entity in its supply chain, independent of tier position. While tier number describes *distance* from the focal firm, direct/indirect describes *contractual connectivity* — whether a formal, direct agreement exists between two specific parties.

**Key Points**

- **Direct relationship**: A formal contract, purchase order, or transactional agreement exists directly between two entities (e.g., focal firm ↔ Tier 1 supplier)
- **Indirect relationship**: No direct contract exists; the connection is mediated through one or more intermediary entities (e.g., focal firm's exposure to a Tier 3 sub-supplier, with whom it has no agreement)
- Tier position and directness are correlated but not identical — a focal firm can have a *direct* relationship with a Tier 2 entity (e.g., a designated/nominated supplier) despite the intervening Tier 1 layer

### Direct Relationships

```mermaid
flowchart LR
    FF["Focal Firm"] <-->|Direct Contract| T1["Tier 1 Supplier"]

    style FF fill:#1b4332,color:#fff
    style T1 fill:#40916c,color:#fff
```

A direct relationship is characterized by:

- Bilateral contractual terms (pricing, delivery, quality specifications, penalties)
- Direct communication channels and account management
- Enforceable legal recourse in case of breach
- Typically the primary mechanism for Tier 1 supplier relationships, though direct contracts can and do extend further upstream in specific circumstances (see Nominated Suppliers below)

**Key Points**

- Direct relationships provide the highest degree of control, visibility, and enforceability
- They carry the highest per-relationship management overhead (contract negotiation, ongoing compliance monitoring, relationship management staff)
- Most focal firms maintain direct relationships only with Tier 1 suppliers as standard practice, given the cost of extending direct contracting further upstream

### Indirect Relationships

```mermaid
flowchart LR
    FF["Focal Firm"] -->|Direct| T1["Tier 1 Supplier"]
    T1 -->|Direct| T2["Tier 2 Supplier"]
    FF -.->|Indirect / No Contract| T2

    style FF fill:#1b4332,color:#fff
    style T1 fill:#40916c,color:#fff
    style T2 fill:#b7e4c7,color:#000
```

An indirect relationship is characterized by:

- No direct contractual instrument between the focal firm and the entity
- Exposure (financial, reputational, regulatory) without corresponding contractual leverage
- Reliance on the intermediary tier to manage, audit, and enforce terms with the further-upstream entity
- Visibility typically limited to whatever the intermediary chooses or is required to disclose

**Key Points**

- Indirect relationships represent the majority of nodes in any sufficiently deep supply chain, simply due to the fan-out/fan-in effect at each tier
- Risk exposure through indirect relationships is real and often legally significant (e.g., conflict minerals liability, forced labor liability) despite the absence of a direct contract — regulatory frameworks increasingly hold focal firms accountable for indirect-relationship conduct
- The gap between contractual reach and risk exposure is a central problem in supply chain compliance design

### The Nominated Supplier Exception

A nominated (or "directed") supplier arrangement is a structural mechanism by which a focal firm establishes a *direct* relationship with an entity that would otherwise sit at an indirect, further-upstream tier.

```mermaid
flowchart TD
    FF["Focal Firm"] -->|Direct commercial<br/>terms negotiated| T2N["Tier 2 Supplier<br/>(Nominated)"]
    FF -->|Standard contract| T1["Tier 1 Supplier<br/>(Assembler)"]
    T1 -->|Directed to purchase from| T2N
    T2N -->|Delivers component| T1

    style FF fill:#1b4332,color:#fff
    style T2N fill:#e76f51,color:#fff
```

Mechanics:

- The focal firm negotiates pricing/quality/volume terms directly with a Tier 2 (or deeper) entity
- The focal firm then *directs* or mandates that its Tier 1 supplier purchase specifically from that nominated entity, rather than sourcing the component independently
- Tier 1 typically still handles logistics, invoicing, and physical integration, but pricing leverage and quality control sit with the focal firm

[Inference] This mechanism is most common in industries with high-value, high-risk, or highly specialized components — such as semiconductors in automotive/electronics manufacturing — where the focal firm wants price control or supply assurance over a critical input without absorbing the full logistics/integration burden that a fully direct relationship would require.

### Legal and Compliance Implications

**Key Points**

- **Contractual liability** generally flows only through direct relationships — a focal firm typically cannot sue a Tier 3 entity for breach absent a direct agreement or specific pass-through clause
- **Regulatory liability** frequently does *not* respect the direct/indirect boundary — laws such as the UK Modern Slavery Act, German Supply Chain Due Diligence Act (LkSG), and the EU Corporate Sustainability Due Diligence Directive (CSDDD) impose due diligence obligations that extend into indirect relationships, requiring firms to exercise "reasonable" or "appropriate" oversight even without direct contracts
- **Flow-down clauses**: A common contract design pattern where a focal firm requires its direct (Tier 1) counterparty to impose equivalent terms (code of conduct, audit rights, compliance standards) on *their* suppliers — attempting to extend direct-relationship-style enforceability indirectly through contractual inheritance down the chain

```mermaid
flowchart TD
    FF["Focal Firm"] -->|Contract includes<br/>flow-down clause| T1["Tier 1"]
    T1 -->|Must impose<br/>equivalent terms| T2["Tier 2"]
    T2 -->|Must impose<br/>equivalent terms| T3["Tier 3"]

    style FF fill:#1b4332,color:#fff
```

[Inference] Flow-down clause effectiveness tends to weaken with each additional tier of pass-through, since enforcement depends on each intermediary's diligence in actually propagating and monitoring the clause — a chain that is only as strong as its weakest enforcing link.

### Visibility and Risk Management Strategies

| Strategy | Applies To | Mechanism |
| --- | --- | --- |
| Direct contracting | Tier 1, selected nominated suppliers | Standard bilateral agreement |
| Flow-down clauses | Indirect, via Tier 1 enforcement | Contractual inheritance |
| Supplier self-disclosure surveys | Indirect, Tier 2+ | Tier 1 required to report on their own suppliers |
| Third-party audits | Indirect, high-risk categories | Independent verification bypassing intermediary self-reporting |
| Industry consortia/shared audit programs | Indirect, common suppliers across firms | Pooled audit cost/data (e.g., RBA, Sedex) |
| Direct engagement/nomination | Selected critical Tier 2+ | Converts indirect to direct for specific high-risk/high-value nodes |

**Key Points**

- No single strategy fully closes the direct/indirect visibility gap — most mature risk programs use a layered combination
- Cost typically scales with the degree of direct engagement sought, creating an inherent tradeoff between visibility depth and program cost across a full supplier base
- Risk-based prioritization (focusing direct engagement/nomination on the highest-risk or highest-value indirect relationships rather than attempting uniform coverage) is a standard mitigation approach [Inference], given that extending fully direct relationships to every indirect node in a deep chain is rarely economically feasible

### Worked Example: Automotive Semiconductor Sourcing

```mermaid
flowchart TD
    OEM["Automaker<br/>(Focal Firm)"] -->|Standard contract| T1["Tier 1:<br/>ECU Module Assembler"]
    OEM -->|Nominated/direct<br/>supply agreement| Chip["Tier 2:<br/>Semiconductor Fab<br/>(Nominated)"]
    T1 -->|Directed purchase| Chip
    Chip -.->|Indirect exposure,<br/>no direct contract| Wafer["Tier 3:<br/>Raw Wafer Supplier"]

    style OEM fill:#1b4332,color:#fff
    style Chip fill:#e76f51,color:#fff
```

This structure reflects a pattern that became widely adopted following the 2020-2022 semiconductor shortage: automakers established direct/nominated relationships with chip fabs (normally a Tier 2 indirect relationship) to secure allocation priority, while wafer-level Tier 3 suppliers generally remained indirect.

### Data Modeling Considerations

Direct/indirect status should be modeled as an edge property on the supply chain graph, not inferred purely from tier depth:



```
relationship(from_entity_id, to_entity_id, contract_id, relationship_type)
  -- relationship_type: DIRECT | INDIRECT | NOMINATED

contract(id, entity_id, terms, flow_down_required, audit_rights)
```

$$\text{Directness}(e) = \begin{cases} \text{true} & \text{if } \exists \text{ contract}(FF, e) \\ \text{false} & \text{otherwise, regardless of Tier}(e) \end{cases}$$

This explicitly decouples directness from tier depth ($\text{Tier}(e)$), since the two are independent dimensions — a Tier 2 nominated supplier has $\text{Directness}(e) = \text{true}$ despite $\text{Tier}(e) = 2$.

### Common Pitfalls

**Key Points**

- Assuming tier number determines directness — nominated supplier arrangements are a common and important exception
- Believing contractual absence eliminates liability — regulatory due diligence obligations increasingly extend into indirect relationships regardless of contract existence
- Over-relying on flow-down clauses without independent verification, given the well-documented tendency for enforcement fidelity to degrade across pass-through tiers
- Treating direct-relationship investment as uniformly justified — the cost/control tradeoff generally favors selective, risk-based direct engagement rather than blanket direct contracting across an entire indirect supplier base

### Related Topics

- Tier N and Raw Material Origin
- Upstream and Downstream Tier Concepts
- Nominated/Directed Supplier Program Design
- Supply Chain Due Diligence Regulation (LkSG, CSDDD, Modern Slavery Act)
- Flow-Down Clause Contract Design
- Risk-Based Supplier Segmentation