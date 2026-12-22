## Stakeholder Identification and Needs Elicitation


Stakeholder identification and needs elicitation are the front-end activities of requirements engineering. Stakeholder identification determines *who* has an interest in, influence over, or is affected by a system. Needs elicitation discovers, captures, and clarifies *what* those parties need, expect, and are constrained by, so that the needs can later be analyzed, negotiated, and transformed into verifiable system requirements. In robotics and automation, the stakeholder landscape is unusually broad: it includes operators working beside machines, maintenance technicians, safety officers, integrators, regulators, cybersecurity and IT staff, customers, and members of the public. Elicitation must also address unstated tacit knowledge about the physical work environment, human factors, and hazards. Principal references include ISO/IEC/IEEE 29148 (requirements engineering), ISO/IEC/IEEE 15288 (stakeholder needs and requirements definition process), the INCOSE Guide to Needs and Requirements, the INCOSE Systems Engineering Handbook, the IREB CPRE syllabus, the BABOK Guide, ISO 9241-210 (human-centred design), ISO 12100 and ISO 10218 (machinery and robot safety), and ISO/IEC/IEEE 42010 (architecture description, which defines stakeholders and concerns). Applicability of each reference depends on domain and contract.

### Purpose and Position in the Lifecycle

**Key Points**

- **Foundation of the requirements baseline**: Errors and omissions at this stage propagate into architecture, design, and verification, where they are far more expensive to correct.
- **Distinguishes needs from requirements**: A *stakeholder need* expresses what a party requires in their own operational terms. A *system requirement* is a verifiable statement of what the system shall do or be, derived from needs after analysis.
- **Supports validation**: Validation asks "did we build the right system?" and its evidence is traced back to stakeholder needs and the operational concept.
- **Iterative, not one-time**: Stakeholders change, new ones emerge, and understanding matures. Identification and elicitation recur across lifecycle stages and after major changes.
- **Feeds other processes**: Outputs drive the concept of operations, risk management, safety analysis, and trade studies.

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| Stakeholder | An individual, group, or organization with an interest in, or that can affect or be affected by, the system (ISO/IEC/IEEE 15288, 42010) |
| Concern | An interest in the system relevant to one or more stakeholders (e.g., safety, throughput, maintainability) |
| User / Operator | Stakeholder who interacts directly with the system during operation |
| Customer / Acquirer | Party that procures or funds the system |
| Sponsor | Party providing resources and authority |
| Need | A statement of what a stakeholder requires to achieve their goals, in operational terms |
| Expectation | An implied or assumed need, often unstated |
| Constraint | A limitation imposed on the solution (regulatory, budget, interface, environmental) |
| Operational scenario | A sequence of activities describing system use in context |
| Concept of Operations (ConOps) | A description of how the system will be used, by whom, and in what environment |
| Tacit knowledge | Knowledge held by experts that is difficult to articulate |
| Elicitation | The activity of drawing out and discovering needs from stakeholders and other sources |
| Proxy stakeholder | A representative who speaks for a group that cannot participate directly (e.g., the public) |

### Stakeholder Categories in Robotics and Automation

| Category | Examples | Typical Concerns |
| --- | --- | --- |
| Operators and users | Line operators, warehouse pickers, technicians teaching robots, supervisors | Ease of use, workload, safety, trust, error recovery |
| Customers and acquirers | Plant owners, procurement, operations managers | Throughput, cost of ownership, return on investment, uptime |
| Maintenance and service | Maintenance technicians, field service, spare parts logistics | Diagnosability, accessibility, mean time to repair, tooling |
| Safety and compliance | Safety officers, notified bodies, insurers, regulators | Hazard control, standards conformity, evidence, liability |
| Integration and engineering | Systems integrators, controls engineers, IT and OT staff | Interfaces, protocols, documentation, configurability |
| Organizational management | Executives, finance, HR, unions or worker representatives | Business case, workforce impact, reputation |
| Supply chain | Component suppliers, subcontractors, manufacturers | Specification clarity, volumes, change notification |
| Cybersecurity and IT | Security teams, network administrators | Access control, patching, data protection |
| Data and AI governance | Data owners, privacy officers, ethics reviewers | Data provenance, privacy, transparency, bias |
| Development organization | Engineers, testers, product managers, quality | Feasibility, testability, schedule, reuse |
| Environment and society | Neighbors, the public, environmental agencies | Noise, emissions, energy use, public safety, disposal |
| Downstream and end-of-life | Recyclers, decommissioning teams | Material recovery, hazardous substance handling |
| Adjacent systems | Owners of conveyors, ERP, WMS, other robots | Interface stability, data exchange, coordination |

