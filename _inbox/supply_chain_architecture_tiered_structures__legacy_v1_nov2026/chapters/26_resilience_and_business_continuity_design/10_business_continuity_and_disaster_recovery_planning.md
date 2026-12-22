## Business Continuity and Disaster Recovery Planning


### Overview

**Business Continuity Management (BCM)** is the organizational capability to keep delivering products and services at acceptable, pre-agreed levels during and after a disruptive incident. **Business Continuity Planning (BCP)** is the documented set of procedures that implements that capability. **Disaster Recovery Planning (DRP)** is the narrower discipline of restoring technology, data, facilities, and infrastructure after a disruption.

In a tiered supply chain, a focal firm (the OEM or brand owner, sometimes called Tier 0) depends on Tier 1 suppliers, who depend on Tier 2 suppliers, who in turn depend on Tier 3 and deeper suppliers. Continuity planning is harder here for four reasons:

- **Limited sub-tier visibility.** Many firms know their Tier 1 suppliers well but cannot name Tier 3+ suppliers of critical inputs.
- **Hidden common-cause dependencies.** Two "independent" Tier 1 suppliers may buy from the same Tier 3 source, a single foundry, or a single port.
- **Cascading failure.** A disruption at a deep tier propagates upstream-to-downstream, often with a delay, and the delay is the window in which response is possible.
- **Divided control.** The focal firm owns the consequences but does not own the recovery assets, so continuity must be achieved through contracts, governance, and collaboration.

**Key Points**

- BCP answers "how do we keep the business running (or degrade gracefully)?". DRP answers "how do we restore the failed assets?". Both are subsets of BCM.
- Planning is driven by quantified time objectives (MTPD, RTO, RPO, WRT) derived from a Business Impact Analysis (BIA), not by generic checklists.
- Supply chain continuity extends the BIA across tiers and converts findings into sourcing strategy, inventory policy, contractual obligations, and tested response plans.
- A plan that is never exercised should be treated as an unvalidated hypothesis.

### Standards and Frameworks

| Standard / Framework | Scope | Relevance |
| --- | --- | --- |
| ISO 22301 (Business continuity management systems — Requirements) | Certifiable BCMS requirements; the 2019 edition has an amendment adding climate-change considerations | Core management-system backbone |
| ISO 22313 | Guidance for applying ISO 22301 | Implementation guidance |
| ISO 22317 | Guidelines for Business Impact Analysis | BIA method |
| ISO 22318 | Guidelines for supply chain continuity | Directly addresses upstream and downstream dependencies |
| ISO 28000 | Security and resilience management systems for supply chains | Supply chain security and resilience |
| ISO/IEC 27031 | ICT readiness for business continuity | DR of information systems |
| NIST SP 800-34 Rev. 1 | Contingency planning guide for information systems | DR plan structure and IT recovery strategies |
| NIST Cybersecurity Framework (CSF 2.0) | Includes a "Recover" function | Cyber incident recovery |
| BCI Good Practice Guidelines; DRI Professional Practices | Practitioner lifecycle models | Program lifecycle |

Standard editions and numbering change over time, so verify the current edition before citing or certifying against one.

### Core Terminology and Time Objectives

| Term | Definition |
| --- | --- |
| **MTPD / MAO** (Maximum Tolerable Period of Disruption / Maximum Acceptable Outage) | The time after which the impact of not delivering a product or service becomes unacceptable |
| **RTO** (Recovery Time Objective) | Target time to resume the activity or system at an agreed minimum level; must be shorter than MTPD |
| **RPO** (Recovery Point Objective) | Maximum tolerable data loss, expressed as time between the last recoverable data point and the disruption |
| **WRT** (Work Recovery Time) | Time needed after systems are restored to verify data, clear backlogs, and resume normal operations |
| **MBCO** (Minimum Business Continuity Objective) | Minimum level of products or services acceptable during the disruption |
| **TTR** (Time-to-Recover) | Time for a supply node (a supplier, plant, or lane) to return to full function |
| **TTS** (Time-to-Survive) | How long the downstream network can keep meeting demand without that node, given inventory and alternate sources |

The relationship between the objectives is:

$$\text{RTO} + \text{WRT} \le \text{MTPD}$$

For a supply node, the downstream impact window is:

$$t_{impact} = \max(0,\ TTR - TTS)$$

