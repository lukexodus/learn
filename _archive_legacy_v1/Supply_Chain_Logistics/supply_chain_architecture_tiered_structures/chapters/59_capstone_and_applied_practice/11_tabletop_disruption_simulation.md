## Tabletop Disruption Simulation

### Purpose and Scope

A tabletop disruption simulation is a facilitated, scenario-driven exercise in which the governance structure, escalation matrix, and contingency provisions established across the capstone sequence are stress-tested against a realistic disruption narrative — without an actual disruption occurring. Where the governance charter defines *who has authority to decide what* and the engagement playbook defines *escalation triggers and response SLAs*, the tabletop simulation is the validation mechanism that answers whether those paper-defined roles and processes actually function coherently under time pressure, incomplete information, and cross-functional coordination demands.

This is typically the final applied-practice exercise in the capstone sequence, because it requires every prior artifact (tier map, classification registry, concentration-criticality scores, sourcing blueprint, RACI matrix) to exist as a precondition for the scenario to be played realistically — participants respond using the actual governance structure and data the organization has built, not a hypothetical one.

### Core Simulation Components

**Key Points**

- **Scenario narrative** — a realistic, time-phased disruption event injected into the exercise
- **Participant roles** — mapped directly to the governance charter's RACI assignments, played by the actual role-holders (not proxies) wherever feasible
- **Injects** — staged pieces of new information released at intervals to simulate how a real event unfolds and forces decisions under incomplete/evolving data
- **Decision points** — moments where participants must apply the escalation matrix, contingency triggers, and blueprint provisions in real time
- **Facilitator/control team** — designs injects, adjudicates plausible consequences of participant decisions, and keeps pacing
- **After-action review (AAR)** — structured debrief identifying gaps between the paper governance model and actual observed response

### Scenario Design Methodology

#### 1. Scenario Selection Informed by Prior Analysis

Scenario narratives should be drawn directly from the Priority 1/2 nodes identified in the concentration-criticality assessment and the geographic/hazard clusters surfaced in the multi-tier risk heat map, rather than generic or arbitrary disruption types — this ensures the simulation tests the organization's actual highest-exposure points rather than a hypothetical risk the tier map shows to be immaterial.

**Example**

If the concentration-criticality assessment flagged a Tier 2 cathode materials supplier as Priority 1 (HHI 0.71, single-region geographic cluster, high betweenness centrality), the tabletop scenario would center on a plausible disruption event at that specific node and region (e.g., a regional power grid failure or a labor action affecting that industrial cluster) rather than an unrelated or lower-priority event.

#### 2. Scenario Structuring: Phased Injects

Disruption simulations are typically structured as a sequence of timed injects rather than a single static prompt, so that the exercise tests evolving decision-making under changing information rather than a one-shot response:

```mermaid
flowchart TD
    A[Inject 1: Initial Alert<br/>Ambiguous signal, incomplete information] --> B[Participant Response Window]
    B --> C[Inject 2: Situation Escalates<br/>Confirmed impact, new constraint revealed]
    C --> D[Participant Response Window]
    D --> E[Inject 3: Complication<br/>Secondary effect or resource conflict]
    E --> F[Participant Response Window]
    F --> G[Inject 4: Resolution Signal<br/>Event begins to resolve or stabilizes at new normal]
    G --> H[Final Response and Wrap-up]
    H --> I[After-Action Review]
```

**Example Inject Sequence** for the cathode materials scenario:

- **Inject 1 (T+0):** Category manager receives an unconfirmed report of a labor disruption at the Priority 1 supplier's primary facility; severity and duration unknown.
- **Inject 2 (T+1 day, simulated):** Supplier confirms a 3-week production halt; no immediate estimate of full recovery timeline.
- **Inject 3 (T+3 days, simulated):** The pre-qualified backup supplier (per the sourcing strategy blueprint's contingency provision) reports it can only cover 60% of required volume on short notice, introducing a resource-allocation decision.
- **Inject 4 (T+2 weeks, simulated):** Primary supplier announces partial restart at 40% capacity; participants must decide on volume reallocation and whether to sustain, reduce, or fully unwind the backup supplier arrangement.

#### 3. Decision Points Mapped to Existing Governance Artifacts

Each inject is designed to force participants to explicitly invoke a specific prior capstone artifact, so that the simulation validates the artifacts themselves rather than testing improvisation in a vacuum:

| Inject | Artifact Being Tested | Decision Required |
| --- | --- | --- |
| Inject 1 | Engagement playbook escalation matrix | Does the ambiguous signal meet the Priority 1 escalation trigger, and is the correct notification chain followed within the defined SLA? |
| Inject 2 | Sourcing strategy blueprint contingency provisions | Is the backup supplier activation trigger condition met, and who has authority to activate it? |
| Inject 3 | Governance charter RACI matrix / exception process | Who decides the volume allocation trade-off between primary partial recovery and backup capacity limits, per the defined decision rights? |
| Inject 4 | Governance charter conflict resolution protocol | If category management and risk/compliance disagree on how quickly to unwind the backup arrangement, is the conservative-default/escalation protocol correctly followed? |

### Facilitation Structure

```mermaid
flowchart TD
    A[Pre-Exercise: Distribute Scenario Context<br/>NOT the injects] --> B[Opening Briefing<br/>Ground rules, roles confirmed]
    B --> C[Inject 1 Released]
    C --> D[Facilitator Observes and Records Decisions/Timing]
    D --> E[Inject 2 Released]
    E --> D
    D --> F[Continue Through Final Inject]
    F --> G[Hot Wash - Immediate Participant Reactions]
    G --> H[Formal After-Action Review]
    H --> I[Gap Remediation Plan]
```

- **Pre-exercise:** Participants receive general scenario context (the category and region involved) but not the specific injects, preserving realistic uncertainty; role assignments are confirmed against the governance charter's RACI matrix in advance.
- **Facilitator/control team:** Typically includes at least one person independent of the category being tested, responsible for adjudicating plausible consequences of participant decisions in real time (e.g., if participants choose not to activate the backup supplier, the facilitator determines and injects the resulting simulated impact).
- **Hot wash:** An immediate, informal debrief captured right after the exercise concludes, before participants disperse, to capture reactions while fresh.
- **Formal after-action review (AAR):** A structured follow-up session (often days later, once initial notes are organized) comparing actual observed decisions, timing, and escalation paths against what the engagement playbook and governance charter specify.

### After-Action Review (AAR) Structure

**Standard AAR question set:**

- What was supposed to happen according to the escalation matrix/RACI/blueprint?
- What actually happened during the simulation?
- Why was there a difference (if any)?
- What should change — in the playbook, the RACI matrix, the blueprint's contingency provisions, or the visibility infrastructure's alerting — as a result?

### Output: Example AAR Finding

| Finding | Artifact Affected | Root Cause | Recommended Change |
| --- | --- | --- | --- |
| Escalation to Category Director took 3 days instead of the 24-hour SLA | Engagement playbook escalation matrix | Ambiguity in Inject 1 was not recognized as meeting the Priority 1 trigger threshold | Clarify trigger language in playbook; add "unconfirmed but plausible Priority 1 impact" as an explicit trigger condition |
| Backup supplier capacity shortfall (60% vs. 100%) was not anticipated | Sourcing strategy blueprint | Blueprint's contingency provision assumed full backup capacity availability | Update blueprint's backup supplier qualification criteria to require confirmed minimum capacity commitment, not just qualification status |
| Category management and risk/compliance disagreed on backup unwind timing with no clear resolution path invoked | Governance charter conflict resolution protocol | Participants were unaware the formal escalation timeline existed | Reinforce charter training; add protocol summary card to playbook |

### Common Pitfalls

- **Running the simulation with proxy participants rather than actual role-holders**, producing an AAR that validates a hypothetical response rather than the organization's real capability.
- **Designing a single-shot scenario without phased injects**, testing only the initial reaction rather than sustained decision-making as a real disruption evolves and new information/complications emerge.
- **Selecting a generic or low-priority scenario** rather than one drawn from the actual Priority 1/2 findings, wasting the exercise on a risk that is not representative of the organization's real exposure profile.
- **Skipping the formal AAR in favor of only the informal hot wash**, losing the structured artifact-by-artifact gap analysis needed to actually update the playbook, blueprint, or RACI matrix afterward.
- **Treating the simulation as a one-time capstone event** rather than a recurring exercise — since the underlying tier map, classification, and priority scores are themselves subject to periodic refresh, a tabletop simulation run against stale priority data tests an outdated risk picture. [Inference — recommended recurrence frequency is organization-specific; annual or post-major-network-change cadence is a common convention rather than a fixed standard]

**Related Topics**

- Governance Charter and RACI Development (structure being validated)
- Supplier Engagement Playbook Design (escalation matrix being tested)
- Sourcing Strategy Blueprint Development (contingency provisions being tested)
- Concentration and Criticality Assessment Exercise (scenario selection basis)
- Business Continuity Planning and Crisis Management Program Design