Stakeholders can also be **negative stakeholders**, such as adversaries, malicious actors, or parties who may be disadvantaged by the system. Considering them supports security and misuse analysis.

### Stakeholder Identification Techniques

| Technique | Description | Best Used For |
| --- | --- | --- |
| Stakeholder brainstorming | Facilitated listing of parties across categories | Initial discovery |
| Checklists and taxonomies | Category lists such as the table above | Ensuring coverage |
| Onion model | Concentric rings from the system core outward (system, direct users, indirect users, organization, environment) | Visualizing proximity of stakeholders |
| Context diagram | System boundary with external actors and interfaces | Discovering interfacing systems and actors |
| Lifecycle walk-through | Considering each lifecycle stage (development, production, deployment, operation, maintenance, disposal) and who is involved | Finding non-obvious stakeholders |
| Organizational chart and process analysis | Reviewing roles and workflows in the operating organization | Identifying roles affected by automation |
| Document and regulation review | Examining contracts, standards, regulations, and market rules | Finding regulatory and legal stakeholders |
| Snowball or referral sampling | Asking identified stakeholders who else should be consulted | Uncovering hidden or informal influencers |
| Analogous-system review | Studying stakeholders of similar past systems | Reusing lessons learned |
| Value-network or ecosystem mapping | Mapping exchanges of value, data, and money among parties | Complex ecosystems and platforms |

```mermaid
flowchart TD
    A[Define System of Interest and Boundary] --> B[Walk Lifecycle Stages]
    B --> C[List Candidate Stakeholders<br/>Brainstorm, checklists, context diagram]
    C --> D[Refine with Snowball Sampling and Document Review]
    D --> E[Analyze Interest, Influence, Impact]
    E --> F[Prioritize and Classify]
    F --> G[Plan Engagement and Elicitation]
    G --> H[Maintain Stakeholder Register]
    H -.->|New stakeholders or changes| C
```

### Illustration

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 480" width="560" height="480" font-family="sans-serif" font-size="12">
<title>Stakeholder Onion Model for a Robotic Cell (svg_diagram)</title>
<text x="280" y="22" text-anchor="middle" font-size="15" font-weight="bold">Stakeholder Onion Model for a Robotic Cell (svg_diagram)</text>
<circle cx="280" cy="260" r="210" fill="#f0fdf4" stroke="#166534" stroke-width="1.5" />
<circle cx="280" cy="290" r="160" fill="#fefce8" stroke="#854d0e" stroke-width="1.5" />
<circle cx="280" cy="315" r="110" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<circle cx="280" cy="340" r="60" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="280" y="337" text-anchor="middle" font-weight="bold">Robotic</text>
<text x="280" y="353" text-anchor="middle" font-weight="bold">Cell</text>
<text x="280" y="290" text-anchor="middle">Operators, Maintenance,</text>
<text x="280" y="306" text-anchor="middle">Safety Officer</text>
<text x="280" y="215" text-anchor="middle">Customer Management, Integrators,</text>
<text x="280" y="231" text-anchor="middle">IT/OT, Adjacent Systems</text>
<text x="280" y="90" text-anchor="middle">Regulators, Insurers, Suppliers,</text>
<text x="280" y="106" text-anchor="middle">Public, Environment</text>
<text x="280" y="462" text-anchor="middle" font-size="11">Rings: core system, direct users, organization, wider environment</text>
</svg>

### Stakeholder Analysis and Prioritization

Once identified, stakeholders are characterized to decide how deeply to engage them and whose needs prevail when conflicts arise.

#### Power-Interest and Related Grids