If $TTS \ge TTR$, the node's disruption is absorbed without customer impact. The goal of continuity design is to drive $t_{impact}$ toward zero for critical nodes at an acceptable cost.

### The BCM Lifecycle

The BCI-style lifecycle has six stages: policy and program management, embedding, analysis, design, implementation, and validation. It is iterative: validation findings feed back into analysis.

```mermaid
flowchart LR
    A["Policy and Program Management"] --> B["Analysis: BIA and Risk Assessment"]
    B --> C["Design: Continuity Strategies"]
    C --> D["Implementation: BCP and DRP Documents"]
    D --> E["Validation: Exercise, Maintain, Review"]
    E --> B
    A --> F["Embedding: Culture, Training, Awareness"]
    F --> E
```

### Tiered Supply Chain Disruption Cascade

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Tiered Supply Chain Disruption Cascade (svg_diagram)</title>
<rect width="760" height="340" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Tiered Supply Chain Disruption Cascade (svg_diagram)</text>

<text x="80" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Tier 3</text>

<text x="230" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Tier 2</text>

<text x="380" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Tier 1</text>

<text x="530" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Focal Firm</text>

<text x="680" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Market</text>

<rect x="20" y="60" width="120" height="50" rx="6" fill="#fde2e2" stroke="#c0392b" stroke-width="2" />
<text x="80" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Raw Material A</text>
<text x="80" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">DISRUPTED</text>
<rect x="20" y="200" width="120" height="50" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="80" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Raw Material B</text>
<rect x="170" y="60" width="120" height="50" rx="6" fill="#fff4e0" stroke="#d98e04" stroke-width="1.5" />
<text x="230" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Component Maker 1</text>
<rect x="170" y="200" width="120" height="50" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="230" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Component Maker 2</text>
<rect x="320" y="130" width="120" height="50" rx="6" fill="#fff4e0" stroke="#d98e04" stroke-width="1.5" />
<text x="380" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Module Supplier</text>
<rect x="470" y="130" width="120" height="50" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="530" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Focal Firm / OEM</text>
<rect x="620" y="130" width="120" height="50" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="680" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Customers</text>
<line x1="140" y1="85" x2="168" y2="85" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrRed)" />
<line x1="140" y1="225" x2="168" y2="225" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="290" y1="90" x2="318" y2="145" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrRed)" />
<line x1="290" y1="220" x2="318" y2="167" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="440" y1="155" x2="468" y2="155" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrRed)" />
<line x1="590" y1="155" x2="618" y2="155" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />

<text x="380" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Buffer stock and alternate sources at each tier delay or absorb the cascade (TTS).</text>

<text x="380" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Customer impact begins only when TTR exceeds TTS: t_impact = max(0, TTR - TTS).</text>

<text x="380" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#c0392b`">Red dashed path = propagation of the Tier 3 disruption</text>

</svg>

### Step 1: Governance, Scope, and Policy

Establish the program before analysis.

- **Policy and scope.** Define which products, sites, regions, and tiers are in scope. State the continuity objectives and the risk appetite (for example, "no customer-facing stock-out longer than 5 days for Category A products").
- **Roles.** Executive sponsor, BCM program lead, crisis management team (CMT), incident/continuity teams per site, procurement and supplier-management owners, IT DR owner, and communications lead.
- **Decision rights.** Pre-authorize who can declare an incident, activate alternate sources, release emergency spend, and communicate externally.
- **Resourcing.** Fund buffer inventory, qualification of alternates, and exercises as explicit budget lines, not as discretionary costs.

### Step 2: Supply Chain Mapping Across Tiers

Mapping converts "we think we have redundancy" into an auditable dependency graph.

**Mapping process**

1. Start from critical finished products and walk the multi-level bill of materials (BOM).
2. For each critical part, record suppliers, manufacturing sites, and sub-tier sources.
3. Record logistics nodes: ports, airports, border crossings, cross-docks, and carriers.
4. Record shared enablers: electricity, water, specialty gases, tooling, software, and key personnel.
5. Request sub-tier disclosure contractually, and supplement it with trade data, supplier self-reporting, and third-party risk-intelligence platforms.

**Minimum data model**

| Entity | Key attributes |
| --- | --- |
| Part | ID, product use, annual volume, unit cost, lead time, qualification time for alternates |
| Supplier site | Legal entity, geolocation, tier, capacity, sole/dual/multi-source flag, certifications |
| Edge (supplies) | From site, to site, part, share of volume, transit mode, lead time |
| Dependency | Shared utility, port, or technology across sites |
| Time attributes | Estimated TTR, existing inventory coverage, MTPD of the consuming process |

