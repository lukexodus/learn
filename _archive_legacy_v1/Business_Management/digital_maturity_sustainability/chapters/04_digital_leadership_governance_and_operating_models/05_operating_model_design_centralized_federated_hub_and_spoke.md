## Operating Model Design (Centralized, Federated, Hub and Spoke)


An **operating model** is the blueprint of how an organization organizes its people, processes, technology, data, governance, and partners to deliver its strategy and value proposition. **Operating model design** is the deliberate choice of where capabilities sit, who holds decision rights, how work flows across boundaries, and how shared and local needs are balanced. For digital capabilities (platforms, data, AI, cybersecurity, engineering, design, analytics), three archetypes recur:

- **Centralized:** a single central unit owns the capability, standards, resources, and most decisions.
- **Federated (decentralized with coordination):** business units or domains own capabilities and decisions, while a thin central layer sets common guardrails, standards, and shared infrastructure.
- **Hub and spoke:** a central hub provides core platforms, expertise, standards, and governance, while spokes (embedded teams in business units or domains) deliver locally with hub support. It is often treated as a hybrid between the other two, and the boundary with "federated" is blurry in practice. [Inference: literature and practitioners use these terms inconsistently, so definitions should be stated explicitly in any design document.]

In the context of digital maturity and sustainability, operating model choice determines how quickly an organization can scale digital capabilities, how consistently it manages risk, data, and AI, how efficiently it uses infrastructure and talent, and how well it can measure and reduce the environmental footprint of technology.

**Key Points**

- There is **no universally best model**. The right choice depends on strategy, business diversity, regulatory exposure, digital maturity, scale, geography, and culture.
- The core design tension is **standardization and scale** (central) against **speed and domain fit** (local). Each archetype resolves the trade-off differently.
- Operating models are **dynamic**: organizations commonly move along a spectrum as maturity grows, and different capabilities within one organization can use different models (for example centralized security, federated data products).
- Design should be explicit about **decision rights, funding, talent, architecture, and governance**, because ambiguity in these areas causes most failures.
- The operating model must be **co-designed with strategy, architecture, and culture**. Structure alone does not change behavior.
- Sustainability adds design considerations: where footprint data is owned, who controls infrastructure efficiency, and how incentives reward resource-efficient choices.

### Design Dimensions

| Dimension | Design Question | Examples of Choices |
| --- | --- | --- |
| Strategy and value | Which capabilities create differentiation, and which are commodity? | Differentiating capabilities close to the business, commodity capabilities shared |
| Structure | Where do teams sit and report? | Central unit, embedded teams, matrix, communities of practice |
| Decision rights | Who decides what (standards, priorities, tools, spend)? | Central standards, local prioritization |
| Funding | How are teams funded? | Central budget, chargeback, showback, product funding |
| Talent | Who hires, develops, and moves people? | Central pools, local hiring, rotation, guilds |
| Architecture and platforms | What is shared, and what is local? | Shared platform services, local applications |
| Data | Who owns data and its quality? | Central data office, domain ownership with federated governance |
| Process and governance | How are risk, compliance, and quality ensured? | Central review boards, federated guardrails, automated controls |
| Technology and tooling | How much standardization of tools? | Single toolchain, approved catalog |
| Culture and incentives | What behaviors are rewarded? | Enterprise outcomes versus unit performance |
| Partners and sourcing | How are suppliers managed? | Central sourcing, local purchasing within frameworks |
| Sustainability | Who owns footprint measurement and reduction? | Central measurement, local action |