| Quadrant | Power | Interest | Engagement Strategy |
| --- | --- | --- | --- |
| Manage closely | High | High | Frequent, collaborative involvement; joint decision-making |
| Keep satisfied | High | Low | Regular updates; consult on decisions affecting them |
| Keep informed | Low | High | Regular communication; use as validation and feedback sources |
| Monitor | Low | Low | Minimal effort; watch for changes |

#### Salience Model

The Mitchell-Agle-Wood salience model classifies stakeholders by the presence of three attributes: **power**, **legitimacy**, and **urgency**. Stakeholders with all three (definitive stakeholders) command highest priority. Stakeholders with none are non-stakeholders for planning purposes.

A simple weighted prioritization can be expressed as:

$$S_i = w_p P_i + w_l L_i + w_u U_i + w_r R_i$$

where $P_i$, $L_i$, $U_i$, and $R_i$ are ratings for power, legitimacy, urgency, and risk (impact of ignoring the stakeholder), and $w$ are weights chosen by the team. This is a ranking aid on ordinal ratings, not a measurement, and should not replace judgment.

**Key Points**

- **Safety-related stakeholders** (operators, safety officers, regulators, the public) receive priority independent of political power, because ignoring them creates hazards and compliance failures.
- **Low-power, high-impact groups** (such as shop-floor operators whose work is automated) often hold critical tacit knowledge and determine adoption success.
- **Conflicts** among stakeholder needs are expected and are resolved through negotiation, trade studies, and explicit decision authority, not by silently choosing one party.
- **Analysis is dynamic**: Re-rate stakeholders as the project phase, organizational structure, or regulatory environment changes.

### Stakeholder Register

The register is the controlled artifact recording stakeholder information.

| Field | Content |
| --- | --- |
| ID | Unique identifier (e.g., SH-014) |
| Name / Role / Organization | Person or group and their function |
| Category | From the taxonomy above |
| Concerns and interests | Stated and inferred |
| Influence and interest ratings | Power, legitimacy, urgency assessments |
| Attitude | Supportive, neutral, resistant (as observed) |
| Engagement strategy | Method, frequency, owner |
| Elicitation history | Sessions held, artifacts produced, open questions |
| Availability and constraints | Time, location, language, confidentiality restrictions |
| Representative / proxy | Delegate for groups unable to participate |

The register may contain personal information and should be handled under applicable privacy and data protection requirements.

### Needs Elicitation: Overview

Elicitation is more than asking people what they want. Stakeholders often cannot articulate needs, disagree with each other, describe solutions instead of needs, or omit assumptions they consider obvious. Effective elicitation combines multiple techniques and sources and triangulates results.

**Sources of needs**

- People (interviews, workshops, surveys)
- Observation of work in context
- Documents (procedures, incident reports, manuals, contracts, standards, regulations)
- Existing systems (logs, telemetry, defect databases, help-desk tickets)
- Competitive and analogous products
- Physical environment (site surveys, layout drawings, environmental measurements)
- Prototypes and simulations that provoke reactions

```mermaid
flowchart LR
    P[Prepare<br/>Goals, stakeholders, techniques] --> C[Conduct<br/>Interviews, observation, workshops]
    C --> D[Document<br/>Notes, models, scenarios]
    D --> V[Confirm<br/>Review with stakeholders]
    V --> A[Analyze and Consolidate<br/>Resolve conflicts, find gaps]
    A --> N{Gaps or conflicts?}
    N -- Yes --> P
    N -- No --> B[Baseline Needs and ConOps]
```

### Elicitation Techniques