**Example: detecting sole-source parts and hidden shared dependencies**

```python
from collections import defaultdict

# part -> suppliers that can supply it (Tier 1 view)
sources = {
    "MCU-32":  ["FabCo"],
    "PCB-4L":  ["BoardWorks", "CircuitPro"],
    "HARNESS": ["WireLink", "CableOne"],
}

# supplier -> upstream (sub-tier) suppliers it depends on
upstream = {
    "BoardWorks": ["CopperFoil-A"],
    "CircuitPro": ["CopperFoil-A"],
    "WireLink":   ["PolyChem"],
    "CableOne":   ["PolyChem-Alt"],
}

def sole_sourced(sources):
    return [part for part, sup in sources.items() if len(sup) == 1]

def hidden_concentration(sources, upstream):
    """Parts with 2+ suppliers whose suppliers ALL share an upstream node."""
    findings = {}
    for part, suppliers in sources.items():
        if len(suppliers) < 2:
            continue
        counts = defaultdict(int)
        for s in suppliers:
            for u in set(upstream.get(s, [])):
                counts[u] += 1
        shared = [u for u, c in counts.items() if c == len(suppliers)]
        if shared:
            findings[part] = shared
    return findings

print("Sole-sourced parts:", sole_sourced(sources))
print("Hidden shared upstream dependencies:", hidden_concentration(sources, upstream))
```

**Output**

```text
Sole-sourced parts: ['MCU-32']
Hidden shared upstream dependencies: {'PCB-4L': ['CopperFoil-A']}
```

`PCB-4L` looks dual-sourced at Tier 1 but is effectively single-sourced at Tier 2/3 because both suppliers depend on `CopperFoil-A`. `HARNESS` has genuinely independent upstream paths in this data set. Real graphs are larger and need data cleansing, but the logic is the same.

### Step 3: Risk Assessment

Risk assessment identifies the threats and the vulnerabilities that give them leverage. The BIA (next step) then quantifies the consequences.

**Threat categories**

| Category | Examples |
| --- | --- |
| Natural hazards | Earthquake, flood, typhoon, wildfire, drought affecting water or river transport |
| Technological | Fire or explosion at a plant, power grid failure, ERP or EDI outage |
| Cyber | Ransomware at a supplier, compromise of a logistics platform, software supply chain attack |
| Geopolitical / regulatory | Sanctions, export controls, tariffs, border closures, conflict |
| Human / social | Strikes, pandemics, loss of key personnel |
| Commercial | Supplier insolvency, acquisition, capacity reallocation to a competitor |
| Logistics | Port congestion, canal or strait blockage, carrier failure |

**Risk exposure**

$$RE = P \times I$$

where $P$ is the likelihood over a period and $I$ is the impact. Because tail events have very low $P$ and very high $I$, scoring on $RE$ alone can understate them. Pair it with a scenario-based view: "assume this node is gone for $TTR$ days, regardless of probability."

**Vulnerability factors to score per node:** sole-source status, geographic concentration, financial health, absence of tested BCP, long qualification time for replacements, long lead time, specialized tooling, single transport corridor.

### Step 4: Business Impact Analysis (BIA)

The BIA identifies time-critical activities and quantifies how impact grows with the duration of the outage. For supply chains it should be run at the focal firm and extended to critical suppliers.

**Procedure**

1. List prioritized products and the processes that produce and deliver them.
2. Map each process to its dependencies: people, sites, systems, suppliers, utilities.
3. Estimate impact over time (for example at 1 day, 3 days, 1 week, 2 weeks, 1 month): lost revenue, penalties, contractual breach, regulatory exposure, customer attrition, reputational harm.
4. Set MTPD per process, then RTO, RPO, and the minimum acceptable level (MBCO).
5. Identify the resources needed at the minimum level and the single points of failure.

**Example BIA extract**

| Process | Key dependency | Impact at 3 days | Impact at 14 days | MTPD | RTO | RPO | MBCO |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Final assembly, Line 1 | Module Supplier (Tier 1) | Line stoppage; late delivery penalties | Customer contract at risk | 7 days | 4 days | n/a | 60% output |
| Order management | ERP + EDI gateway | Orders queue; manual entry possible | Revenue recognition delays | 2 days | 8 hours | 15 minutes | Manual order entry |
| Warehouse picking | WMS | Manual picking with paper | Accuracy and throughput decline | 3 days | 24 hours | 1 hour | 70% throughput |

