## Continuous Improvement and Architecture Refresh Plan

### Purpose and Scope

A continuous improvement and architecture refresh plan is the closing-the-loop mechanism that keeps the entire capstone artifact set — tier map, classification registry, scoring, heat map, network design, blueprint, playbook, governance charter, and their peer-reviewed documentation package — from becoming a one-time snapshot that decays in accuracy from the moment it is approved. Where peer review validates the analytical integrity of a proposal at a point in time, the refresh plan defines the standing, recurring mechanism by which that integrity is maintained indefinitely: what triggers a re-evaluation, what scope each trigger requires, who owns the re-evaluation (per the governance charter's RACI), and how lessons from operational experience (including tabletop simulations and real disruption events) feed back into revisions of the underlying artifacts.

This is the final component of the capstone sequence precisely because it depends on every prior artifact existing as a baseline to refresh against — a continuous improvement plan cannot be meaningfully designed before there is a completed architecture to improve.

### Core Refresh Plan Components

**Key Points**

- **Trigger taxonomy** — the distinct categories of event that should initiate a refresh, of differing scope and urgency
- **Scoped refresh procedures** — not every trigger requires re-running the entire capstone sequence; the plan specifies which artifacts a given trigger type actually invalidates
- **Feedback loop mechanisms** — how tabletop AAR findings, peer review findings, and real operational events are captured and routed into artifact updates
- **Refresh cadence calendar** — consolidating and formalizing the review cadences independently established across prior artifacts (already partially defined in the governance charter, elevated here into a full continuous improvement operating model)
- **Metrics for the refresh process itself** — tracking whether the continuous improvement mechanism is actually functioning, not only whether the underlying architecture is current

### Trigger Taxonomy

Refresh triggers fall into two broad categories that require materially different response scope and urgency, and conflating them is a common design error — a scheduled periodic review and an emergency event-triggered refresh serve different purposes and should not share a single generic "annual review" process.

```mermaid
flowchart TD
    A[Refresh Trigger] --> B{Scheduled / Calendar-Based}
    A --> C{Event-Triggered}
    B --> B1[Monthly: Financial health flags]
    B --> B2[Quarterly: HHI/concentration recheck]
    B --> B3[Annual: Full classification re-review]
    B --> B4[Annual: Architecture re-evaluation]
    C --> C1[Supplier-side: Merger, acquisition, financial distress, facility closure]
    C --> C2[External: Geopolitical event, natural hazard, regulatory change]
    C --> C3[Internal: Tabletop AAR finding, peer review Critical/Major finding]
    C --> C4[Real disruption event post-mortem]
```

#### 1. Scheduled Triggers

Directly inherited from the review cadences established across individual capstone artifacts and consolidated in the governance charter's master calendar — this plan formalizes them into a continuous improvement operating rhythm rather than leaving them as independently tracked commitments.

#### 2. Event Triggers

Distinct from scheduled triggers in that they are unpredictable in timing but defined in advance by type, mirroring the escalation trigger logic established in the engagement playbook and governance charter's exception process, but applied here to *architecture revision* rather than *operational escalation response*.

**Example**

A Tier 2 supplier's acquisition by a private equity firm is an event trigger that should initiate a scoped refresh of that supplier's classification (has its Kraljic segment risk profile changed under new ownership), its concentration-criticality score (has its financial health indicator shifted), and potentially the sourcing blueprint's contingency provisions for that node — but does not, by itself, require re-running the full network design case exercise or re-opening the governance charter, since those artifacts are not directly invalidated by a single supplier ownership change.

### Scoped Refresh Procedure Design

The plan's central design principle, extending the criticality-weighted mapping and investment-scoping logic established earlier in the capstone sequence: refresh effort should be proportional to what a given trigger actually invalidates, not applied as a uniform full-sequence re-run regardless of trigger type.

| Trigger Type | Artifacts Requiring Refresh | Artifacts NOT Requiring Refresh |
| --- | --- | --- |
| Monthly financial health flag | Classification registry (flag update only) | Tier map, network design, blueprint |
| Quarterly HHI recheck | Concentration-criticality scorecard; heat map | Tier map structure (unless new nodes discovered), governance charter |
| Supplier acquisition/M&A event | Classification, scoring, blueprint contingency for that node | Full network design, weighted-criteria evaluation |
| Major geopolitical/regulatory event | Concentration-criticality (geographic dimension), heat map, potentially network design scenario set | Governance charter (unless RACI ownership also changes) |
| Tabletop AAR Critical finding | Specific artifact identified in the AAR (playbook, blueprint, or charter section) | Unrelated artifacts not implicated by the finding |
| Annual full re-evaluation | All components, in dependency order per the documentation package's assembly chain | N/A — full-scope by design |

### Feedback Loop Mechanisms

#### 1. From Tabletop Simulation AAR to Artifact Revision

The tabletop disruption simulation's AAR findings log (finding → artifact affected → root cause → recommended change) feeds directly into this refresh plan as a standing input channel, not a one-time output — each AAR finding should be tracked to closure with an owner assigned per the governance charter's RACI matrix, the same mechanism used for peer review findings.

#### 2. From Peer Review to Artifact Revision

Peer review's severity-categorized findings log (Critical/Major/Minor) similarly routes into the refresh plan: Critical and Major findings trigger an immediate scoped refresh of the affected component before the next scheduled cycle, while Minor findings are batched into the next regularly scheduled refresh rather than triggering an off-cycle event.

#### 3. From Real Disruption Events

When an actual disruption occurs (as opposed to a simulated one), the plan should specify a post-mortem procedure structurally parallel to the tabletop AAR — comparing what the governance/playbook/blueprint specified should happen against what actually happened — since a real event is the highest-value feedback signal available and should be captured with the same rigor as a simulated one, not treated as purely an operational matter disconnected from the analytical architecture.

```mermaid
flowchart TD
    A[Real Disruption Event Occurs] --> B[Standard Operational Response<br/>per Engagement Playbook/Governance Charter]
    B --> C[Post-Mortem: Compare Actual Response to Documented Process]
    C --> D{Gap Identified?}
    D -->|Yes| E[Route to Refresh Plan as Event Trigger]
    D -->|No| F[Confirm artifacts remain accurate - log as validation]
    E --> G[Scoped Refresh per Trigger Type Table]
    G --> H[Updated Artifact Re-enters Documentation Package]
    H --> I[Consider whether finding warrants new Tabletop Scenario]
```

### Metrics for the Continuous Improvement Process Itself

**Key Points**

- **Refresh cadence adherence rate** — percentage of scheduled reviews (monthly/quarterly/annual) completed on time per the governance charter's calendar
- **Trigger-to-resolution time** — elapsed time from an event trigger firing to the corresponding scoped refresh being completed, benchmarked against the escalation SLAs already defined in the engagement playbook
- **Finding closure rate** — percentage of tabletop AAR and peer review findings closed versus still open past their target resolution date
- **Artifact staleness indicator** — count of components currently past their defined refresh cadence without an active justification (directly surfacing the documentation package's "Pending Review" status flag at the process level)

### Output: Example Refresh Plan Summary Table

| Refresh Type | Trigger | Scope | Owner (per RACI) | Target Resolution |
| --- | --- | --- | --- | --- |
| Scheduled – Monthly | Calendar | Financial health flags only | Category Manager | Same month |
| Scheduled – Quarterly | Calendar | HHI recheck, heat map update | Risk/Compliance | Within quarter |
| Scheduled – Annual | Calendar | Full sequence re-run | Supply Chain Risk Committee | Within Q1 of following year |
| Event – Supplier M&A | Supplier-side event | Classification, scoring, blueprint contingency for affected node | Category Manager | 10 business days |
| Event – AAR Critical Finding | Internal (simulation/real event) | Specific artifact per finding | Per finding's assigned owner | Per severity SLA |

### Common Pitfalls

- **Treating every trigger as requiring a full-sequence re-run**, either overwhelming the governance structure with unnecessary work (discouraging timely response to minor triggers) or, in overcorrection, under-scoping refreshes that genuinely require broader re-evaluation.
- **No standing feedback loop from tabletop AAR and peer review findings into actual artifact revision**, leaving those exercises as valuable diagnostic events whose findings are documented but never actually closed.
- **Treating real disruption events as purely operational matters** handled entirely within the engagement playbook's escalation response, without a parallel post-mortem feeding back into the analytical architecture that the response was based on.
- **No metrics on the refresh process itself**, making it impossible to detect that the continuous improvement mechanism has quietly stopped functioning (missed quarterly reviews, unclosed findings) until a staleness-driven analytical failure surfaces the gap the hard way.
- **Conflating scheduled and event-triggered refresh into a single generic "periodic review" process**, losing the urgency differentiation that distinguishes a routine quarterly check from a supplier-acquisition event requiring prompt scoped reassessment.

**Related Topics**

- Governance Charter and RACI Development (refresh cadence and ownership foundation)
- Tabletop Disruption Simulation (AAR feedback loop source)
- Peer Review and Critique of Architecture Proposals (findings feedback loop source)
- Architecture Documentation Package Assembly (version control and staleness flagging mechanism)
- Capstone Integration: Synthesizing Tier Mapping, Risk Scoring, and Network Design Outputs