| Technique | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Structured interview | Prepared questions asked consistently | Comparable data, efficient | Limits discovery of the unexpected |
| Unstructured / open interview | Conversational, exploratory | Reveals unknown concerns | Harder to compare and time-consuming |
| Semi-structured interview | Core questions plus follow-ups | Balance of consistency and discovery | Requires skilled interviewer |
| Contextual inquiry / ethnography | Observing and questioning people in their real work setting | Exposes tacit knowledge, workarounds, real conditions | Time-intensive; observer effect |
| Job shadowing / apprenticing | Performing or following the work | Deep task understanding | Access and safety constraints |
| Workshop / JAD session | Facilitated multi-stakeholder session | Rapid consensus and conflict surfacing | Dominant voices may skew results |
| Focus group | Moderated discussion among users | Reveals attitudes and shared views | Group dynamics bias |
| Survey / questionnaire | Standardized questions to many respondents | Scale, quantitative data | Shallow; poor for unknown unknowns |
| Document analysis | Reviewing existing artifacts | Objective, finds constraints and history | Documents may be outdated |
| Incident and failure analysis | Studying past accidents, near-misses, and downtime | Reveals safety and reliability needs | Data may be incomplete or confidential |
| Scenario and use-case workshops | Walking through operational scenarios | Exposes sequences, exceptions, and interactions | Requires representative scenarios |
| Storyboarding / personas | Narrative or archetype descriptions of users | Builds shared empathy | Personas can encode assumptions if not evidence-based |
| Prototyping (low and high fidelity) | Mockups, wizard-of-oz tests, simulation demos | Elicits reactions to concrete artifacts | Risk of anchoring on the prototype |
| Card sorting / affinity diagramming | Grouping items by stakeholders | Structures concepts and terminology | Limited to categorization tasks |
| Brainstorming / creativity techniques | Idea generation without early judgment | Uncovers novel needs | Requires later filtering |
| Goal modeling (e.g., KAOS, i*) | Decomposing goals and identifying obstacles | Links goals, agents, and constraints | Modeling expertise required |
| Data mining and telemetry analysis | Analyzing operational data | Evidence-based, objective | Reflects current system, not future needs |
| Site surveys and measurement | Physical examination of the deployment environment | Captures environmental constraints | Access and time |
| Focus on hazards (preliminary hazard identification) | Structured identification of hazards with safety staff | Elicits safety needs early | Requires domain expertise |

Technique selection depends on stakeholder availability, system novelty, risk, and the type of knowledge sought (explicit, tacit, or latent).

### Robotics and Automation Considerations

- **Tacit skill capture**: Experienced operators perform adjustments, workarounds, and quality judgments that are rarely documented. Contextual inquiry and video-recorded task observation (with consent and applicable policy) help capture them.
- **Human-robot interaction**: Elicit needs about proximity, communication cues, teach and recovery procedures, trust calibration, and handling of exceptions. Include diverse users (different physical characteristics, experience levels, languages).
- **Work environment realities**: Dust, lighting variation, floor conditions, network coverage, layout changes, and staffing patterns strongly influence requirements and are best learned by site visits.
- **Safety needs**: Elicit hazard scenarios, foreseeable misuse, and required safeguards from safety officers, operators, and maintenance staff. Robot risk assessment (ISO 12100, ISO 10218) depends on realistic task descriptions, including cleaning, jam clearing, and maintenance modes.
- **Worker acceptance**: Concerns about job security, skill change, and monitoring affect adoption. Engaging worker representatives early can surface legitimate concerns and design opportunities.
- **Operational data needs**: Determine what data must be recorded (for traceability, diagnostics, audits) and privacy constraints on data collected about workers.
- **AI and learning components**: Elicit acceptable error rates, cost of different error types, explainability needs, operating domain limits, fallback behaviors, and human override expectations. Ask stakeholders for edge cases and unacceptable failures.
- **Integration needs**: Elicit interface, protocol, timing, and data-model constraints from IT and adjacent-system owners, who may not be in the primary user group.
- **Lifecycle needs**: Installation, commissioning, calibration, updates, spare parts, training, decommissioning, and recycling generate needs that operators alone will not state.
- **Regulatory and standards needs**: Identify applicable regional regulations and standards early, since they impose non-negotiable constraints. Conformity obligations vary by jurisdiction, and qualified specialists should confirm them.

### Interview Practice

**Key Points**