Use the BIA result to set a **recovery priority sequence**, such as the order in which processes, sites, and supplier relationships are restored when resources are limited.

### Step 5: Continuity Strategy Design

Strategies are selected per critical node by comparing the cost of mitigation against the reduction in expected loss and the achievability of the time objectives.

**Strategy catalogue**

| Strategy | Mechanism | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Dual / multi-sourcing | Qualify two or more suppliers per critical part | Reduces single-source risk | Lower volume leverage, qualification cost, risk of shared sub-tier dependencies |
| Geographic diversification | Separate regions, utilities, and ports | Mitigates regional events | Higher logistics and coordination cost |
| Buffer / safety stock | Hold strategic inventory of critical parts | Immediate protection; increases TTS | Holding cost, obsolescence, working capital |
| Pre-qualified alternates | Alternate sources approved but not active | Cuts qualification time at lower cost | Ramp-up time still needed; alternates may deprioritize you |
| Capacity reservation | Contracted surge capacity at alternates | Faster scaling | Reservation fees |
| Design flexibility | Standardized or interchangeable components, second-source-friendly designs | Structural resilience | Engineering investment |
| Tooling and IP escrow | Own or have access to molds, dies, programs | Enables relocation | Management overhead |
| Vendor-managed or consignment inventory | Stock held near your sites | Lower response time | Contract complexity |
| Postponement and risk pooling | Delay differentiation; centralize inventory | Flexibility with less stock | Network redesign |
| Manual workarounds and degraded modes | Paper processes, alternate routing | Low cost | Limited throughput |
| Contingent business interruption insurance | Transfers financial loss | Financial recovery | Does not restore operations; has exclusions and waiting periods |

**Quantitative guidance: buffer sizing against recovery time**

**Example**

A critical part has daily demand of 500 units, unit cost $12, and a daily contribution-margin loss of $150,000 if the line stops. The sole supplier has an estimated $TTR = 21$ days, and a pre-qualified alternate can ramp in 14 days. Existing coverage is 2 days of stock ($TTS = 2$). Disruption probability is 5% per year. The holding cost rate is 20% per year.

- Without extra buffer: shortfall is $21 - 2 = 19$ days. Expected annual loss is $0.05 \times 19 \times 150000 = \$142{,}500$.
- Add a 14-day buffer (to bridge until the alternate is live): buffer is $500 \times 14 = 7000$ units, an inventory value of $7000 \times 12 = \$84{,}000$, and annual holding cost of $0.20 \times 84000 = \$16{,}800$.
- With the buffer: $TTS = 16$, shortfall is $21 - 16 = 5$ days. Expected annual loss is $0.05 \times 5 \times 150000 = \$37{,}500$.
- Net expected benefit: $142500 - 37500 - 16800 = \$88{,}200$ per year.

This is a simplified model: it ignores demand variability, partial supply, expedite costs, and tail-risk aversion. Treat it as a screening calculation rather than a final decision.

**Quantitative guidance: availability across tiers**

For nodes in series, chain availability is the product of node availabilities; with redundancy at a tier, the tier's availability rises:

$$A_{series} = \prod_{i} A_i \qquad A_{parallel} = 1 - \prod_{i}(1 - A_i)$$

**Example**

Three tiers each have $A = 0.95$. Without redundancy, $A_{chain} = 0.95^3 \approx 0.857$. If Tier 2 is dual-sourced with independent suppliers, $A_{tier2} = 1 - 0.05^2 = 0.9975$, so $A_{chain} = 0.95 \times 0.9975 \times 0.95 \approx 0.900$. The independence assumption fails if both Tier 2 suppliers share a Tier 3 source (common-cause failure), which is why the dependency mapping step matters.

### Step 6: Disaster Recovery for Supply Chain Systems

Supply chain operations depend on ERP, planning (APS), WMS, TMS, EDI/API gateways, supplier portals, MES/SCADA in plants, and IoT/track-and-trace platforms. DR planning for these systems is driven by the RTO and RPO found in the BIA.

**DR strategy tiers (indicative)**

