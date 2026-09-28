## Scenario Planning for Geopolitical Shifts


### Definition and Context

Scenario planning for geopolitical shifts is a structured methodology for stress-testing a tiered supply chain network against multiple plausible future geopolitical states—rather than optimizing the network against a single forecasted future—so that architectural decisions remain robust across a range of outcomes that cannot be predicted with confidence. Unlike the reactive response frameworks covered elsewhere in this chapter (tariff response, sanctions screening, trade remedy engagement), scenario planning is a forward-looking design discipline: it asks "what would our network need to look like if X happened," well before X becomes a live policy reality requiring immediate response.

### Why Point-Forecasting Fails for Geopolitical Risk

- Geopolitical events (elections, conflicts, alliance shifts, trade policy reversals) are inherently difficult to forecast with precision, and a network optimized for one predicted outcome can be severely exposed if a different plausible outcome materializes instead
- Many geopolitical shifts are discontinuous rather than gradual (a sudden export control, an abrupt tariff escalation, a snap sanctions designation), meaning continuous monitoring alone (see Continuous Architecture Review and Refresh) may not provide enough lead time to design a response from scratch
- Scenario planning pre-computes the architectural response to a category of shock, so that when a triggering event occurs, the organization is activating a rehearsed plan rather than improvising one

### Core Methodology

**Key Points**

- **Scenario construction**: developing a small set (typically 3–5) of distinct, internally consistent geopolitical futures spanning a meaningful range of plausibility and severity, rather than a single "most likely" case or an exhaustive list of every possible event
- **Cross-cutting variable identification**: identifying the small number of underlying variables (e.g., degree of bloc fragmentation, tariff trajectory, chokepoint stability) that most scenarios turn on, so scenarios can be built as coherent combinations rather than isolated single-issue forecasts
- **Network stress-testing**: modeling the current and proposed network architecture's performance (cost, resilience, compliance) under each scenario, identifying which elements are robust across all scenarios and which are exposed in specific ones
- **No-regrets action identification**: architectural moves that improve resilience across most or all scenarios, which should be pursued regardless of which scenario ultimately unfolds
- **Contingent action pre-planning**: architectural responses specific to one or two scenarios that are documented and ready for rapid activation if and when the triggering conditions actually emerge, rather than built preemptively at full cost

### Scenario Planning Workflow

```mermaid
flowchart TD
    A[Identify Key Geopolitical Uncertainty Variables] --> B[Construct 3-5 Distinct Plausible Scenarios]
    B --> C[Stress-Test Current Network Against Each Scenario]
    C --> D[Identify No-Regrets Moves: Robust Across Scenarios]
    C --> E[Identify Scenario-Specific Vulnerabilities]
    D --> F[Implement No-Regrets Actions Now]
    E --> G[Document Contingent Response Plans per Scenario]
    G --> H[Define Trigger Indicators for Each Scenario]
    H --> I[Ongoing Signal Monitoring Against Trigger Indicators]
    I --> J{Trigger Indicator Activated?}
    J -->|Yes| K[Activate Corresponding Contingent Plan]
    J -->|No| I
    F --> I
```

### Example Scenario Set Structure

A typical scenario set for a global manufacturer might be organized along two or three cross-cutting axes to generate a small number of internally consistent combinations rather than a large unstructured list:

| Scenario Archetype | Key Characteristics | Illustrative Network Implication |
| --- | --- | --- |
| Continued fragmentation | Bloc-aligned sourcing deepens; tariff and export-control regimes tighten further | Accelerate dual-network/friend-shoring investments already underway |
| Partial de-escalation | Some trade tensions ease; tariffs partially rolled back; export controls narrow in scope | Preserve flexibility; avoid irreversible capacity commitments made under fragmentation assumptions |
| Acute crisis / rapid escalation | A specific conflict or chokepoint disruption triggers sudden, severe restriction | Pre-qualified alternate routes/suppliers activated; buffer stock drawn down |
| Regional realignment | Bloc composition shifts (a previously aligned country changes posture) | Country risk and sanctions screening scope must be dynamically reassessed for affected relationships |

### Example: Applying Scenario Planning to a Capital Investment Decision

A company is evaluating a major new Tier-1 manufacturing investment and uses scenario planning to test the decision's robustness before committing capital.

1. Four scenarios spanning the continued-fragmentation to partial-de-escalation range are constructed, incorporating varying assumptions about tariff trajectory, subsidy availability, and bloc alignment for the candidate site's country
2. The proposed investment is modeled under each scenario: in three of four scenarios it remains commercially favorable; in the acute-crisis scenario, the site's single-country concentration becomes a significant liability
3. Rather than abandoning the investment, the team identifies a no-regrets modification: phasing the capital commitment and pairing it with a smaller-scale qualified alternate-site option, which improves the outcome specifically in the acute-crisis scenario without materially harming performance in the other three
4. The phased, dual-track approach is adopted; a specific trigger indicator (e.g., a defined escalation event) is documented that would activate accelerated investment in the alternate site
5. The full scenario set and trigger indicators are logged in the architecture governance record for periodic review as conditions evolve

[Inference] The specific scenario outcomes and modification chosen in this example are illustrative; actual scenario construction, modeling results, and adopted mitigations depend on the specific investment, company risk tolerance, and geopolitical context at the time of analysis.

### Relationship to Adjacent Disciplines

- Scenario planning provides the forward-looking design layer that feeds into Continuous Architecture Review and Refresh's signal-monitoring triggers—trigger indicators identified during scenario planning become the specific signals that continuous monitoring watches for
- It complements rather than replaces Country Risk Assessment and Political Instability, which assesses current-state risk; scenario planning extends this into structured future-state analysis
- Outputs from scenario planning (no-regrets actions, contingent plans) should be formally submitted through Architecture Governance and Compliance Review before implementation, particularly for actions with material cost or compliance implications

### Metrics for Scenario Planning Program Effectiveness

- Number of major capital or sourcing decisions evaluated against a documented scenario set prior to approval
- Percentage of identified no-regrets actions actually implemented, versus deferred
- Time from a scenario's defined trigger indicator being detected to activation of the corresponding contingent plan
- Frequency of scenario set refresh relative to the pace of actual geopolitical change

### Common Pitfalls

- Constructing a single "most likely" forecast rather than a genuine range of distinct, plausible scenarios, defeating the purpose of the methodology
- Building contingent plans in exhaustive detail for low-probability scenarios while neglecting to define clear, monitorable trigger indicators that would prompt activation
- Treating scenario planning as a one-time strategic exercise rather than a periodically refreshed input to ongoing architecture governance
- Failing to distinguish no-regrets actions (implement now) from contingent actions (prepare but wait), leading either to premature costly commitments or to unprepared responses when a scenario materializes

**Related Topics**

- Continuous Architecture Review and Refresh
- Country Risk Assessment and Political Instability
- Geoeconomic Fragmentation and Supply Chain Reconfiguration
- Government Engagement and Supply Chain Diplomacy
- Architecture Governance and Compliance Review