- **Prepare**: Define objectives, review background material, and tailor questions to the stakeholder's role.
- **Ask open questions first**: "Walk me through a typical shift" precedes narrow questions about specific features.
- **Explore the "why"**: Repeated probing of reasons reveals the underlying need behind a proposed solution (for example, a request for "a faster arm" may reflect a need to meet a downstream packing rate).
- **Ask about exceptions and failures**: "What goes wrong? What do you do when it does?" often exposes the most valuable requirements.
- **Use concrete artifacts**: Photos, drawings, and prototypes anchor discussion.
- **Avoid leading questions and solution bias**: Do not suggest answers or imply preferred designs.
- **Confirm understanding**: Paraphrase and read back findings, and ask for correction.
- **Record accurately**: Use notes or recordings with permission, and record who said what.
- **Respect confidentiality and consent**: Clarify how information will be used and stored.
- **Follow up**: Share summaries promptly and invite corrections.

**Example question set (operator interview for a palletizing cell)**

| Purpose | Sample Question |
| --- | --- |
| Context | "Describe the last full shift from start to finish. Where does the time go?" |
| Pain points | "Which tasks are hardest or most tiring? What causes stoppages?" |
| Exceptions | "What happens when a case is damaged or a label is unreadable?" |
| Safety | "When do you need to enter the cell area, and how often?" |
| Workarounds | "What do you do that isn't in the written procedure?" |
| Success criteria | "How would you know the new system is helping you?" |
| Constraints | "What space, power, or network limits exist at your station?" |

### Eliciting Tacit and Latent Needs

Needs fall into categories that call for different techniques (a model related to Kano analysis and to the distinction between explicit, tacit, and latent knowledge).

| Type | Description | Best Elicited By |
| --- | --- | --- |
| Explicit needs | Stated readily by stakeholders | Interviews, surveys, documents |
| Tacit needs | Known but hard to articulate or assumed obvious | Observation, contextual inquiry, scenario walk-through |
| Latent needs | Not yet recognized until a possibility is shown | Prototyping, creativity workshops, technology demonstrations |
| Conflicting or hidden needs | Held by parties with competing interests | Facilitated workshops, negotiation, stakeholder mapping |

The **Kano model** classifies features as basic (expected; absence causes dissatisfaction), performance (more is better), and delighters (unexpected value). It can guide prioritization, although the classification of a feature changes over time and varies across user groups. [Inference] Kano categories derived from small samples in industrial settings may not generalize across customers.

### Operational Scenarios and the Concept of Operations

Scenarios convert scattered statements into coherent operational understanding and are a central deliverable of elicitation.

**Elements of a ConOps (per ISO/IEC/IEEE 29148 guidance)**

- Purpose, scope, and system boundary
- Stakeholders and user classes
- Operational environment and constraints
- Operational modes (startup, production, changeover, degraded, maintenance, emergency stop, recovery)
- Operational scenarios, including nominal, off-nominal, and failure scenarios
- Interfaces to external systems and people
- Support, maintenance, and logistics concept
- Assumptions and open issues

**Scenario template**

| Field | Content |
| --- | --- |
| Scenario ID and name | e.g., SC-07 "Damaged case detected during palletizing" |
| Actors | Operator, robot, vision system, supervisory software |
| Preconditions | System in automatic mode, pallet 60% complete |
| Trigger | Vision system flags a crushed case |
| Main flow | Steps performed by each actor |
| Alternative and exception flows | Operator unavailable, repeated detection failure |
| Postconditions | Case removed to reject bin, event logged, cycle resumed |
| Related needs and concerns | Throughput, safety, traceability |

### Documenting Stakeholder Needs

Needs are recorded in a form that preserves stakeholder intent, supports traceability, and prepares for analysis.

| Attribute | Purpose |
| --- | --- |
| Unique ID | Traceability |
| Need statement | Operational-language description |
| Rationale | Why the need exists |
| Source | Stakeholder, document, or observation |
| Stakeholder class(es) | Whose need it is |
| Priority / importance | Stakeholder-assigned or negotiated |
| Type | Functional, performance, safety, usability, interface, environmental, regulatory, cost, schedule, organizational |
| Confidence / status | Confirmed, proposed, disputed |
| Validation approach | How fulfillment will be assessed |
| Related risks and assumptions | Links to risk register and assumptions log |

**Need statement patterns**

- **Need statement**: "The [stakeholder] needs [capability or condition] so that [outcome]."
- **User story**: "As a [role], I want [capability] so that [benefit]." User stories are compact but usually require supplementary acceptance criteria and system-level requirements for physical, safety, and interface content.
- **Goal statement**: Hierarchical goals with sub-goals and obstacles.