| Pattern | Description | Typical RTO | Typical RPO | Relative cost |
| --- | --- | --- | --- | --- |
| Backup and restore | Periodic backups restored into new infrastructure | Hours to days | Hours (backup interval) | Lowest |
| Pilot light | Data continuously replicated; minimal core services pre-provisioned | Tens of minutes to hours | Seconds to minutes | Low to moderate |
| Warm standby | Scaled-down but running copy of the stack | Minutes | Seconds to minutes | Moderate to high |
| Active/active multi-site | Traffic served from multiple sites at once | Near zero | Near zero | Highest |

The ranges above are indicative and vary with architecture, data volume, and automation maturity. Validate with your own tests.

Achieved RPO is approximately bounded by the longer of the backup interval and the replication lag:

$$RPO_{achieved} \approx \max(\text{backup interval},\ \text{replication lag})$$

**Design practices**

- **3-2-1-1-0 backup rule:** three copies, on two media types, one offsite, one offline or immutable, and zero errors after restore verification. Immutable and offline copies matter for ransomware recovery.
- **Dependency-ordered recovery:** restore identity, network, and databases before application tiers; document the sequence.
- **EDI and integration failover:** duplicate AS2/SFTP/API endpoints, retain trading-partner certificates and connection details in the DR environment, define message replay and de-duplication rules, and agree on a manual fallback (email or portal) with key partners.
- **Operational technology (OT):** keep offline copies of PLC programs, MES configurations, and golden images; maintain spare critical hardware; segment networks so IT compromise does not halt plants.
- **Data integrity:** reconcile inventory, open orders, and in-transit shipments after failover; define a "source of truth" rule for conflicts.
- **Cloud considerations:** design for region-level failure, not just availability-zone failure; avoid hidden single-provider control-plane dependencies; test restores in the secondary region.
- **Third-party SaaS:** obtain the provider's RTO/RPO commitments, export data regularly, and plan for provider outage.

### Step 7: Plan Documentation

A usable plan is concise, role-based, and action-oriented.

**BCP structure**

1. Purpose, scope, and activation criteria
2. Roles, authorities, and contact lists (with alternates)
3. Incident assessment checklist
4. Response procedures per scenario type (site loss, supplier loss, IT loss, logistics loss, people loss)
5. Recovery priorities and MBCO
6. Alternate sourcing playbooks (who to call, quantities, qualification status, ramp-up time, pricing terms)
7. Communication plan (internal, customers, suppliers, regulators, media)
8. Resource requirements (people, equipment, workspace, data)
9. Return-to-normal criteria and post-incident review process
10. Appendices: BIA summary, maps, contracts, templates

**Example: a machine-readable playbook fragment**

```yaml
playbook: sole-source-component-supplier-outage
version: 1.4
owner: head-of-supply-continuity
activation_criteria:
  - supplier_site_unavailable_hours: ">= 24"
  - supplier_estimated_ttr_days: "> inventory_coverage_days"
severity_levels:
  S1: "Projected line stoppage within 7 days"
  S2: "Projected stoppage within 14 days"
steps:
  - id: 1
    action: "Confirm facts with supplier crisis contact; obtain recovery estimate"
    owner: supplier-manager
    target_minutes: 120
  - id: 2
    action: "Compute days of coverage: on-hand + in-transit + WIP by site"
    owner: planning-lead
    target_minutes: 240
  - id: 3
    action: "Activate alternate supplier under pre-negotiated capacity agreement"
    owner: category-director
    approval: cmt-chair
    target_hours: 24
  - id: 4
    action: "Expedite qualification tasks and first-article inspection"
    owner: quality-lead
  - id: 5
    action: "Re-prioritize allocation to highest-margin and contract-critical customers"
    owner: sales-ops
  - id: 6
    action: "Notify affected customers with revised delivery projections"
    owner: customer-comms
    target_hours: 48
exit_criteria:
  - "Primary supplier delivering at >= 90% of planned volume for 10 consecutive days"
```

Format and fields are illustrative; adapt to your tooling.

### Incident Response and Invocation

```mermaid
flowchart TD
    A["Detect: monitoring, supplier notice, news, sensors"] --> B["Assess: scope, affected parts, TTR vs TTS"]
    B --> C{"Activation criteria met?"}
    C -- "No" --> D["Monitor and log; set re-assessment time"]
    D --> B
    C -- "Yes" --> E["Declare incident and convene crisis team"]
    E --> F["Respond: protect people, allocate stock, trigger alternates"]
    F --> G["Communicate: customers, suppliers, regulators, staff"]
    F --> H["Recover: restore operations at MBCO level"]
    H --> I["Restore: return to normal operations and backlog clearance"]
    I --> J["Review: lessons learned and plan updates"]
    J --> K["Update BIA, strategies, and exercises"]
```

