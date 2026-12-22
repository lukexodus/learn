## Crisis Management, Incident Command and Recovery Playbooks


### Overview

**Crisis management** is the set of leadership, decision-making, coordination, and communication practices an organization uses to handle events that threaten its people, operations, reputation, or viability. **Incident command** is the structured, scalable command-and-control model used to run the operational response. **Recovery playbooks** are pre-built, scenario-specific procedures that turn plans into executable steps with owners, timings, and decision criteria.

Quick refresher on terms used throughout:

- **Business Impact Analysis (BIA):** the analysis that quantifies how business impact grows with outage duration and sets time objectives.
- **MTPD (Maximum Tolerable Period of Disruption):** the time after which not delivering a product or service becomes unacceptable.
- **RTO (Recovery Time Objective):** target time to resume an activity at an agreed minimum level.
- **TTR (Time-to-Recover):** time for a supply node (supplier site, plant, lane) to return to full function.
- **TTS (Time-to-Survive):** how long the downstream network can keep serving demand without that node, given inventory and alternate sources.

In a tiered supply chain (focal firm, Tier 1, Tier 2, Tier 3 and deeper), crisis management has distinctive difficulties:

- **The event often happens outside your walls.** A fire at a Tier 3 plant may be reported first by news or a distributor rather than by your own systems.
- **Authority is divided.** The focal firm bears the consequences but does not control the recovery assets.
- **Time is asymmetric.** Detection and assessment delays consume the TTS window before any physical recovery action can start.
- **Many parties compete for the same scarce recovery capacity** (alternate suppliers, freight, expedite slots) during systemic events.

**Key Points**

- A crisis structure should be tiered (strategic, tactical, operational) so that leaders make decisions while specialists execute them.
- Incident command principles (unity of command, manageable span of control, management by objectives, common terminology) apply equally to a supply disruption, a cyber incident, or a plant emergency.
- A playbook is only useful if it has a measurable activation trigger, a named owner for each step, a time target, and exit criteria.
- The response is a race: total time to detect, assess, mobilize, and ramp an alternate must be shorter than the TTS.

### Standards and Reference Models

| Reference | Scope | Relevance |
| --- | --- | --- |
| ISO 22361 | Security and resilience: crisis management guidelines | Strategic crisis leadership, decision-making, and communication |
| ISO 22320 | Emergency management: guidelines for incident management | Command and control, coordination, information management |
| ISO 22301 | Business continuity management systems | Continuity framework the crisis layer plugs into |
| ISO 22318 | Guidelines for supply chain continuity | Upstream and downstream continuity considerations |
| ISO/IEC 27035 and NIST SP 800-61 | Information security and computer security incident handling | Cyber incident response lifecycle |
| NIMS / Incident Command System (ICS), FEMA | Standardized incident management used in the United States | Source of the functional section model used below |
| Gold / Silver / Bronze model | Strategic / tactical / operational command tiers used in UK civil protection | Mapping of command tiers to decision scope |

Editions, numbering, and revisions change over time, so verify the current version before citing or auditing against any of them.

### Crisis, Incident, and Disruption: Distinctions

| Term | Characteristics | Typical owner |
| --- | --- | --- |
| Disruption | Deviation from normal operations that routine processes can absorb | Functional manager |
| Incident | Event requiring a coordinated, time-bound response beyond routine capacity | Incident Commander |
| Crisis | Incident or accumulation of incidents that threatens strategic objectives, brand, safety, legal standing, or viability, and demands senior leadership decisions | Crisis Management Team |

An incident can escalate into a crisis if impact grows, if media or regulatory attention arrives, or if the response begins to fail. Escalation criteria should therefore be defined in advance, not left to judgment under stress.

### Tiered Command Structure