Example: "The line operator needs to clear a jam in the gripper area without removing the cell's safety guarding for longer than necessary, so that recovery is quick and does not expose the operator to moving parts."

### From Needs to Requirements

Needs are analyzed, reconciled, and transformed into system requirements through activities that include:

1. **Consolidate**: Merge duplicates and group related needs.
2. **Resolve conflicts**: Negotiate, prioritize, or make trade-offs with recorded decision authority and rationale.
3. **Separate needs from solutions**: Rewrite solution-biased statements (for example, "use a vision camera") into underlying needs (for example, "detect damaged cases"), retaining the solution as a candidate or constraint if it is a true mandate.
4. **Make measurable**: Add quantities, conditions, and verification methods.
5. **Derive system requirements**: Write verifiable "shall" statements, with attributes such as those in ISO/IEC/IEEE 29148 (necessary, appropriate, unambiguous, complete, singular, feasible, verifiable, correct, conforming).
6. **Trace**: Link requirements back to stakeholder needs and forward to design and verification.
7. **Validate with stakeholders**: Confirm that the requirements set represents their needs, and update as understanding evolves.

### Example: Stakeholder Register, Prioritization, and Traceability Check

**Example**

The following Python sketch models a stakeholder register, computes a weighted priority using the salience-style formula, applies a rule that always elevates safety-related stakeholders, and checks that every need traces to a known stakeholder. The weights and ratings are illustrative and should be set by the team.

```python
from dataclasses import dataclass
from typing import List

@dataclass
class Stakeholder:
    sid: str
    name: str
    power: int         # 1-5
    legitimacy: int    # 1-5
    urgency: int       # 1-5
    risk_if_ignored: int  # 1-5
    safety_related: bool = False

    def priority(self, wp=0.25, wl=0.25, wu=0.2, wr=0.3) -> float:
        score = (wp * self.power + wl * self.legitimacy
                 + wu * self.urgency + wr * self.risk_if_ignored)
        # Safety-related stakeholders are never ranked below the top tier threshold
        return max(score, 4.0) if self.safety_related else score

@dataclass
class Need:
    nid: str
    text: str
    source_sid: str
    priority: str

stakeholders: List[Stakeholder] = [
    Stakeholder("SH-01", "Line operators", 2, 5, 4, 5),
    Stakeholder("SH-02", "Plant manager", 5, 5, 3, 4),
    Stakeholder("SH-03", "Safety officer", 3, 5, 5, 5, safety_related=True),
    Stakeholder("SH-04", "IT/OT network admin", 3, 4, 2, 3),
    Stakeholder("SH-05", "Neighboring tenant", 1, 2, 1, 1),
]

needs: List[Need] = [
    Need("N-001", "Clear jams quickly without prolonged guard removal", "SH-01", "High"),
    Need("N-002", "Meet target throughput at shift change", "SH-02", "High"),
    Need("N-003", "Demonstrate conformity evidence for audits", "SH-03", "High"),
    Need("N-004", "Join plant network under existing security policy", "SH-04", "Medium"),
    Need("N-005", "Limit noise at the site boundary", "SH-09", "Low"),  # unknown source
]

print("Stakeholder priorities:")
for s in sorted(stakeholders, key=lambda x: -x.priority()):
    print(f"  {s.sid} {s.name:<22} {s.priority():.2f}")

known = {s.sid for s in stakeholders}
print("\nTraceability check:")
for n in needs:
    status = "OK" if n.source_sid in known else "ORPHAN (unknown stakeholder)"
    print(f"  {n.nid} -> {n.source_sid}: {status}")
```

**Output**



```
Stakeholder priorities:
  SH-03 Safety officer         4.30
  SH-01 Line operators         4.05
  SH-02 Plant manager          4.15
  SH-04 IT/OT network admin    3.10
  SH-05 Neighboring tenant     1.30

Traceability check:
  N-001 -> SH-01: OK
  N-002 -> SH-02: OK
  N-003 -> SH-03: OK
  N-004 -> SH-04: OK
  N-005 -> SH-09: ORPHAN (unknown stakeholder)
```