**Practical rules**

- Use predefined, measurable activation triggers (such as projected inventory coverage below a threshold) rather than subjective judgment.
- Establish early whether the event is a localized disruption or a systemic one; systemic events (many firms competing for the same alternate capacity) require faster action on allocation and reservations.
- Maintain a decision log with timestamps; it supports post-incident review, insurance claims, and regulatory reporting.
- Plan for the "second wave": staff fatigue, quality escapes from rushed alternates, and inventory imbalances.

### Tiered Supplier Requirements and Governance

Because recovery assets sit with suppliers, continuity obligations must be tiered by criticality and flowed down contractually.

**Supplier criticality scoring**

A simple weighted model:

$$S = \sum_{i} w_i x_i, \qquad \sum_{i} w_i = 1$$

where $x_i$ are normalized factor scores (spend share, sole-source status, qualification time, TTR vs coverage gap, geographic concentration, financial risk) and $w_i$ are weights set by the risk committee.

**Obligations by criticality class**

| Class | Typical criteria | Continuity obligations |
| --- | --- | --- |
| Critical | Sole/limited source, short MTPD, long qualification time | Documented and tested BCP; shared BIA; annual joint exercise; agreed RTO and notification windows; sub-tier disclosure for critical inputs; audit rights; capacity reservation or inventory commitments |
| High | Significant spend or substitution cost | Documented BCP; annual attestation; incident notification SLA; sub-tier disclosure on request |
| Medium | Substitutable with moderate effort | Questionnaire; incident notification clause |
| Low | Commodity, many alternates | Self-attestation; standard terms |

**Contract clauses to consider** (legal review required)

- Incident notification within a stated number of hours, with named contacts
- Obligation to maintain and test a BCP and DRP, and share summary results
- Flow-down of equivalent requirements to critical sub-tier suppliers
- Right to audit and to participate in exercises
- Safety-stock or last-time-buy provisions; consignment arrangements
- Tooling ownership, IP escrow, and relocation assistance
- Allocation priority during shortages
- Step-in or transfer-of-production rights
- Cyber-security and data-recovery requirements aligned to RTO/RPO

**Monitoring**

Combine periodic assessments with continuous signals: financial-health indicators, geo-hazard alerts, news and sanctions screening, shipment tracking, and supplier-reported capacity. Alert thresholds should feed the activation criteria in the plans.

### Testing, Exercising, and Maintenance

| Exercise type | Description | Typical use |
| --- | --- | --- |
| Plan review / checklist | Owners verify contacts, contracts, and data currency | Frequent, low effort |
| Walkthrough | Team steps through the plan against a scenario | Onboarding, plan debugging |
| Tabletop | Facilitated discussion of a realistic scenario with injects | Decision-making and communications |
| Simulation / functional | Teams perform actual tasks (such as re-allocating inventory in a sandbox) | Validate procedures and systems |
| Technical failover | Switch workloads to the DR environment; restore from backup | Validate RTO and RPO |
| Full-scale / joint with suppliers | Live relocation or alternate activation, often with suppliers | Highest assurance, highest cost |

Common practice is to exercise critical plans at least annually and after significant change [Inference: frequency should follow risk and regulatory requirements, not a fixed rule].

**Scenario design tips**

- Use a Tier 3 or Tier 4 event (such as the loss of a single-site material producer) to test whether sub-tier visibility works.
- Include simultaneous disruptions, such as a port closure together with a cyber incident at a carrier.
- Inject realistic friction: unreachable contacts, conflicting information, alternates with insufficient capacity.
- Record the actual time taken for each step and compare it to RTO and TTR assumptions.
- Track corrective actions to closure with named owners and dates.

**Maintenance triggers:** new products or suppliers, plant or system changes, mergers, regulatory change, incident lessons, and exercise findings.

### Metrics and KPIs