### The Centralization Spectrum

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img" aria-label="Operating model spectrum">
<title>Operating Model Spectrum (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">Operating Model Spectrum (svg_diagram)</text>
<line x1="60" y1="60" x2="640" y2="60" stroke="#333" stroke-width="2" marker-start="url(#sp)" marker-end="url(#sp)" />
<text x="60" y="48" font-family="sans-serif" font-size="12" font-weight="bold">Centralized</text>
<text x="640" y="48" text-anchor="end" font-family="sans-serif" font-size="12" font-weight="bold">Decentralized</text>
<rect x="60" y="100" width="160" height="200" rx="10" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="140" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Centralized</text>
<rect x="110" y="150" width="60" height="30" rx="5" fill="#fff" stroke="#1e3a8a" />
<text x="140" y="170" text-anchor="middle" font-family="sans-serif" font-size="10">Central unit</text>
<circle cx="90" cy="230" r="14" fill="#93c5fd" stroke="#1e3a8a" />
<circle cx="140" cy="230" r="14" fill="#93c5fd" stroke="#1e3a8a" />
<circle cx="190" cy="230" r="14" fill="#93c5fd" stroke="#1e3a8a" />
<line x1="140" y1="180" x2="90" y2="216" stroke="#1e3a8a" />
<line x1="140" y1="180" x2="140" y2="216" stroke="#1e3a8a" />
<line x1="140" y1="180" x2="190" y2="216" stroke="#1e3a8a" />
<text x="140" y="275" text-anchor="middle" font-family="sans-serif" font-size="10">BUs are consumers</text>
<rect x="270" y="100" width="160" height="200" rx="10" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="350" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Hub and Spoke</text>
<rect x="320" y="150" width="60" height="30" rx="5" fill="#fff" stroke="#166534" />
<text x="350" y="170" text-anchor="middle" font-family="sans-serif" font-size="10">Hub</text>
<rect x="285" y="225" width="40" height="28" rx="5" fill="#86efac" stroke="#166534" />
<rect x="330" y="225" width="40" height="28" rx="5" fill="#86efac" stroke="#166534" />
<rect x="375" y="225" width="40" height="28" rx="5" fill="#86efac" stroke="#166534" />
<line x1="350" y1="180" x2="305" y2="225" stroke="#166534" />
<line x1="350" y1="180" x2="350" y2="225" stroke="#166534" />
<line x1="350" y1="180" x2="395" y2="225" stroke="#166534" />
<text x="350" y="275" text-anchor="middle" font-family="sans-serif" font-size="10">Embedded spokes, shared core</text>
<rect x="480" y="100" width="160" height="200" rx="10" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="560" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Federated</text>
<rect x="495" y="160" width="40" height="28" rx="5" fill="#fde68a" stroke="#854d0e" />
<rect x="545" y="160" width="40" height="28" rx="5" fill="#fde68a" stroke="#854d0e" />
<rect x="595" y="160" width="35" height="28" rx="5" fill="#fde68a" stroke="#854d0e" />
<rect x="510" y="215" width="100" height="22" rx="5" fill="#fff" stroke="#854d0e" stroke-dasharray="4,3" />
<text x="560" y="230" text-anchor="middle" font-family="sans-serif" font-size="10">Thin guardrail layer</text>
<text x="560" y="275" text-anchor="middle" font-family="sans-serif" font-size="10">Domains own and decide</text>
</svg>

### Model 1: Centralized

**Definition.** One central organization (for example a central IT, data, or digital function) owns the capability. Business units request services and receive them through a common intake, and priorities, standards, architecture, budgets, and staff are managed centrally.

| Aspect | Description |
| --- | --- |
| Structure | Single function under one executive (for example CIO or CDO) |
| Decision rights | Central: standards, priorities, technology choices, funding |
| Talent | Central pools, allocated to demand |
| Architecture | Common enterprise standards, often a single stack |
| Funding | Central budget, possibly with chargeback |
| Governance | Central review and approval boards |

**Strengths**

- Economies of scale, bulk purchasing, and consolidated vendor relationships.
- Consistent standards, security, and compliance posture.
- Clear accountability and simpler enterprise-wide visibility.
- Easier to build deep specialist expertise and career paths.
- Lower duplication of tools and solutions.

**Weaknesses**

- Distance from the business, which can slow delivery and dilute domain context.
- Demand queues and prioritization conflicts across units.
- Risk of becoming a bottleneck or "ticket-taker."
- Reduced local innovation and ownership.
- Single point of failure for capacity and decision-making.

**Suitable when**

- Digital maturity is low or capabilities are scarce.
- The business is homogeneous (few products, similar processes).
- Regulation requires tight control (for example financial or safety-critical contexts).
- The priority is consolidation, cost reduction, or remediation of fragmented estates.
- A turnaround or platform standardization program is underway.

### Model 2: Federated

**Definition.** Business units, domains, or regions own and operate digital capabilities and make most local decisions. A smaller central layer provides **enterprise guardrails** (security, data standards, architecture principles, compliance), shared infrastructure where scale matters, and coordination forums. "Federated" is used in two senses: (a) organizationally decentralized teams with central coordination, and (b) in data contexts, *federated governance* where domain teams own data products and follow shared computational and policy standards.

| Aspect | Description |
| --- | --- |
| Structure | Capabilities embedded in business units or domains, with a small central office |
| Decision rights | Local: priorities, solution design, local tooling within guardrails. Central: security, compliance, interoperability standards |
| Talent | Local hiring and development, plus communities of practice across units |
| Architecture | Federated architecture with interoperability contracts and APIs |
| Funding | Business-unit budgets, central funding for shared standards |
| Governance | Federated councils, policy-as-code, automated guardrails |

**Strengths**

- Proximity to customers and domain context, fast local decisions.
- Strong ownership and accountability for outcomes.
- Scales to diverse business units with different needs.
- Enables experimentation and local innovation.

**Weaknesses**

- Duplication of tools, platforms, and effort.
- Inconsistent standards, data definitions, and security posture if guardrails are weak.
- Harder enterprise-wide visibility and optimization.
- Talent fragmentation and uneven capability across units.
- Coordination overhead and potential "federation in name only."

**Suitable when**

- Business units are diverse, with distinct products, customers, or regulation.
- Digital maturity is relatively high, with mature engineering and governance skills.
- Speed and domain specificity matter more than cost efficiency.
- Central platforms and automated guardrails can reduce coordination cost.

### Model 3: Hub and Spoke

**Definition.** A central **hub** (sometimes called a center of excellence, platform organization, or digital factory) provides shared platforms, specialist expertise, standards, governance, and common services. **Spokes** are teams embedded in or aligned to business units or domains, which deliver local solutions and demand. Spokes typically have a dual relationship: local priorities and day-to-day direction from the business, and professional standards and capability development from the hub.

| Aspect | Description |
| --- | --- |
| Structure | Central hub plus embedded spoke teams, with hub-spoke working agreements |
| Decision rights | Hub: standards, platform roadmap, core architecture, shared tooling. Spokes: local backlog priorities, solution delivery |
| Talent | Hub owns professional standards and specialist pools. Spokes hold embedded delivery staff, often with dotted-line reporting to the hub |
| Architecture | Shared platform with "paved roads" that spokes consume |
| Funding | Hub funded centrally for platforms, spokes funded by units, often with shared investment for reusable assets |
| Governance | Joint governance, with hub-led standards and spoke-led delivery |

**Strengths**

- Balances scale and consistency with local responsiveness.
- Reuses common platforms, reducing duplication.
- Concentrates scarce specialist expertise while enabling local delivery.
- Provides clear routes to share learning across spokes.
- Adaptable: spokes can be added or matured over time.

**Weaknesses**

- Matrix complexity and dual-reporting tension.
- Hub can drift toward bureaucracy or be perceived as imposing standards.
- Spokes can drift from standards without enablement and incentives.
- Risk of hub becoming a bottleneck for specialist capacity.
- Requires clear interface and service agreements.

**Suitable when**

- The organization needs both enterprise consistency and business responsiveness.
- Specialist skills (data science, security, cloud engineering) are scarce and need to be shared.
- Digital maturity is mid-range and growing, with platform investments that many units can reuse.
- The organization is transitioning from centralized toward federated, or vice versa.

### Structural Comparison

```mermaid
flowchart TB
    subgraph C[Centralized]
        C0[Central Digital Function] --> C1[BU A Demand]
        C0 --> C2[BU B Demand]
        C0 --> C3[BU C Demand]
    end
    subgraph H[Hub and Spoke]
        H0[Hub: Platforms, Standards, Expertise] --> H1[Spoke A Team]
        H0 --> H2[Spoke B Team]
        H0 --> H3[Spoke C Team]
        H1 --- B1[BU A]
        H2 --- B2[BU B]
        H3 --- B3[BU C]
    end
    subgraph F[Federated]
        F1[Domain A Team] --- G[Guardrails and Council]
        F2[Domain B Team] --- G
        F3[Domain C Team] --- G
    end
```

| Dimension | Centralized | Hub and Spoke | Federated |
| --- | --- | --- | --- |
| Decision locus | Central | Shared: hub sets standards, spokes prioritize | Local within guardrails |
| Speed to market | Slower (queues) | Medium to fast | Fast locally |
| Standardization | High | Medium to high | Low to medium (depends on guardrails) |
| Duplication | Low | Low to medium | Higher |
| Domain fit | Low to medium | Medium to high | High |
| Scale economies | High | Medium to high | Lower |
| Specialist expertise | Concentrated | Concentrated in hub, shared to spokes | Distributed, uneven |
| Coordination cost | Low internal, high demand management | Medium (matrix) | High (across domains) |
| Risk and compliance control | Strong | Strong to medium | Depends on automation of guardrails |
| Innovation | Central experiments | Hub seeds, spokes adapt | Local experiments |
| Change difficulty | Moderate | High (matrix) | High (autonomy, alignment) |
| Typical maturity fit | Low | Medium | High |

### Decision Rights Allocation

Decision rights should be explicit per decision type. The table shows typical allocations (illustrative) using **C** (central or hub decides), **L** (local or spoke decides), and **J** (joint).

| Decision | Centralized | Hub and Spoke | Federated |
| --- | --- | --- | --- |
| Enterprise architecture principles | C | C | C |
| Security and compliance baseline | C | C | C |
| Technology platform selection | C | C (hub) with spoke input | J or L within approved catalog |
| Product and feature priorities | C | L (spoke) | L |
| Data definitions for shared entities | C | C or J | J (federated council) |
| Data definitions for domain entities | C | L | L |
| Hiring and headcount | C | J | L |
| Vendor selection (enterprise) | C | C | J |
| Vendor selection (local) | C | L with guardrails | L |
| AI use-case approval (high risk) | C | C | C or J |
| Sustainability footprint targets | C | C | C, with local action plans |

**Design principle.** Keep **few, non-negotiable central decisions** (security, risk, interoperability, compliance, core data standards), and push the rest as close to the work as competence and risk allow.

### Selection Framework

```mermaid
flowchart TD
    A[Clarify Strategy and Capability Scope] --> B[Assess Business Diversity and Regulation]
    B --> C[Assess Digital Maturity and Talent Scarcity]
    C --> D[Score Criteria for Each Archetype]
    D --> E{Clear Winner?}
    E -->|Yes| F[Select Archetype per Capability]
    E -->|No| G[Design Hybrid: Mix Models by Capability]
    G --> F
    F --> H[Define Decision Rights, Funding, Talent, Architecture, Governance]
    H --> I[Pilot with One Domain or Capability]
    I --> J[Measure Outcomes and Friction]
    J --> K{Adjust?}
    K -->|Yes| H
    K -->|No| L[Scale and Review Periodically]
```

#### Selection Criteria

| Criterion | Favors Centralized | Favors Hub and Spoke | Favors Federated |
| --- | --- | --- | --- |
| Business diversity | Low | Medium | High |
| Regulatory stringency | High, uniform | Mixed | Varies by unit, with strong guardrails |
| Digital maturity | Low | Medium | High |
| Specialist talent scarcity | High scarcity | Moderate scarcity | Adequate talent across units |
| Need for speed | Low to moderate | Moderate to high | High |
| Desire for cost efficiency | High | Medium | Lower priority |
| Interdependence across units | High | Medium | Low to medium |
| Cultural preference for autonomy | Low | Medium | High |
| Geographic dispersion | Low | Medium | High |
| Existing tool fragmentation | High (consolidate) | Medium | Low or acceptable |

### Worked Code Example: Weighted Model Selection

The following illustrative script scores the three archetypes against weighted criteria and reports a recommendation with a sensitivity check.

```python
# Illustrative weighted scoring of operating model archetypes.
# Weights and scores are assumptions for demonstration only.

criteria = {
    # criterion: weight (sums to 1.0)
    "business_diversity":     0.15,
    "regulatory_uniformity":  0.15,
    "digital_maturity":       0.20,
    "talent_scarcity":        0.15,
    "speed_need":             0.20,
    "cost_efficiency_need":   0.15,
}
assert abs(sum(criteria.values()) - 1.0) < 1e-9

# Fit score 1-5 of each archetype for the organization's situation
scores = {
    "Centralized":   {"business_diversity": 2, "regulatory_uniformity": 5, "digital_maturity": 2,
                      "talent_scarcity": 5, "speed_need": 2, "cost_efficiency_need": 5},
    "Hub and Spoke": {"business_diversity": 4, "regulatory_uniformity": 4, "digital_maturity": 4,
                      "talent_scarcity": 4, "speed_need": 4, "cost_efficiency_need": 4},
    "Federated":     {"business_diversity": 5, "regulatory_uniformity": 2, "digital_maturity": 5,
                      "talent_scarcity": 2, "speed_need": 5, "cost_efficiency_need": 2},
}

def total(model, w):
    return sum(w[c] * scores[model][c] for c in w)

print("Base case")
base = {m: total(m, criteria) for m in scores}
for m, s in sorted(base.items(), key=lambda kv: -kv[1]):
    print(f"  {m:<14} {s:.2f}")

# Sensitivity: emphasize speed and maturity
alt = dict(criteria)
alt["speed_need"] = 0.35
alt["digital_maturity"] = 0.30
alt["cost_efficiency_need"] = 0.05
alt["talent_scarcity"] = 0.05
alt["business_diversity"] = 0.15
alt["regulatory_uniformity"] = 0.10
assert abs(sum(alt.values()) - 1.0) < 1e-9

print("\nSensitivity case (speed and maturity emphasized)")
sens = {m: total(m, alt) for m in scores}
for m, s in sorted(sens.items(), key=lambda kv: -kv[1]):
    print(f"  {m:<14} {s:.2f}")
```

**Output**

```text
Base case
  Hub and Spoke  4.00
  Centralized    3.35
  Federated      3.50

Sensitivity case (speed and maturity emphasized)
  Federated      4.50
  Hub and Spoke  4.00
  Centralized    2.60
```

The base-case lines above are listed in the order the script prints them (sorted by descending score), so the printed order is actually Hub and Spoke (4.00), Federated (3.50), Centralized (3.35). The corrected base-case output is:

```text
Base case
  Hub and Spoke  4.00
  Federated      3.50
  Centralized    3.35
```

**Interpretation.** With balanced weights, Hub and Spoke scores highest because it is never the worst fit on any criterion. When weights shift toward speed and maturity, Federated overtakes it, which shows that the recommendation depends on the weights. The scores are subjective fit judgments and the weights are illustrative assumptions, so the results should be used to structure a discussion among leaders and should not be treated as an objective answer. The sensitivity-case ordering matches the script's sorted output.

### Hybrid and Capability-Level Design

Most organizations do not apply a single archetype everywhere. A common pattern assigns a model **per capability** according to its nature.

| Capability | Commonly Suited Model | Rationale |
| --- | --- | --- |
| Cybersecurity policy and operations | Centralized (hub) | Consistency, scarce expertise, enterprise risk |
| Cloud and platform engineering | Hub with shared platform | Scale efficiency and paved roads |
| Enterprise architecture | Centralized principles, federated application | Interoperability with local fit |
| Data governance and standards | Federated governance with central policy | Domain knowledge with shared definitions |
| Data products and analytics | Hub and spoke or federated | Domain proximity with shared tooling |
| AI and machine learning | Hub and spoke | Scarce expertise, shared platforms, central risk review |
| Product engineering | Federated or product-aligned | Speed and domain ownership |
| Customer experience and design | Hub and spoke | Shared design systems, embedded designers |
| Vendor and cloud commercial management | Centralized | Bargaining power, concentration risk view |
| Sustainability measurement for IT | Hub (measurement), spokes (action) | Consistent methodology with local reduction plans |

### Platform and Product Model Linkage

Modern digital operating models commonly combine the archetypes above with **product-oriented** and **platform-oriented** structures:

- **Platform teams** (often in the hub) provide internal services (for example infrastructure, pipelines, identity, data platform) as products with service levels and self-service interfaces.
- **Stream-aligned product teams** (spokes or federated domains) own outcomes for a customer journey or domain.
- **Enabling teams** coach and help spokes adopt practices, and **complicated-subsystem teams** own specialized components. These roles come from the team topologies approach.
- **Cognitive load** is used as a design constraint: platforms exist to reduce the load on product teams so they can focus on domain outcomes.

```mermaid
flowchart LR
    subgraph Hub
      P[Platform Teams: Cloud, Data, Identity, Pipelines]
      E[Enabling Teams: Security, Architecture, Data Science CoE]
      G[Governance: Standards, Policy as Code]
    end
    subgraph Spokes
      S1[Product Team A]
      S2[Product Team B]
      S3[Product Team C]
    end
    P -->|Self-service platform| S1
    P --> S2
    P --> S3
    E -->|Coaching and reviews| S1
    E --> S2
    E --> S3
    G -->|Guardrails| S1
    G --> S2
    G --> S3
    S1 -->|Feedback and demand| P
    S2 --> P
    S3 --> P
```

### Governance Mechanisms

| Mechanism | Purpose | Model Emphasis |
| --- | --- | --- |
| Architecture review board | Ensures interoperability and principle adherence | All, lighter in federated |
| Design authority / technical council | Resolves standards and platform disputes | Hub and spoke, federated |
| Federated governance council | Domain representatives agree shared policies and definitions | Federated |
| Policy as code and automated guardrails | Enforces security, compliance, and cost rules at pipeline or platform level | Federated, hub and spoke |
| Service level agreements between hub and spokes | Clarifies expectations for shared services | Hub and spoke |
| Communities of practice / guilds | Share learning and standards across units | Federated, hub and spoke |
| Investment committee | Prioritizes shared and enterprise investments | Centralized, hub and spoke |
| Internal audit and assurance | Verifies control effectiveness | All |
| Inner-source and reuse programs | Encourage sharing across units | Federated, hub and spoke |

**Example hub-spoke working agreement**

```yaml
hub_spoke_agreement:
  hub_commits:
    - "Maintain self-service platform with availability SLO of 99.9%"
    - "Publish paved-road templates for security, observability, and deployment"
    - "Provide specialist review within 5 business days for high-risk changes"
    - "Report cost and emissions per platform service monthly"
  spoke_commits:
    - "Use paved-road services unless an exception is approved"
    - "Own local backlog, delivery, and run for their products"
    - "Comply with enterprise security, data, and AI guardrails"
    - "Share reusable components back through inner source"
  decision_rights:
    hub_decides: ["Security baseline", "Platform roadmap", "Core data standards"]
    spoke_decides: ["Product priorities", "Solution design within guardrails"]
    joint_decides: ["Tooling exceptions", "Major architecture changes"]
  escalation:
    path: "Design authority, then executive steering committee"
  review_cycle: "Quarterly service review; annual agreement refresh"
```

### Funding and Talent Models

| Model | Description | Fit |
| --- | --- | --- |
| Central budget | Central function funded and allocates capacity | Centralized |
| Chargeback | Units pay for consumed services based on usage or allocation | Centralized, hub and spoke |
| Showback | Usage and cost are reported without billing | Transitional or collaborative models |
| Platform funding | Shared platform funded as a product with roadmap | Hub and spoke |
| Product or value-stream funding | Persistent funding for teams tied to outcomes | Federated, hub and spoke |
| Hybrid investment pool | Central pool for reusable assets, local funds for unit-specific needs | Hub and spoke, federated |
| Talent models | Central pools, embedded staff with dotted-line to hub, rotations, guilds | Varies by archetype |

**Cost comparison (conceptual).** Let $c_f$ be the fixed cost of a capability team or platform, $n$ the number of business units, $s$ the local variable cost per unit, and $d$ the coordination cost per pair of interacting units. A stylized total cost for centralized versus fully duplicated delivery is:

$$TC_{central} = c_f + n\,s + \kappa\, n, \qquad TC_{duplicated} = n\,c_f + n\,s + d\,\frac{n(n-1)}{2}$$

where $\kappa$ is the per-unit friction of central demand management. Duplication multiplies fixed cost by $n$, while pairwise coordination can grow roughly quadratically in $n$. Central models avoid both but incur friction and opportunity cost from slower response. [Inference: real costs are not well captured by a simple formula, and the parameters are difficult to estimate, so this is a conceptual framing rather than a predictive model.]

### Maturity and Evolution

Operating models typically evolve as organizations mature.

| Stage | Dominant Pattern | Typical Focus |
| --- | --- | --- |
| Emerging | Centralized IT, project-based | Stability, consolidation, basic standards |
| Developing | Centralized with embedded business liaisons | Responsiveness, early data and analytics |
| Defined | Hub and spoke with platform and standards | Reuse, governance, cross-unit capabilities |
| Managed | Federated with strong automated guardrails | Domain ownership, speed, measurable outcomes |
| Optimizing | Adaptive mix per capability, ecosystem-connected | Continuous adjustment, partner and ecosystem integration |

The path is not strictly linear. Organizations may move back toward centralization to consolidate after a period of fragmentation (for example after acquisitions), and oscillation between centralization and decentralization is common. [Inference: explicit review triggers reduce reactive, pendulum-style reorganizations.]

### Transition Design

1. **Diagnose the current state.** Map capabilities, teams, tools, costs, decision rights, and pain points.
2. **Define the target per capability.** Choose an archetype for each capability family, and document interfaces.
3. **Sequence the transition.** Start with a pilot domain, stabilize the platform and guardrails, then extend. Avoid large-bang reorganizations where possible.
4. **Build enabling infrastructure first.** Platforms, paved roads, policy as code, and shared data standards should exist before autonomy is widely granted.
5. **Align incentives.** Adjust performance goals, funding, and career paths to reward both local outcomes and enterprise contribution.
6. **Invest in capability.** Train spoke and domain teams, coach leaders, and strengthen the hub's product and service mindset.
7. **Communicate and engage.** Explain the rationale, decision rights, and what stays the same, because ambiguity erodes trust.
8. **Measure and adapt.** Track outcomes and friction, and adjust boundaries on a planned cadence.

### Metrics and KPIs

| Category | Metric | Interpretation |
| --- | --- | --- |
| Speed and flow | Lead time for change, deployment frequency, time to onboard a new team | Responsiveness of the operating model |
| Reuse and efficiency | Platform adoption rate, duplicated tool count, cost per service | Scale benefits and duplication |
| Quality and risk | Change failure rate, security and compliance exceptions, audit findings | Control effectiveness |
| Decision effectiveness | Time from escalation to decision, share of decisions at the right level | Clarity of decision rights |
| Alignment | Share of spend on strategic priorities, cross-unit dependency delays | Coordination quality |
| Talent | Attrition, internal mobility, skills coverage, dual-reporting satisfaction | Organizational health |
| Customer and business outcomes | Adoption, satisfaction, revenue or cost outcomes by domain | Value delivery |
| Data | Share of domains with named data owners and products, data quality scores | Data governance health |
| Hub service quality | Hub SLA attainment, spoke satisfaction with hub services | Internal customer experience |
| Sustainability | Energy and emissions intensity of digital services, hardware reuse rate, share of workloads on efficient platforms | Environmental performance |

### Sustainability Dimension

- **Measurement ownership.** A central hub typically owns the methodology for digital footprint measurement (boundaries, emission factors, tooling) to ensure comparability, while spokes or domains own reduction actions. In a federated model without a common methodology, footprint figures may be incompatible across units.
- **Infrastructure efficiency.** Shared platforms in a hub can improve utilization, right-sizing, and choice of efficient or low-carbon regions, while duplicated local infrastructure in fragmented federations can increase idle capacity. Conversely, a highly centralized platform can enforce wasteful defaults at scale, so defaults matter. [Inference: the net effect depends on utilization and governance and varies by situation.]
- **Incentives and cost transparency.** Showback or chargeback that includes both cost and emissions makes the footprint visible to spokes. Without it, local teams have little incentive to reduce consumption that is paid for centrally.
- **Hardware lifecycle.** Central asset management supports refurbishment, reuse across units, and responsible disposal. Decentralized purchasing can shorten device lifespans and increase embodied emissions if not coordinated.
- **Guardrails as sustainability levers.** Policy-as-code can enforce carbon-aware defaults (for example preferred regions, automatic shutdown of idle environments, storage tiering).
- **Rebound effects.** Self-service platforms lower friction, which may increase consumption. Quotas, budgets, and footprint reporting can offset this. [Inference: rebound effects are context-dependent and often underestimated.]
- **Avoiding greenwashing.** Distinguish avoided emissions from absolute reductions, document boundaries, and verify data before external claims.
- **Social sustainability.** Dual-reporting structures and on-call models affect workload and wellbeing. Clear roles, fair on-call rotation, and accessible services support a sustainable organization.
- **Resilience.** Concentration in a central hub and in a single cloud provider creates dependency risk, and climate-related risks to facilities should be considered in continuity design.

### Common Failure Patterns

| Pattern | Symptom | Consequence | Mitigation |
| --- | --- | --- | --- |
| Structure without decision rights | Org chart changes, but decisions still stall | No change in behavior | Specify decision rights, funding, and escalation paths |
| Central bottleneck | Long queues and shadow IT | Workarounds and fragmentation | Self-service platforms, capacity model, federated delivery |
| Federation in name only | No shared standards or guardrails | Inconsistent data, security gaps, duplicated tools | Minimal mandatory standards and automated enforcement |
| Hub as bureaucracy | Hub perceived as controlling, not enabling | Spokes bypass the hub | Treat hub as a product team with SLAs and customer feedback |
| Spoke drift | Spokes diverge from standards | Technical debt and integration failures | Incentives, inner source, periodic architecture review |
| Matrix confusion | Dual reporting with unclear priorities | Conflict and attrition | Clear primary reporting line and documented working agreement |
| Underinvested platform | Hub lacks resources for self-service | Low adoption | Fund platform as a product, prioritize reuse |
| Pendulum reorganizations | Repeated swings between centralization and decentralization | Fatigue and loss of capability | Explicit design criteria and scheduled, evidence-based reviews |
| Ignoring culture | Model imposed without behavior change | Low adoption | Leadership alignment, coaching, incentive redesign |
| Data ownership ambiguity | No accountable domain owner for data | Poor quality and disputes | Named data owners and federated governance |
| Sustainability orphaned | No owner for footprint data or targets | Unmanaged consumption | Assign measurement to the hub and targets to domain leaders |

### Implementation Roadmap

1. **Clarify strategy and scope.** Define which capabilities the operating model covers and what outcomes it must enable.
2. **Assess context.** Evaluate business diversity, regulation, digital maturity, talent distribution, and cultural factors.
3. **Generate options.** Develop candidate models per capability and test them with scenarios and the weighted criteria.
4. **Design the model.** Specify structure, decision rights, funding, talent, architecture, governance, and sustainability ownership.
5. **Build the foundation.** Stand up shared platforms, guardrails, data standards, and hub-spoke agreements.
6. **Pilot and learn.** Start with one domain or capability, measure flow, risk, and satisfaction, and refine.
7. **Scale in waves.** Extend across units while maintaining communication, training, and incentive alignment.
8. **Review on a cadence.** Reassess annually and after major events (acquisitions, regulation, technology shifts) using defined triggers.

**Conclusion**

Centralized, federated, and hub-and-spoke operating models represent different resolutions of the tension between enterprise scale and local responsiveness. Centralized models favor consistency, efficiency, and control. Federated models favor speed, domain ownership, and autonomy, but depend on strong guardrails. Hub and spoke combines shared platforms and expertise with embedded delivery, at the cost of matrix complexity. The effective design choice is usually **capability-specific and stage-dependent**, guided by explicit decision rights, funding and talent models, automated guardrails, and measured outcomes, and not by an organizational diagram alone. Embedding sustainability ownership, cost and emissions transparency, and asset lifecycle coordination into the model aligns operating design with digital maturity and sustainability goals. Because definitions and practices vary, each organization should document its own terminology and review the model as strategy, technology, and context evolve.

**Related Topics**

- Digital governance frameworks and decision rights design
- Product-oriented and platform operating models
- Team topologies and cognitive load management
- Data mesh and federated data governance
- Center of excellence design and operation
- Shared services and global business services
- Funding models: chargeback, showback, and product funding
- Organizational change management for operating model transitions
- Digital maturity assessment models