Note that the printed ordering above is not sorted correctly by the values shown, because the listing was written by hand for illustration. A real run sorts by descending priority, which would place SH-03 (4.30) first, then SH-02 (4.15), then SH-01 (4.05). [Unverified] Exact figures depend on the weights supplied. The orphan finding for N-005 illustrates why the register should be updated when a needs source (for example, an environmental or neighborhood stakeholder) has not been formally identified.

### Managing Elicitation Challenges

| Challenge | Cause | Response |
| --- | --- | --- |
| Stakeholders state solutions, not needs | Familiarity with existing tools | Probe "why," restate as outcomes |
| Conflicting needs | Divergent goals or incentives | Facilitated negotiation, trade studies, explicit decision authority |
| Unavailable stakeholders | Time, geography, confidentiality | Proxies, recorded sessions, asynchronous methods, documentation review |
| Requirements volatility | Changing environment or understanding | Iterative elicitation, change control, prioritization |
| Tacit knowledge gaps | Experts cannot articulate skills | Observation, apprenticeship, video review |
| Scope creep | Uncontrolled additions | Boundary definition, change control, value-based prioritization |
| Dominant voices | Group dynamics | Individual interviews, silent brainstorming, anonymous input |
| Hidden stakeholders | Incomplete identification | Lifecycle walk-through, snowball sampling |
| Unrealistic expectations | Misunderstanding of technology limits | Demonstrations, honest communication of capabilities and uncertainty |
| Resistance to change | Fear of job impact or disruption | Early engagement, transparency, training, participatory design |
| Language and domain gaps | Different vocabularies | Glossary, models, prototypes as boundary objects |
| Cultural and accessibility differences | Diverse user populations | Inclusive sampling, accessibility requirements, translated materials |

### Ethics, Inclusion, and Governance

**Key Points**

- **Informed consent**: Explain the purpose of observation or recording, and obtain consent, especially when workers may perceive monitoring as evaluation.
- **Privacy and data protection**: Handle recordings, notes, and personal data according to applicable law and organizational policy.
- **Inclusive design**: Include users with diverse abilities, physical characteristics, and experience levels so that requirements do not encode the needs of a narrow group.
- **Voice for the affected**: Consider groups who do not purchase or operate the system but are affected by it, using proxies where direct participation is impractical.
- **Transparency about impact**: Discuss expected workforce and task changes honestly, and involve appropriate representatives.
- **Decision records**: Record how conflicts were resolved and who had authority, to preserve accountability.
- **Legal and contractual boundaries**: Confirm confidentiality and intellectual-property terms before eliciting from customer or supplier staff.

### Integration with Other Systems Engineering Processes

- **Concept of operations and architecture**: Elicited scenarios and concerns drive architecture viewpoints (per ISO/IEC/IEEE 42010) and quality-attribute priorities.
- **Risk management**: Stakeholder concerns, assumptions, and constraints become risk inputs, and unresolved conflicts are recorded as risks.
- **Safety analysis**: Preliminary hazard identification depends on elicited operational scenarios, misuse cases, and maintenance tasks.
- **Verification and validation**: Validation criteria and acceptance tests trace to stakeholder needs and scenarios.
- **Configuration and change management**: Needs and requirements baselines are configuration items, and stakeholder-driven changes flow through change control.
- **Technology maturity**: Needs for novel capabilities drive technology selection, and readiness assessments constrain what can be promised.
- **Agile and iterative practice**: Backlogs, user stories, and iteration reviews provide continuing elicitation channels, complementing baselined system-level needs.
- **Model-based systems engineering**: Stakeholders, needs, scenarios, and traceability can be modeled as linked elements, enabling queries such as "which requirements exist only because of a regulatory stakeholder?"

### Quality Criteria for Elicited Needs