The structure below combines the strategic/tactical/operational tiering with ICS functional sections. It scales: for a small event, one person may fill several roles; for a large one, each box expands into a team.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img">
<title>Tiered Crisis Command Structure (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Tiered Crisis Command Structure (svg_diagram)</text>
<rect x="230" y="45" width="300" height="55" rx="6" fill="#fde2e2" stroke="#c0392b" stroke-width="2" />
<text x="380" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Strategic: Crisis Management Team</text>
<text x="380" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Policy, risk appetite, external stakes</text>
<rect x="230" y="130" width="300" height="55" rx="6" fill="#fff4e0" stroke="#d98e04" stroke-width="2" />
<text x="380" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Tactical: Incident Commander</text>
<text x="380" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Objectives, priorities, resource decisions</text>
<rect x="20" y="125" width="170" height="65" rx="6" fill="#f3f3f3" stroke="#777777" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="105" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Supplier and Partner</text>
<text x="105" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Crisis Contacts</text>
<text x="105" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">(Tiers 1 to 3)</text>
<rect x="570" y="125" width="170" height="65" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="655" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#222222">Command Staff</text>
<text x="655" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Safety, Public Information,</text>
<text x="655" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Liaison, Legal</text>
<line x1="380" y1="100" x2="380" y2="130" stroke="#555555" stroke-width="2" />
<line x1="190" y1="157" x2="230" y2="157" stroke="#777777" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="530" y1="157" x2="570" y2="157" stroke="#555555" stroke-width="1.5" />
<line x1="380" y1="185" x2="380" y2="208" stroke="#555555" stroke-width="2" />
<line x1="95" y1="208" x2="665" y2="208" stroke="#555555" stroke-width="2" />
<line x1="95" y1="208" x2="95" y2="230" stroke="#555555" stroke-width="2" />
<line x1="285" y1="208" x2="285" y2="230" stroke="#555555" stroke-width="2" />
<line x1="475" y1="208" x2="475" y2="230" stroke="#555555" stroke-width="2" />
<line x1="665" y1="208" x2="665" y2="230" stroke="#555555" stroke-width="2" />
<rect x="20" y="230" width="150" height="50" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="95" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Operations</text>
<rect x="210" y="230" width="150" height="50" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="285" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Planning</text>
<rect x="400" y="230" width="150" height="50" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="475" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Logistics</text>
<rect x="590" y="230" width="150" height="50" rx="6" fill="#eef3fb" stroke="#4a6fa5" stroke-width="1.5" />
<text x="665" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Finance / Admin</text>
<line x1="95" y1="280" x2="95" y2="320" stroke="#555555" stroke-width="1.5" />
<line x1="285" y1="280" x2="285" y2="320" stroke="#555555" stroke-width="1.5" />
<line x1="475" y1="280" x2="475" y2="320" stroke="#555555" stroke-width="1.5" />
<line x1="665" y1="280" x2="665" y2="320" stroke="#555555" stroke-width="1.5" />
<rect x="20" y="320" width="150" height="55" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="95" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Alternate Sourcing</text>
<text x="95" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">and Allocation Cell</text>
<rect x="210" y="320" width="150" height="55" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="285" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Exposure and</text>
<text x="285" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Demand Planning</text>
<rect x="400" y="320" width="150" height="55" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="475" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Transport and</text>
<text x="475" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Inventory Moves</text>
<rect x="590" y="320" width="150" height="55" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="665" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Spend Authorization</text>
<text x="665" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">and Claims</text>

<text x="380" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Top to bottom: strategic, tactical, functional sections, operational teams.</text>

<text x="380" y="421" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Dashed box = external parties coordinated through the Liaison function.</text>

</svg>

### Roles and Responsibilities

| Role | Core responsibilities |
| --- | --- |
| Crisis Management Team (CMT) chair | Strategic direction, approves high-impact decisions (customer allocation policy, public statements, major spend), interfaces with the board and regulators |
| Incident Commander (IC) | Owns the response; sets objectives and priorities; approves the action plan; delegates sections; may be the only person with authority to change objectives |
| Deputy IC | Supports the IC, covers shift changes, manages the decision log and battle rhythm |
| Safety Officer | Protects people; has authority to stop unsafe activity |
| Public Information Officer (PIO) | Drafts and releases approved communications; monitors media and social channels |
| Liaison Officer | Single point of contact for suppliers, carriers, customers' crisis contacts, authorities, and insurers |
| Legal and Compliance advisor | Contract rights, notification duties, privilege, competition-law constraints on information sharing |
| Operations Section Chief | Executes tactics: alternate sourcing, production re-sequencing, rerouting |
| Planning Section Chief | Situation assessment, exposure analysis, forecasting, action plan documentation |
| Logistics Section Chief | Resources: transport, warehousing, equipment, workspace, IT, staff support |
| Finance/Administration Chief | Emergency spend authority, cost tracking, insurance evidence, contract changes |

**Supply-chain-specific functions**

- **Supplier Crisis Liaison:** one named person per critical supplier relationship who owns contact during an incident.
- **Allocation Cell:** applies agreed rules to distribute scarce supply across customers or plants.
- **Control Tower Analyst:** maintains the common operating picture from ERP, transport visibility, supplier feeds, and external risk intelligence.
- **Quality and Compliance Lead:** validates emergency alternates, authorizes deviations, and manages recall or hold decisions.

### Incident Command Principles Applied to Supply Chains

| ICS principle | Supply chain application |
| --- | --- |
| Unity of command | Each person reports to one supervisor; avoids conflicting instructions to suppliers |
| Manageable span of control | Typically 3 to 7 direct reports, with 5 commonly cited as ideal; split sections when exceeded |
| Modular, scalable organization | Activate only the sections the event needs; add as it grows |
| Management by objectives | Objectives are specific, measurable, and time-bound, for example "restore 80% of Line 2 output within 10 days" |
| Incident Action Plan (IAP) | A written plan per operational period: objectives, assignments, resources, communications |
| Common terminology | Shared definitions of severity, coverage, "available inventory," "in transit" prevent misreads between functions and firms |
| Integrated communications | Predefined channels, a single source of truth, and a stated update cadence |
| Comprehensive resource management | Track alternate capacity, expedite slots, staff, and cash as a pool with allocation rules |
| Accountability and documentation | Decision log, assignment tracking, and timestamps |
| Unified command | When several organizations share responsibility for the incident, they set joint objectives while retaining their own authority |

### Severity Classification and Activation

Severity classification converts the TTR and TTS comparison into a response level. Let the coverage gap be:

$$G = \max(0,\ TTR - TTS)$$

If $G = 0$, the disruption is absorbed by buffers and alternate supply. If $G > 0$, customer impact is expected unless response actions close the gap.

| Level | Indicative trigger | Command activation | Update cadence |
| --- | --- | --- | --- |
| S1 Critical | Projected stoppage within 7 days, or safety, legal, or major reputational exposure | CMT convened; full incident command | Every 2 to 4 hours initially |
| S2 Major | Projected stoppage in 7 to 14 days | Incident Commander and core sections; CMT briefed and on standby | Twice daily |
| S3 Moderate | Gap exists but inventory coverage exceeds 14 days | Functional lead with Planning support | Daily |
| S4 Watch | Absorbed by buffers or alternates | Monitoring only; documented | At threshold change |

Thresholds are illustrative; calibrate them to your lead times, qualification times, and MTPD values from the BIA.

**Activation rules**

- Triggers must be measurable (coverage days, percentage of volume lost, safety flag), not purely subjective.
- Any trained person should be allowed to raise the level; only the designated authority may lower it.
- Over-escalate early and stand down later. The cost of a false activation is small compared with the cost of lost response hours.

### Crisis Lifecycle

```mermaid
flowchart TD
    A["Detect signal: supplier notice, sensor, news, customer call"] --> B["Triage and classify severity"]
    B --> C{"Severity S1 or S2?"}
    C -- "No" --> D["Handle through functional escalation and monitor"]
    D --> B
    C -- "Yes" --> E["Activate command structure and open decision log"]
    E --> F["Situation assessment: exposure, TTR, TTS, gap"]
    F --> G["Set objectives and issue Incident Action Plan"]
    G --> H["Execute: alternates, allocation, rerouting, communications"]
    H --> I["Review at each operational period"]
    I --> J{"Objectives met and exit criteria satisfied?"}
    J -- "No" --> F
    J -- "Yes" --> K["Transition to recovery and normalization"]
    K --> L["Stand down and conduct after-action review"]
    L --> M["Update playbooks, contracts, and exercises"]
```

**Indicative response timeline** (targets for a major event; calibrate to your risk profile):

| Time | Milestone |
| --- | --- |
| T+0 | Signal received and logged |
| T+1 hour | Initial triage and provisional severity |
| T+2 hours | Incident declared; command staff convened; Liaison contacts the affected supplier |
| T+4 hours | First situation report: affected parts, sites, orders, and a first estimate of coverage |
| T+8 hours | First action plan with objectives; holding statements to affected customers |
| T+24 hours | Alternate sourcing decisions; allocation rule approved; regulatory and contractual notifications assessed |
| T+72 hours | First stabilization review; decide whether to escalate, hold, or stand down |

### Situational Awareness and Exposure Assessment

The first question in any supply disruption is: which parts, sites, orders, and customers are affected, and when does it hurt? Answering it requires a pre-built dependency map (parts to suppliers to sub-tier sources, plus logistics nodes) linked to inventory and order data.

**Common Operating Picture inputs**

- Multi-tier bill of materials and supplier-site mapping
- On-hand, in-transit, and work-in-progress inventory by site
- Open purchase orders and customer orders with due dates
- Supplier status reports and recovery estimates
- Transport visibility, port and border status
- External risk feeds (weather, hazards, news, sanctions)

**Race condition:** response succeeds only if the time to mobilize an alternate is shorter than the TTS.

$$T_{detect} + T_{assess} + T_{mobilize} + T_{ramp} \le TTS$$

**Example**

A critical part has $TTS = 10$ days. Detection plus assessment plus mobilization takes 2 days, and a pre-qualified alternate needs 14 days to ramp.

- Total response time: $2 + 14 = 16$ days.
- Shortfall: $16 - 10 = 6$ days.
- Options: expedite the alternate's ramp, ration existing stock through allocation, redesign or substitute a part with engineering approval, or accept the stoppage and plan customer communication.

Reducing $T_{detect}$ and $T_{assess}$ is the cheapest lever, which is why exposure-mapping automation and supplier notification clauses are valuable.

**Example: automated severity triage**

```python
from dataclasses import dataclass

@dataclass
class Node:
    part: str
    coverage_days: float   # on-hand + in-transit + WIP, in days of demand
    ttr_days: float        # supplier's estimated time-to-recover
    daily_loss: float      # margin lost per day of line stoppage (USD)

def classify(n: Node):
    gap = max(0.0, n.ttr_days - n.coverage_days)
    if gap == 0:
        return "S4", gap
    if n.coverage_days <= 7:
        return "S1", gap
    if n.coverage_days <= 14:
        return "S2", gap
    return "S3", gap

nodes = [
    Node("A", coverage_days=10, ttr_days=21, daily_loss=150_000),
    Node("B", coverage_days=30, ttr_days=14, daily_loss=80_000),
    Node("C", coverage_days=4,  ttr_days=6,  daily_loss=40_000),
]

rows = []
for n in nodes:
    sev, gap = classify(n)
    rows.append((sev, -gap * n.daily_loss, n.part, gap, gap * n.daily_loss))

for sev, _, part, gap, exposure in sorted(rows):
    print(f"{part}: severity={sev} gap_days={gap:.0f} exposure=${exposure:,.0f}")
```

**Output**

```text
C: severity=S1 gap_days=2 exposure=$80,000
A: severity=S2 gap_days=11 exposure=$1,650,000
B: severity=S4 gap_days=0 exposure=$0
```

Part C is classified S1 because its stoppage is imminent, even though its dollar exposure is smaller than Part A's. Part A has the largest exposure but more time to act. A real triage engine should also weigh safety, regulatory, and customer-contract factors, not just the time and cost values shown here.

### Decision-Making Under Pressure

**Decision rights matrix** (illustrative; adapt to your governance)

| Decision | Recommends | Approves | Consulted | Informed |
| --- | --- | --- | --- | --- |
| Declare incident and set severity | Planning Chief | Incident Commander | Liaison | CMT |
| Activate pre-qualified alternate supplier | Category lead | Incident Commander | Quality, Finance | CMT |
| Approve emergency spend above threshold | Finance Chief | CMT chair | Legal | Board, if material |
| Customer allocation policy | Allocation Cell | CMT chair | Sales, Legal | Affected customers |
| Release public statement | PIO | CMT chair | Legal | Incident Commander |
| Accept quality deviation for emergency part | Quality lead | Incident Commander with Quality sign-off | Engineering, Regulatory | CMT |

**Decision practices**

- **Maintain a decision log** with timestamp, decision, rationale, information available, owner, and review time. It supports after-action review, insurance claims, and regulatory inquiries.
- **Separate facts, assumptions, and unknowns** in every briefing. Mark each assumption with an expiry time so it gets rechecked.
- **Use short decision cycles** (observe, orient, decide, act, then observe again) and make reversible decisions quickly. Reserve slower deliberation for irreversible or high-cost decisions.
- **Assign a challenge role.** One person is tasked with questioning assumptions to counter groupthink and anchoring.
- **Pre-authorize.** Delegating spend limits, alternate activation, and expedite authority in advance removes approval delays from the critical path.

**Briefing format** (a compact structure for every update)

1. Situation: what happened, confirmed facts, and unknowns
2. Impact: parts, sites, customers, time to impact
3. Actions in progress and their status
4. Decisions needed, with options and a recommendation
5. Next update time

### Battle Rhythm and the Incident Action Plan

A **battle rhythm** is the fixed schedule of meetings, reports, and handoffs that keeps a response synchronized without constant ad hoc calls.

| Cadence item | Purpose | Typical frequency |
| --- | --- | --- |
| Command briefing | Align on objectives and decisions | Start of each operational period |
| Planning meeting | Build the next action plan | Before each operational period |
| Situation report | Distribute the common operating picture | Per severity cadence |
| Supplier call | Verify recovery estimates and issues | Daily or per severity |
| Customer communication window | Scheduled external updates | Per commitments |
| Shift handover | Transfer context safely | Every operational period or shift end |
| CMT briefing | Strategic decisions and risk review | Per severity |

An **operational period** is the planning interval for an action plan, commonly 12 to 24 hours for major incidents [Inference: choose it to match how quickly conditions change in your scenario].

**IAP contents:** objectives, organization chart and assignments, resource list, key contacts, communications plan, safety message, open risks, and the next review time.

**Handover protocol:** outgoing and incoming leaders overlap, review the decision log, open actions, pending approvals, and known risks, and the incoming leader confirms acceptance explicitly.

### Multi-Enterprise Coordination Across Tiers

Because recovery capacity lives in suppliers and logistics partners, crisis management extends beyond the focal firm.

**Coordination mechanisms**

- **Supplier crisis contacts and notification SLAs:** named contacts with 24/7 reachability and a required notification window after an event (for example a stated number of hours).
- **Joint or unified command:** for severe events involving a critical supplier, form a joint team with shared objectives, shared status data, and clear lines of authority, while each firm retains control of its own assets.
- **Sub-tier escalation:** the Tier 1 supplier is expected to engage its own Tier 2 and Tier 3 sources and share recovery information, supported by contractual flow-down.
- **Information-sharing protocol:** label shared material by sensitivity. The Traffic Light Protocol (TLP 2.0) uses TLP:RED, TLP:AMBER+STRICT, TLP:AMBER, TLP:GREEN, and TLP:CLEAR to specify permitted onward sharing.
- **Competition-law caution:** coordinating with other buyers of the same supplier can raise antitrust issues. Route information exchange about volumes, prices, or allocations through legal counsel.

**Allocation under scarcity**

When supply is insufficient, a pre-agreed allocation rule prevents ad hoc and inconsistent decisions. A weighted proportional rule assigns each customer $i$ with demand $d_i$ and priority weight $w_i$ a share of available supply $S$:

$$a_i = \min\left(d_i,\ S \cdot \frac{w_i d_i}{\sum_j w_j d_j}\right)$$

If any customer is capped at $d_i$, the surplus is redistributed among the others and the calculation repeats until supply is fully assigned or all demand is met.

**Example**

Available supply is $S = 600$ units. Customer X demands 500 with weight 3, Y demands 400 with weight 2, and Z demands 300 with weight 1.

- Weighted demands: $3 \times 500 = 1500$, $2 \times 400 = 800$, $1 \times 300 = 300$, total $2600$.
- Allocations: X gets $600 \times 1500 / 2600 \approx 346$; Y gets $600 \times 800 / 2600 \approx 185$; Z gets $600 \times 300 / 2600 \approx 69$.
- Total after rounding: $346 + 185 + 69 = 600$. No customer is capped, so no redistribution is needed.

Weights may reflect contractual commitments, safety criticality (for example medical or infrastructure customers), margin, and strategic importance. The weighting policy should be approved in advance by the CMT and reviewed by legal counsel.

### Crisis Communications

**Stakeholder map**

| Stakeholder | Primary need | Channel | Owner |
| --- | --- | --- | --- |
| Employees | Safety, clarity, what to do | Intranet, messaging, briefings | HR with PIO |
| Customers | Delivery impact and mitigation | Account managers, portal, direct notice | Sales ops and PIO |
| Suppliers and carriers | Instructions, priorities, support | Liaison calls, portal | Liaison Officer |
| Regulators and authorities | Required notifications | Formal filings | Legal |
| Investors and board | Financial and strategic impact | Briefings, disclosures | CFO, CMT chair |
| Media and public | Accurate, timely statements | Press statements, website | PIO |
| Insurers | Notice and evidence | Claims channels | Finance |

**Principles**

- Speak with one voice. Only the PIO or designated spokespeople release external statements.
- Be timely, factual, and honest about what is unknown. Commit to the next update time rather than speculating.
- Say what you are doing, not only what happened.
- Tailor technical depth by audience, but keep facts consistent across audiences.
- Keep records of every external statement.

**Holding statement template** (original, adapt to context)

> We are aware of [event] affecting [supplier or site]. Our priority is the safety of people involved. We have activated our continuity plans and are working with the affected supplier and alternate sources to protect deliveries. We are assessing the impact on specific orders and will contact affected customers directly by [time]. We will provide the next update by [time].

**Legal and regulatory notification duties.** Many jurisdictions impose deadlines. Examples include notifying a data protection authority of a personal data breach within a short fixed window under the EU GDPR, and disclosure obligations for material cyber incidents for companies subject to certain securities regulations. Product safety, environmental, and sector regulators may also require notice. Requirements vary by jurisdiction and change over time, so treat these as prompts for legal review rather than guidance.

### Recovery Playbooks

A **recovery playbook** is a scenario-specific, executable procedure that pre-decides the commonly needed actions so that responders spend time on judgment rather than invention.

**Anatomy of a playbook**

| Element | Description |
| --- | --- |
| Identifier and version | Unique ID, owner, last review date, change history |
| Scenario and scope | The event type and what is in or out of scope |
| Activation criteria | Measurable triggers and severity mapping |
| Roles | Named roles and alternates, not just job titles |
| Pre-requisites | Contracts, data, access, and stock that must already exist |
| Phased steps | Ordered actions with owner, target time, dependencies, and tooling |
| Decision points | Branches with criteria, for example "if alternate qualification exceeds 10 days, escalate to the CMT" |
| Communication triggers | Who is told what and when |
| Exit criteria | Measurable conditions to move to the next phase or stand down |
| Evidence and logging | What to record for review, claims, and audits |

**Recovery phases**

| Phase | Goal | Typical exit criteria |
| --- | --- | --- |
| 1. Stabilize | Protect people, stop further loss, confirm facts | Situation understood; communications issued |
| 2. Restore minimum | Reach the minimum business continuity objective (MBCO) | Output at agreed minimum level (for example 60% of normal) |
| 3. Scale | Ramp alternates, rebuild inventory, clear backlog | Service levels back within agreed range |
| 4. Normalize | Return to normal sourcing and processes; unwind emergency measures | Primary source stable; temporary measures closed |
| 5. Review | Learn and improve | After-action report approved; corrective actions assigned |

**Playbook library (starter set)**

| Playbook | Typical triggers | Key early actions |
| --- | --- | --- |
| Tier 1 or Tier 2 site loss (fire, flood, explosion) | Supplier notice, news, sensor, shipping stop | Confirm status, compute coverage, activate alternates, secure tooling and WIP, allocate stock |
| Logistics chokepoint disruption (port closure, canal or border blockage) | Carrier alerts, schedule slippage | Identify affected shipments, reroute by mode or lane, reposition inventory, communicate revised ETAs |
| Cyber incident at a supplier or logistics provider | Supplier advisory, unusual EDI or portal behavior | Isolate connections, switch to manual or alternate channels, validate message integrity, assess data exposure |
| Internal critical system outage (ERP, WMS, TMS, EDI) | Monitoring alerts | Invoke IT recovery, run manual order and shipping procedures, reconcile on restoration |
| Quality escape or recall | Complaint spike, test failure, regulator notice | Quarantine and trace lots, notify customers and authorities, root cause, controlled restart |
| Supplier insolvency or distress | Missed payments, covenant breach, credit signals | Secure inventory and tooling, negotiate payment terms or financing, accelerate alternate qualification |
| Labor action or pandemic-type workforce loss | Strike notice, absenteeism spike | Prioritize product mix, cross-train, adjust shifts, engage alternate capacity |
| Sanctions, export control, or trade restriction | Regulatory notice | Legal screening, halt affected flows, assess substitute sources and licensing |
| Natural hazard approaching (storm, flood forecast) | Forecast and warnings | Pre-position stock, protect sites, brief staff, confirm supplier readiness |

**Playbook selection flow**

```mermaid
flowchart TD
    A["Incident declared"] --> B{"Primary cause category?"}
    B -- "Physical site or equipment" --> C["Site loss playbook"]
    B -- "Transport or border" --> D["Logistics disruption playbook"]
    B -- "Cyber or system" --> E{"Whose systems?"}
    E -- "Internal" --> F["Internal system outage playbook"]
    E -- "Supplier or provider" --> G["Third-party cyber incident playbook"]
    B -- "Quality or safety" --> H["Quality escape and recall playbook"]
    B -- "Financial or legal" --> I["Insolvency or trade restriction playbook"]
    B -- "People" --> J["Workforce disruption playbook"]
    C --> K["Check for compound events"]
    D --> K
    F --> K
    G --> K
    H --> K
    I --> K
    J --> K
    K --> L["Run primary playbook and merge actions in one Incident Action Plan"]
```

Compound events (for example a port closure plus a carrier cyber incident) are common. Responders should run one integrated action plan rather than competing playbooks.

**Example: Tier 2 plant fire playbook (machine-readable fragment)**

```yaml
playbook: tier2-plant-fire
id: PB-02
version: 2.1
owner: head-of-supply-continuity
activation_criteria:
  - event: "supplier_site_fire_or_explosion"
  - or: "supplier_site_unavailable_hours >= 12"
severity_mapping:
  S1: "coverage_days <= 7 and ttr_days > coverage_days"
  S2: "coverage_days <= 14 and ttr_days > coverage_days"
phases:
  stabilize:
    - id: 1
      action: "Confirm worker safety and site status with supplier crisis contact"
      owner: supplier-liaison
      target_minutes: 60
    - id: 2
      action: "List all parts and customers dependent on the site (multi-tier dependency map)"
      owner: planning-chief
      target_minutes: 180
    - id: 3
      action: "Compute coverage and gap per part: on-hand, in-transit, WIP"
      owner: control-tower-analyst
      target_minutes: 240
    - id: 4
      action: "Place hold on non-critical consumption of affected parts"
      owner: operations-chief
      target_minutes: 240
  restore_minimum:
    - id: 5
      action: "Activate pre-qualified alternates; request expedited first-article inspection"
      owner: category-director
      approval: incident-commander
      target_hours: 24
    - id: 6
      action: "Secure tooling, molds, or programs at the damaged site if accessible"
      owner: supplier-liaison
      target_hours: 48
    - id: 7
      action: "Approve allocation rule and notify customers"
      owner: allocation-cell
      approval: cmt-chair
      target_hours: 24
  scale:
    - id: 8
      action: "Track alternate ramp against plan and rebuild buffer stock"
      owner: planning-chief
      cadence: daily
  normalize:
    - id: 9
      action: "Decide return to primary source after requalification and stable output"
      owner: category-director
      approval: incident-commander
exit_criteria:
  - "Output at or above MBCO for 5 consecutive days"
  - "Coverage ratio >= 1.0 for all affected parts"
```

Format, fields, and time targets are illustrative; adapt them to your tooling and risk profile.

### Playbook Engineering and Governance

**Playbooks as managed assets**

- **Version control:** store playbooks in a controlled repository with change history, reviewers, and approval records.
- **Ownership:** every playbook has an accountable owner and a review interval (for example annually and after any use or major change).
- **Linting:** automatically check structural quality, such as every step having an owner and a time target.
- **Data currency:** contact lists, alternate-supplier qualification status, contract terms, and stock policies are the most perishable content. Assign a data owner and verification schedule.
- **Accessibility under stress:** offer a one-page quick-reference card per scenario and keep an offline copy. Do not store the only copy in a system that the incident could disable.
- **Automation:** workflow engines or orchestration tools can create tasks, notify contacts, and populate the situation report from the playbook. Automation should assist, not replace, human decision points.

**Example: simple playbook validator**

```python
playbook = {
    "id": "PB-07",
    "steps": [
        {"id": 1, "action": "Confirm facts", "owner": "supplier-manager", "target_minutes": 120},
        {"id": 2, "action": "Compute coverage", "owner": None, "target_minutes": 240},
        {"id": 3, "action": "Activate alternate", "owner": "category-director"},
    ],
}

def validate(pb):
    problems = []
    for step in pb["steps"]:
        if not step.get("owner"):
            problems.append(f"{pb['id']} step {step['id']}: missing owner")
        if "target_minutes" not in step and "target_hours" not in step:
            problems.append(f"{pb['id']} step {step['id']}: missing target time")
    return problems

for p in validate(playbook):
    print(p)
```

**Output**

```text
PB-07 step 2: missing owner
PB-07 step 3: missing target time
```

### Training, Exercises, and Readiness

| Exercise | Description | Primary value |
| --- | --- | --- |
| Orientation briefing | Explains roles, tools, and playbooks | Awareness |
| Tabletop | Facilitated discussion of a scenario with timed injects | Decision-making, communication |
| Functional drill | Teams perform tasks (for example compute exposure from a mock event, issue an allocation) | Validate procedures and tools |
| Communications drill | Practice notification trees and statement approvals | Speed and message discipline |
| Joint supplier exercise | Focal firm and critical suppliers respond to a shared scenario | Test cross-tier coordination |
| Full-scale or no-notice exercise | Realistic, unannounced activation | Highest realism and readiness assurance |

**Scenario design tips**

- Start from a deep-tier event so that sub-tier visibility is genuinely tested.
- Inject friction: unreachable contacts, conflicting data, an alternate with less capacity than promised, a media inquiry, a second concurrent event.
- Rotate the Incident Commander and deputies so that more than one person can lead.
- Measure actual times for each step and compare them with playbook targets.
- Capture findings, assign owners and due dates, and verify closure.

### Human Factors

Prolonged incidents stress responders. Plans should account for people as well as processes.

| Risk | Mitigation |
| --- | --- |
| Fatigue and degraded judgment | Rotate shifts, mandate rest, enforce handovers; commonly used operational periods are 12 hours [Inference: appropriate length depends on workload and local regulation] |
| Anchoring and confirmation bias | Assign a challenge role; require stating what evidence would change the plan |
| Groupthink | Collect individual views before group discussion; invite dissent |
| Information overload | One situation report, one dashboard, defined update times |
| Role confusion | Role cards, written assignments, unity of command |
| Loss of morale and wellbeing | Provide support resources, recognize contributions, plan for recovery time after the event |

### Metrics

| Metric | Definition | Purpose |
| --- | --- | --- |
| Time to detect | Event occurrence to signal logged | Detection capability |
| Time to assess | Signal to a validated list of affected parts, sites, and orders | Speed of exposure analysis |
| Time to declare | Signal to formal incident declaration | Decision discipline |
| Time to first stakeholder communication | Declaration to first message to affected customers and suppliers | Communication effectiveness |
| Time to restore minimum | Declaration to MBCO attainment | Recovery performance |
| Coverage ratio | $CR = \dfrac{\text{days of coverage}}{TTR}$ per critical node; target $CR \ge 1$ | Readiness of buffers |
| Playbook coverage | % of high-risk scenarios with a current, tested playbook | Preparedness |
| Contact accuracy | % of crisis contacts verified in the last quarter | Data currency |
| Exercise finding closure | % of corrective actions closed on time | Continuous improvement |
| Cost of disruption | Lost margin, expedite, and recovery cost per event | Business case for investment |

### Post-Incident Review

An **after-action review (AAR)** converts experience into improvement.

1. **Reconstruct the timeline** from the decision log, system records, and communications.
2. **Compare plan with reality:** which steps were followed, skipped, or improvised, and why.
3. **Identify contributing factors** (technical, process, organizational, human) using a blameless approach focused on system conditions rather than individuals.
4. **Quantify outcomes:** actual TTR, TTS, gap, lost sales, expedite costs, customer impact.
5. **Record what worked** so that effective practices are retained.
6. **Assign corrective actions** with owners, dates, and verification criteria.
7. **Update artifacts:** playbooks, contracts, supplier requirements, dependency map, training, and exercise scenarios.
8. **Share lessons** with suppliers and, where appropriate, industry peers under suitable confidentiality.

### Common Pitfalls

- Activating late because triggers are vague or because no one is empowered to declare.
- Plans that depend on a person, system, or document that the incident itself disables.
- Treating the crisis team as a committee rather than a command structure with clear decision authority.
- Overreliance on supplier assurances without verifying recovery estimates.
- Allocation decisions improvised during the crisis, producing inconsistent treatment of customers and contractual disputes.
- Sending contradictory messages to different audiences.
- No handover discipline, causing loss of context at shift changes.
- Running separate playbooks for compound events instead of one integrated plan.
- Skipping the stand-down and review, so lessons are lost and emergency measures linger.
- Never exercising with suppliers, which leaves the extended enterprise untested.

**Conclusion**

Effective crisis management in a tiered supply chain combines clear tiered command, disciplined incident-command practices, measurable triggers, and playbooks that pre-decide the repeatable parts of the response. The central quantitative idea is that response time must stay within the time-to-survive, so detection, assessment, and mobilization speed matter as much as recovery capacity. Authority and information must also cross enterprise boundaries through contracts, named contacts, and joint exercises, because the recovery assets sit with suppliers and partners. The examples, thresholds, and timelines here are illustrative and simplified. Real implementations should be calibrated to organization-specific data, legal and regulatory requirements, and risk appetite, and actual events may behave differently from plan assumptions.

**Related Topics**

- Business impact analysis and recovery time objective setting
- Multi-tier supply chain mapping and visibility
- Supply chain control towers and early-warning systems
- Supplier contract design for resilience (notification SLAs, flow-down, step-in rights)
- Allocation and prioritization policy design under scarcity
- Cyber incident response for operational technology and logistics platforms
- Crisis communications and stakeholder management
- Tabletop and simulation exercise design
- Digital twins and stress testing for disruption scenarios
- After-action review methods and corrective action management
- Regulatory notification and disclosure obligations
- Crisis leadership, decision science, and responder wellbeing