| Metric | Definition | Purpose |
| --- | --- | --- |
| Critical-node mapping coverage | % of critical parts with mapped suppliers to Tier N | Visibility |
| Sole-source exposure | % of critical spend or parts with a single effective source (including hidden shared dependencies) | Concentration |
| Coverage ratio | $CR = \dfrac{\text{days of coverage}}{TTR}$ for each critical node; target $CR \ge 1$ | Time-to-survive adequacy |
| Supplier BCP maturity | % of critical suppliers with a tested plan in the last 12 months | Supplier readiness |
| Mean time to assess exposure | Time from alert to a list of affected parts, sites, and orders | Response speed |
| RTO/RPO attainment | Achieved vs target in tests and real incidents | Recovery capability |
| Exercise finding closure | % of corrective actions closed on time | Continuous improvement |
| Cost of resilience | Holding, reservation, and qualification cost as % of revenue | Economics |

### Maturity Model

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Reactive; Tier 1 contacts only; no formal BIA |
| 2. Documented | Basic BCP and DRP; limited testing; supplier questionnaires |
| 3. Managed | BIA-driven objectives; critical suppliers mapped to Tier 2; annual exercises |
| 4. Integrated | Multi-tier visibility for critical parts; contractual flow-down; quantified TTR/TTS; joint exercises |
| 5. Adaptive | Continuous monitoring, scenario simulation (for example digital twins), automated triggers, resilience embedded in product and network design |

### Illustrative Historical Cases

Details below come from widely cited public accounts and should be verified against primary sources before formal citation.

- **2000, Philips semiconductor plant fire (New Mexico).** Two major handset makers depended on the same plant for certain chips. One reportedly escalated early and secured alternate capacity; the other reportedly responded more slowly and suffered substantial lost sales. Lesson: detection and escalation speed, plus pre-built relationships with alternates, can decide outcomes.
- **2011, Tōhoku earthquake and tsunami.** Disruption at a limited number of specialized upstream facilities (notably microcontroller and materials suppliers) rippled through automotive and electronics supply chains. Several manufacturers afterward built deeper multi-tier databases of parts and sites to speed exposure assessment. Lesson: sub-tier mapping and specialized-part concentration.
- **2021, Suez Canal blockage.** A single vessel grounding halted a major trade corridor for several days. Lesson: logistics chokepoints are single points of failure, and inventory positioning and rerouting options need pre-planning.
- **2021–2022, semiconductor shortage.** Demand shocks, plant disruptions, and long lead times combined. Lesson: long qualification and capacity-reservation lead times reduce flexibility, and allocation priority is valuable during shortages.

### Common Pitfalls

- Treating redundancy at Tier 1 as sufficient while ignoring shared Tier 2/3 dependencies.
- Setting RTOs that no one has tested, or that depend on suppliers who have not agreed to them.
- Writing plans that are long, generic, and not role-based; responders will not use them under stress.
- Stale contact lists and unmaintained alternate-supplier qualifications.
- Over-investing in IT DR while ignoring physical flows (inventory, logistics, labor).
- Backups that are connected and mutable, and therefore exposed to the same ransomware event.
- Skipping the recovery of work backlog (WRT), which can extend actual downtime well beyond the technical RTO.
- Relying solely on insurance, which compensates financially but does not restore deliveries or customer trust.
- No post-incident review, so each event teaches nothing.

**Conclusion**

Effective business continuity and disaster recovery planning for tiered supply chains rests on a repeatable chain of reasoning: map dependencies across tiers, quantify consequences through BIA, compare TTR with TTS for every critical node, choose strategies where mitigation cost is justified by reduced exposure, document role-based plans with measurable triggers, push obligations down to suppliers by criticality, and prove the whole system through progressively realistic exercises. The numerical examples here are simplified and illustrative; real decisions should use organization-specific data, account for uncertainty and tail risk, and be reviewed against applicable legal, contractual, and regulatory requirements. Actual behavior of suppliers, systems, and markets during a disruption may vary from plan assumptions.

**Related Topics**

- Multi-tier supply chain visibility and sub-tier mapping techniques
- Supplier risk monitoring and early-warning systems
- Single-source, dual-source, and multi-source sourcing strategy economics
- Safety stock optimization under disruption risk
- Supply chain stress testing and digital twin simulation
- Contingent business interruption insurance
- ICT disaster recovery architecture (backup, replication, multi-region)
- Cyber resilience and ransomware recovery for operational technology
- Crisis management and crisis communications
- Supplier contract design for resilience (flow-down, step-in rights, allocation)
- ISO 22301 certification and audit preparation
- Regulatory expectations for operational resilience and third-party risk