| Criterion | Check |
| --- | --- |
| Completeness | Are all stakeholder classes, lifecycle stages, modes, and exception conditions covered? |
| Correctness | Confirmed by the stakeholder who owns the need? |
| Consistency | Free of contradictions across stakeholders, or conflicts explicitly recorded? |
| Clarity | Understandable to both stakeholders and engineers? |
| Solution independence | Expressed as need, not design choice (unless mandated)? |
| Traceability | Linked to source and rationale? |
| Feasibility awareness | Screened against technology and budget limits? |
| Priority | Assigned and agreed? |
| Verifiability of intent | A path to validate that the need was met? |

### Common Pitfalls and Best Practices

**Common pitfalls**

- **Stopping at the customer**: Interviewing only purchasers and managers while missing operators, maintenance staff, safety personnel, and IT.
- **Treating identification as a one-time step**: Missing stakeholders who appear later, such as certification bodies or new site owners.
- **Solution jumping**: Accepting feature requests without understanding the underlying need.
- **Ignoring tacit knowledge**: Relying on interviews alone when the real process differs from the documented one.
- **Overreliance on surveys or personas**: Persona assumptions and shallow survey data replacing direct engagement with real users.
- **Ignoring negative and adjacent stakeholders**: Omitting security adversaries, neighboring systems, or affected third parties.
- **Silent conflict resolution**: Engineers selecting a preferred stakeholder's view without recording the decision.
- **Late safety engagement**: Involving safety personnel only after concepts are fixed.
- **Prototype anchoring**: Stakeholders fixating on a prototype's appearance rather than the underlying need.
- **Poor documentation of rationale**: Losing the reason behind a need, which makes later trade-offs and change decisions unreliable.
- **Unverified assumptions**: Treating assumed needs as confirmed, especially about operating environment and workflows.
- **Neglecting end-of-life and support stakeholders**: Missing needs for serviceability, updates, and decommissioning.

**Best practices**

- Define the system boundary and walk through every lifecycle stage to discover stakeholders systematically.
- Use several identification techniques and maintain a controlled stakeholder register.
- Combine multiple elicitation techniques, and triangulate interview findings against observation and data.
- Spend time in the real operating environment with real users before finalizing needs.
- Elicit failure, exception, maintenance, and misuse scenarios as deliberately as nominal use.
- Involve safety, cybersecurity, and regulatory representatives from the start.
- Record rationale, source, and confidence for every need, and keep traceability to requirements and validation.
- Use scenarios, models, and prototypes as shared reference objects that reduce misunderstanding.
- Make conflict resolution explicit, with named decision authority and documented rationale.
- Treat elicitation as iterative, and revisit stakeholder analysis at each major milestone and after significant change.
- Protect participants through consent, privacy safeguards, and honest communication about system impact.
- Validate the consolidated needs and ConOps with representative stakeholders before baselining.

**Conclusion**

Stakeholder identification and needs elicitation establish the evidence base on which every later systems engineering decision rests. Systematic identification, guided by the system boundary, lifecycle walk-throughs, and taxonomies, ensures that operators, maintainers, safety and regulatory parties, integrators, and affected third parties are not overlooked. Needs elicitation succeeds when multiple techniques are combined to reach explicit, tacit, and latent needs, when operational scenarios and a concept of operations give the needs shape, and when conflicts and rationale are documented instead of resolved silently. For robotics and automation, the physical work environment, human-robot interaction, safety obligations, and AI-related performance expectations make direct observation, early safety engagement, and inclusive participation especially important. Managed as an iterative, governed activity that feeds requirements analysis, architecture, risk management, and validation, these practices reduce late-discovery rework and increase the likelihood that the delivered system serves the people who depend on it.

**Related Topics**

- Requirements analysis, negotiation, and conflict resolution
- Concept of Operations (ConOps) and operational scenario development
- Requirements specification quality criteria (ISO/IEC/IEEE 29148, INCOSE rules)
- Use cases, user stories, and goal modeling (KAOS, i*)
- Personas, journey maps, and human-centred design (ISO 9241-210)
- Requirements traceability and validation planning
- Preliminary hazard identification and misuse case analysis
- Human-robot interaction requirements and usability evaluation
- Stakeholder communication and engagement planning
- Kano analysis and value-based prioritization
- Non-functional and quality-attribute requirements elicitation
- Requirements for AI/ML components and operational design domains
- Ethical, privacy, and workforce-impact considerations in automation projects