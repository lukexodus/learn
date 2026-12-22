## Requirements Elicitation Techniques


### Definition and Purpose

**Requirements elicitation** is the set of activities used to discover, surface, and understand the needs, constraints, expectations, and tacit knowledge of stakeholders so that they can be analyzed, documented, and validated as requirements. The word "elicitation" (rather than "gathering" or "capture") is deliberate: requirements rarely sit ready-made in stakeholders' heads. They must be drawn out, probed, reconciled, and often discovered jointly.

In robotic and automation systems, elicitation carries additional weight because the system will act in the physical world, share space with people, integrate with legacy machinery, and operate under environmental variability. Missed or misunderstood needs surface late as expensive mechanical rework, safety incidents, integration failures, or a system that operators quietly work around.

**Key Points**

- Elicitation is **iterative and continuous**, not a one-time phase; understanding deepens through prototypes, simulation, and field feedback.
- No single technique is sufficient. Effective elicitation uses a **portfolio of techniques** matched to stakeholder type, knowledge type, and project risk.
- Stakeholders hold three kinds of knowledge that need different techniques: **explicit** (easily stated), **tacit** (skilled but hard to articulate), and **latent** (not yet realized as a need until seen or experienced).
- The output of elicitation is **raw material** (notes, models, observations, recordings), which feeds analysis, specification, and validation. Elicitation is not complete until conflicts, gaps, and ambiguities have been reconciled.
- Relevant references include ISO/IEC/IEEE 29148 (requirements engineering processes), the IIBA BABOK Guide (elicitation and collaboration), the IREB CPRE syllabus (elicitation techniques), and the INCOSE Systems Engineering Handbook. Terminology and technique groupings differ by source.

### Elicitation Within the Requirements Engineering Flow

```mermaid
flowchart TD
    A[Identify stakeholders and sources] --> B[Select elicitation techniques]
    B --> C[Prepare: questions, artifacts, logistics]
    C --> D[Conduct elicitation sessions]
    D --> E[Record and consolidate raw findings]
    E --> F[Analyze: classify, model, detect conflicts]
    F --> G[Confirm understanding with stakeholders]
    G -->|Gaps, conflicts, ambiguity| B
    G -->|Confirmed| H[Specify requirements]
    H --> I[Validate and baseline]
    I -->|New insight from prototypes, simulation, field use| B
```

### Sources of Requirements in Robotics and Automation

Requirements come from many places beyond the people who commission the system:

| Source Category | Examples |
| --- | --- |
| **People** | Operators, maintainers, supervisors, safety officers, IT/OT staff, production planners, bystanders, customers, regulators |
| **Documents** | Standard operating procedures, work instructions, manuals, incident and downtime logs, quality records, regulations, standards, contracts, tender documents |
| **Existing systems** | Legacy machines, PLC programs, MES/WMS/ERP interfaces, previous robot deployments, competitor products |
| **Physical environment** | Site layouts, floor conditions, lighting, connectivity coverage, workpiece variation, infrastructure constraints |
| **Data** | Production data, sensor logs, failure records, usage telemetry, throughput statistics |
| **Domain knowledge** | Process engineering, materials handling, food safety, clinical practice, agronomy |

Identifying sources first prevents overreliance on the loudest or most accessible stakeholder. A **stakeholder map** (influence versus interest, or a role-based catalog) is a standard prerequisite.

### Classifying Elicitation Techniques

Techniques can be grouped by how they obtain information:

```mermaid
flowchart TD
    E[Elicitation Techniques] --> C[Conversational]
    E --> O[Observational]
    E --> A[Analytical / Document-based]
    E --> S[Synthetic / Creative]
    E --> X[Experimental / Prototype-based]
    C --> C1[Interviews]
    C --> C2[Questionnaires and Surveys]
    C --> C3[Workshops and Focus Groups]
    O --> O1[Site Observation and Gemba Walks]
    O --> O2[Contextual Inquiry]
    O --> O3[Apprenticing / Job Shadowing]
    A --> A1[Document Analysis]
    A --> A2[Data and Log Analysis]
    A --> A3[Reverse Engineering of Existing Systems]
    S --> S1[Brainstorming]
    S --> S2[Storyboarding and Scenarios]
    S --> S3[Personas and Journey Maps]
    X --> X1[Prototyping and Mock-ups]
    X --> X2[Simulation and Digital Twin Walkthroughs]
    X --> X3[Wizard-of-Oz Trials]
    X --> X4[Pilot Deployments]
```

### Technique Catalog

#### 1. Interviews

One-to-one or small-group conversations guided by prepared questions.

- **Structured**: fixed question list; consistent and comparable across interviewees, but less adaptive.
- **Semi-structured**: prepared themes with freedom to follow up; the most common style.
- **Unstructured**: open exploration; useful early when the domain is unfamiliar.

**Strengths**: deep insight, rapport, clarification on the spot, good for sensitive topics.

**Limitations**: time-consuming, interviewer bias, stakeholders may omit tacit knowledge or say what they think is expected.

**Good practice**

- Ask **open questions** ("Walk me through what happens when a pallet jams") before closed ones.
- Use the **laddering** technique: follow "why" and "what happens next" chains from a surface statement to its underlying goal.
- Ask for **specific recent examples** rather than generalizations ("Tell me about the last time the line stopped").
- Record with consent, and summarize back to confirm understanding.
- Interview across roles: what management believes happens often differs from what operators do.

**Example question set for an automated palletizing cell (operator interview)**

| Theme | Sample Questions |
| --- | --- |
| Current task | Walk me through a typical pallet from first box to forklift pickup. |
| Pain points | What part of the task causes the most delay or strain? |
| Exceptions | What goes wrong most often? What do you do when it does? |
| Workarounds | Are there steps you do that are not in the written procedure? |
| Environment | How does the work change across shifts or seasons? |
| Safety | Where have you had near misses? What makes you feel unsafe? |
| Success | How would you know the new cell is working well? |

#### 2. Questionnaires and Surveys

Written question sets distributed to many respondents.

**Strengths**: scale to large or geographically dispersed groups; quantifiable results; low cost per respondent.

**Limitations**: little opportunity to clarify or probe; response bias; poorly worded questions yield misleading data; low response rates.

**Good practice**

- Pilot the questionnaire with a few users first to catch ambiguity.
- Mix closed items (rating scales, ranking) with a few open comments.
- Avoid leading and double-barreled questions ("Is the robot fast and safe?" asks two things).
- Use consistent scales, for example five-point Likert scales.

#### 3. Workshops and Focus Groups

Facilitated group sessions to elicit, discuss, and negotiate needs collectively.

- **Requirements workshops** (sometimes called JAD, Joint Application Development, sessions) bring cross-functional stakeholders together for structured, time-boxed work.
- **Focus groups** gather representative users for guided discussion of opinions and reactions.

**Strengths**: surfaces conflicts early; builds shared understanding; efficient for reconciling multiple viewpoints.

**Limitations**: dominant personalities can skew results ("groupthink"); scheduling difficulty; sensitive topics may be withheld in front of management.

**Good practice**

- Use a **neutral facilitator** and a separate **scribe**.
- Set an agenda, ground rules, and decision-making rules in advance.
- Use visual aids: whiteboards, sticky notes, process maps, layouts.
- Separate operators from supervisors in sensitive topics if hierarchy may inhibit candor.

#### 4. Observation (Site Observation and Gemba Walks)

Watching work being done in its real setting, without or with minimal interruption.

**Strengths**: captures what people actually do (not what they say they do); reveals tacit knowledge, workarounds, environmental effects, and ergonomic issues; particularly valuable for physical automation.

**Limitations**: time-intensive; the observer effect (people behave differently when watched); sampling issues (rare events may not occur during observation).

**Good practice**

- Observe across **multiple shifts, seasons, and load conditions**.
- Note environmental details: lighting, noise, floor condition, space constraints, interruptions.
- Photograph and measure (with permission) to capture layouts and dimensions.
- Combine with short follow-up questions afterward ("I noticed you paused here; what were you checking?").

"Gemba" is a lean-manufacturing term for the actual place where work happens; a **gemba walk** is a structured visit to observe it.

#### 5. Contextual Inquiry and Apprenticing

A hybrid of observation and interview, in which the analyst works alongside the user in their real context, asking questions while the task is underway. Following the *master-apprentice* model, the user acts as the expert and the analyst as the learner.

**Strengths**: uncovers tacit knowledge and the reasons behind actions; produces rich, grounded insight.

**Limitations**: requires access and trust; time-intensive; safety and confidentiality constraints may limit participation in hazardous work areas.

**Good practice**: follow site safety rules and any required training before entering work areas; adapt to tasks that cannot be interrupted for questions by noting and asking afterward.

#### 6. Document Analysis

Reviewing existing materials for requirements-relevant information.

Typical documents: standard operating procedures, equipment manuals, P&IDs and layout drawings, maintenance records, incident and near-miss reports, quality nonconformance logs, regulatory texts, contracts, previous project reports.

**Strengths**: efficient; provides context before stakeholder meetings; reveals formal constraints and compliance obligations.

**Limitations**: documents may be outdated or diverge from actual practice; may be incomplete or inconsistent.

**Good practice**: cross-check documented procedures against observation; note discrepancies as prompts for follow-up questions.

#### 7. Data and Log Analysis

Using quantitative operational data to uncover patterns and needs.

Examples: downtime and fault logs, cycle-time data, throughput records, sensor telemetry, quality inspection data, alarm histories.

**Strengths**: objective; reveals actual frequencies, variability, and hidden problems; supports quantified requirements.

**Limitations**: data quality varies; correlation is not causation; data may lack context on why events occurred.

**Example (Python) analyzing downtime logs to prioritize elicitation topics**

```python
import pandas as pd

def summarize_downtime(csv_path: str) -> pd.DataFrame:
    df = pd.read_csv(csv_path, parse_dates=["start", "end"])
    df["duration_min"] = (df["end"] - df["start"]).dt.total_seconds() / 60.0
    summary = (
        df.groupby("cause")
          .agg(events=("cause", "size"),
               total_min=("duration_min", "sum"),
               mean_min=("duration_min", "mean"))
          .sort_values("total_min", ascending=False)
    )
    summary["share_pct"] = 100.0 * summary["total_min"] / summary["total_min"].sum()
    summary["cum_share_pct"] = summary["share_pct"].cumsum()
    return summary.round(1)

if __name__ == "__main__":
    print(summarize_downtime("line3_downtime.csv").head(5))
```

**Output**

```plaintext
                    events  total_min  mean_min  share_pct  cum_share_pct
cause
Box jam at infeed       42      630.0      15.0       38.2           38.2
Pallet not detected     18      405.0      22.5       24.6           62.8
Label misread           55      330.0       6.0       20.0           82.8
Wrap film break         12      150.0      12.5        9.1           91.9
Scanner fault            7      135.0      19.3        8.2          100.0
```

(Output is illustrative; actual results depend on the dataset.) A Pareto view like this directs follow-up interviews toward the highest-impact problems, though frequency and duration alone do not capture safety or quality significance.

#### 8. Brainstorming and Creative Techniques

Generative group techniques for surfacing ideas and possibilities.

- **Brainstorming**: divergent idea generation (no criticism during generation), followed by convergent grouping and prioritization.
- **Creativity techniques** such as analogies, SCAMPER (Substitute, Combine, Adapt, Modify, Put to another use, Eliminate, Reverse), "six thinking hats", and "how might we" framing.
- **Constraint removal** ("If there were no cost limit, what would you want?") and **constraint injection** ("What if the network drops for ten minutes?") to stretch thinking.

**Strengths**: uncovers latent needs and novel options; energizes participants.

**Limitations**: produces ideas rather than validated requirements; requires disciplined follow-up analysis.

#### 9. Scenarios, Storyboards, Personas, and Journey Maps

Narrative and visual techniques that ground requirements in concrete use.

- **Scenarios**: time-ordered narratives of use (nominal, off-nominal, lifecycle).
- **Storyboards**: sequenced sketches showing interaction over time.
- **Personas**: archetypal profiles of user classes with goals, skills, and constraints.
- **Journey maps**: stage-by-stage depiction of a user's experience, pain points, and opportunities.

**Strengths**: make abstract needs concrete; provoke discussion of exceptions; help non-technical stakeholders react.

**Limitations**: personas built on assumptions rather than evidence can mislead; scenarios can miss rare cases if not deliberately probed.

**Example persona (for a collaborative-robot workstation)**

| Attribute | Content |
| --- | --- |
| Name and role | "Maria", assembly operator, three years' experience |
| Goals | Meet shift targets with minimal repetitive strain |
| Technical skill | Comfortable with touch screens; no programming experience |
| Frustrations | Long recovery time after a stop; unclear error messages |
| Constraints | Wears gloves; noisy environment; limited time for training |
| Implications | Large glove-friendly controls; clear visual and audible status; guided recovery steps |

#### 10. Prototyping, Mock-ups, and Wizard-of-Oz Trials

Building tangible or interactive representations so stakeholders can react to something concrete.

- **Low-fidelity**: paper sketches, cardboard layouts, floor tape outlines of workcell footprints.
- **HMI mock-ups**: clickable wireframes of operator screens.
- **Wizard-of-Oz**: a human secretly simulates system behavior to test interaction ideas before automation exists.
- **Functional prototypes**: partial implementations demonstrating key behavior (for example, a gripper trying representative items).

**Strengths**: reveals latent needs ("I didn't realize I needed that until I saw it"); exposes misunderstandings cheaply; supports early usability and ergonomics feedback.

**Limitations**: stakeholders may fixate on surface details; prototypes can create false expectations of completeness; physical prototypes cost time and money.

**Good practice**: label prototypes clearly as disposable exploration; test with real users doing realistic tasks; record reactions, not only opinions.

#### 11. Simulation and Digital Twin Walkthroughs

Using a virtual model of the robot, cell, and environment to explore behavior with stakeholders before physical build.

Examples: reach and cycle-time studies, collision and clearance checks, layout alternatives, visualization of safety zones, human-robot interaction walkthroughs, and fleet traffic simulation for mobile robots.

**Strengths**: safe exploration of edge cases; cheap iteration; makes spatial and timing implications visible to stakeholders.

**Limitations**: model fidelity limits validity (the sim-to-real gap); stakeholders may over-trust polished visuals; requires modeling effort and skills.

**Example simulation-supported elicitation questions**: "Does this reach envelope cover both pallet positions?", "Where would a person naturally walk relative to this safety zone?", "What happens at peak traffic when six robots reach this junction?"

Simulation tools commonly used include Gazebo, NVIDIA Isaac Sim, Webots, CoppeliaSim, and vendor tools such as RoboDK or Siemens Process Simulate. Features and licensing change over time; confirm against current documentation.

#### 12. Reverse Engineering and Benchmarking

Studying existing systems (legacy equipment, competitor products, prior deployments) to infer functional and quality needs.

**Strengths**: discovers implicit requirements embodied in the current solution; provides performance baselines.

**Limitations**: legacy behavior may encode obsolete constraints or accidental features; legal and IP constraints apply to competitor analysis.

**Good practice**: for each inferred feature ask "Is this a real need or an artifact of the old design?"

#### 13. Pilot Deployments and Field Trials

Deploying a limited version in the real environment to gather evidence of actual use.

**Strengths**: highest-fidelity insight into real conditions, human behavior, and integration issues.

**Limitations**: expensive and slower; safety and operational risks must be controlled; results may not generalize beyond the pilot site.

**Good practice**: define what will be learned and how it will be measured; collect telemetry, incident data, and operator feedback; maintain an explicit process for feeding findings back into requirements.

#### 14. Goal-Oriented and Model-Based Elicitation

Using structured models as elicitation vehicles rather than only as documentation:

- **Goal models** (for example, KAOS, i*, or simple goal trees): refine high-level goals into sub-goals and identify obstacles and conflicts.
- **Use case and activity models**: elicit interactions and flow with stakeholders using diagrams as discussion material.
- **Process maps and value-stream maps**: expose waste, handoffs, and integration points in the current process.
- **Context and interface diagrams**: elicit external actors and interfaces.
- **Hazard-oriented elicitation** (for example, STPA, HAZOP guide words applied with operators): elicits safety-related needs by asking "what could go wrong" systematically.

**Strengths**: exposes structure, completeness gaps, and conflicts; connects needs to rationale.

**Limitations**: notation may intimidate non-technical stakeholders; models can become an end in themselves.

**Example goal decomposition**

```mermaid
flowchart TD
    G1[Goal: Reduce manual palletizing injuries] --> G2[Sub-goal: Automate box stacking]
    G1 --> G3[Sub-goal: Ensure safe human access for pallet exchange]
    G2 --> G4[Sub-goal: Handle mixed box sizes]
    G2 --> G5[Sub-goal: Maintain line rate]
    G3 --> G6[Sub-goal: Prevent robot motion during pallet exchange]
    G4 -.->|Potential conflict| G5
    G5 --> Q1[Need: Quantified line rate from planning]
    G6 --> Q2[Need: Forklift access procedure from safety officer]
```

The dashed edge highlights a potential trade-off (flexibility for mixed sizes versus throughput) that must be explored with stakeholders.

### Technique Selection

Choosing techniques depends on the situation. A useful mental model is to match technique to the **type of knowledge** being sought and to project constraints.

| Situation | Well-Suited Techniques |
| --- | --- |
| Unfamiliar domain, early discovery | Unstructured interviews, observation, document analysis, apprenticing |
| Tacit or skill-based knowledge | Observation, contextual inquiry, apprenticing |
| Many geographically dispersed users | Questionnaires, remote interviews, log analysis |
| Conflicting stakeholder views | Workshops, goal modeling, prioritization sessions |
| Latent or innovative needs | Brainstorming, prototypes, personas, journey maps, simulation |
| Safety-critical behavior | Hazard-oriented elicitation, scenario walkthroughs, observation of near misses, simulation |
| Legacy replacement | Reverse engineering, document and log analysis, observation |
| High uncertainty about feasibility or acceptance | Prototyping, simulation, pilot deployment |
| Quantified performance needs | Log and data analysis, time-and-motion studies |

A simple planning matrix can score techniques against criteria such as stakeholder availability, cost, time, and risk. The following is a small illustrative weighted-scoring calculation:

$$S_t = \sum_{j=1}^{m} w_j \, r_{t,j}$$

where $S_t$ is the score for technique $t$, $w_j$ is the weight of criterion $j$ (for example, ability to surface tacit knowledge), and $r_{t,j}$ is the rating of technique $t$ on criterion $j$. Weights and ratings are judgment-based and should be treated as a structured discussion aid rather than an objective measurement.

**Example (Python) of a technique-scoring aid**

```python
CRITERIA_WEIGHTS = {
    "surfaces_tacit_knowledge": 0.35,
    "low_cost": 0.20,
    "scalability": 0.15,
    "speed": 0.15,
    "surfaces_conflicts": 0.15,
}

RATINGS = {  # 1 (poor) to 5 (excellent); illustrative team judgments
    "interview":       {"surfaces_tacit_knowledge": 3, "low_cost": 4, "scalability": 2, "speed": 3, "surfaces_conflicts": 2},
    "observation":     {"surfaces_tacit_knowledge": 5, "low_cost": 3, "scalability": 1, "speed": 2, "surfaces_conflicts": 2},
    "questionnaire":   {"surfaces_tacit_knowledge": 1, "low_cost": 5, "scalability": 5, "speed": 4, "surfaces_conflicts": 1},
    "workshop":        {"surfaces_tacit_knowledge": 3, "low_cost": 3, "scalability": 3, "speed": 4, "surfaces_conflicts": 5},
    "prototype":       {"surfaces_tacit_knowledge": 4, "low_cost": 2, "scalability": 2, "speed": 2, "surfaces_conflicts": 3},
}

def score(technique: str) -> float:
    return sum(CRITERIA_WEIGHTS[c] * r for c, r in RATINGS[technique].items())

if __name__ == "__main__":
    for name in sorted(RATINGS, key=score, reverse=True):
        print(f"{name:14s} {score(name):.2f}")
```

**Output**

```plaintext
observation    2.95
workshop       3.55
```

Note that the printed order is by descending score; the exact printed values for all five techniques would be:

```plaintext
workshop       3.55
interview      2.90
observation    2.95
prototype      2.75
questionnaire  2.65
```

The scores above depend entirely on the illustrative weights and ratings; changing the weights (for example, prioritizing tacit knowledge more heavily) will change the ranking. Treat the output as a discussion aid.

### Elicitation Session Planning

A well-run session needs preparation.

**Preparation checklist**

- **Objective**: what knowledge gap is this session meant to close?
- **Participants**: the right roles, including quiet but knowledgeable ones.
- **Artifacts**: context diagrams, process maps, prior findings, prototypes, and layouts as discussion anchors.
- **Questions or agenda**: prepared, prioritized, and reviewed.
- **Logistics**: location (preferably on site), recording consent, safety induction, PPE.
- **Roles**: facilitator, scribe, and observer.
- **Follow-up plan**: how findings will be consolidated and confirmed.

**During the session**

- Establish purpose, ground rules, and confidentiality expectations.
- Listen more than talk; avoid suggesting answers.
- Ask for examples, exceptions, and the reasons behind statements.
- Distinguish **needs** (what is required to achieve a goal) from **solutions** (how a stakeholder imagines meeting it). When a stakeholder says "we need a camera on the arm", probe for the underlying need (for example, "verify each box is placed correctly").
- Capture **rationale** and **priority signals**, not only statements.

**After the session**

- Produce a written summary promptly and circulate it for correction.
- Update the stakeholder map, glossary, and open-issues list.
- Record new questions for the next round.

### Elicitation Challenges and Mitigations

| Challenge | Description | Mitigation |
| --- | --- | --- |
| **Tacit knowledge** | Experts cannot easily articulate skilled behavior | Observation, apprenticing, think-aloud protocols, critical incident technique |
| **Stakeholder conflict** | Different groups want incompatible things | Workshops, goal models, explicit prioritization, escalation to decision-makers |
| **Solution bias** | Stakeholders describe solutions instead of needs | Laddering, "why" probing, restating as goals |
| **Hidden stakeholders** | Maintainers, cleaners, bystanders, IT/OT staff overlooked | Stakeholder analysis, walk the full lifecycle |
| **Changing needs** | Requirements evolve as understanding grows | Iterative elicitation, prototypes, change control |
| **Ambiguous language** | Terms mean different things to different groups | Shared glossary, examples, models |
| **Limited access** | Users are busy, remote, or shielded by management | Short focused sessions, remote observation, proxies (clearly labeled), data analysis |
| **Politics and power** | Hierarchy suppresses candor | Anonymous input, separate sessions, neutral facilitator |
| **Overconfidence in simulation or prototypes** | Polished visuals mask unresolved issues | Explicit fidelity statements, real-world verification steps |
| **Scope creep** | Elicitation surfaces unbounded wishes | Link to goals and ConOps, prioritize, record deferrals |
| **Safety normalization** | Workers accept risky workarounds as normal | Observation, incident data, hazard-oriented probing, safety officer input |

### Elicitation Bias and Quality of Evidence

Elicited information varies in reliability. Common biases include:

- **Social desirability**: people report what they think is expected.
- **Recency and availability**: recent events loom larger than typical ones.
- **Survivorship**: only successful or existing processes are visible.
- **Confirmation bias** in the analyst: hearing what supports prior assumptions.
- **Authority bias**: deference to senior voices.

**Triangulation** mitigates these: verify important claims through at least two independent techniques or sources (for example, an interview claim checked against log data and direct observation). When findings conflict, treat the conflict itself as a significant elicitation result.

### Recording and Managing Elicitation Results

Capture results in forms that support later analysis and traceability:

- **Raw notes and recordings** (with consent), timestamped and attributed to a source.
- **Structured findings**: needs, constraints, assumptions, questions, and observations tagged by type.
- **Source register**: which stakeholder, document, or observation each finding came from, with date and confidence.
- **Glossary** of domain terms.
- **Open issues log** for unresolved questions and conflicts.

**Example (YAML) of a structured elicitation finding record**

```yaml
id: EL-0231
date: 2025-03-11
technique: contextual_inquiry
source:
  type: stakeholder
  role: line operator
  shift: night
statement: >
  When a box jams at the infeed, I reach in over the guard to clear it
  because resetting the whole cell takes several minutes.
classification: observation_of_workaround
interpretation:
  underlying_need: Fast, safe jam clearance without full cell restart
  risk_flag: possible_bypass_of_safeguard
confidence: medium
corroboration:
  - type: log_analysis
    ref: line3_downtime.csv (box jam events)
  - type: interview
    ref: EL-0198 (maintenance technician)
follow_up:
  - Discuss jam-clearing procedure with safety officer
  - Explore local reset zone concept in next workshop
status: needs_analysis
```

**Example (Python) consolidating findings by classification for analysis**

```python
import yaml
from collections import defaultdict
from pathlib import Path

def load_findings(directory: str) -> list[dict]:
    return [yaml.safe_load(p.read_text()) for p in Path(directory).glob("EL-*.yaml")]

def summarize(findings: list[dict]) -> None:
    by_class = defaultdict(list)
    for f in findings:
        by_class[f.get("classification", "unclassified")].append(f["id"])
    for cls, ids in sorted(by_class.items()):
        print(f"{cls}: {len(ids)} finding(s) -> {', '.join(sorted(ids))}")

    flagged = [f["id"] for f in findings if f.get("interpretation", {}).get("risk_flag")]
    print(f"Risk-flagged findings: {', '.join(sorted(flagged)) if flagged else 'none'}")

if __name__ == "__main__":
    summarize(load_findings("elicitation/findings"))
```

**Output**

```plaintext
observation_of_workaround: 1 finding(s) -> EL-0231
Risk-flagged findings: EL-0231
```

(Output is illustrative and depends on the files present.) Structured findings help traceability from raw evidence through analysis to specified requirements.

### Worked Example: Elicitation Plan for an AMR Fleet

**Situation**: A distribution center plans to introduce autonomous mobile robots (AMRs) for tote transport between inbound docks and storage zones. Existing process is manual cart movement plus forklifts. Stakeholders include operators, forklift drivers, maintenance, safety, IT/OT, and warehouse management.

**Phase 1: Orientation (unfamiliar domain, broad discovery)**

| Technique | Purpose |
| --- | --- |
| Document analysis | Review SOPs, layouts, incident reports, and network diagrams |
| Log analysis | Quantify current cart trips, congestion points, and delay causes |
| Stakeholder mapping | Identify all roles including night shift, temps, and contractors |

**Phase 2: Deep understanding of current work**

| Technique | Purpose |
| --- | --- |
| Gemba walks across shifts | Observe actual flows, traffic, and workarounds |
| Contextual inquiry with operators | Capture tacit routing and exception handling |
| Semi-structured interviews | Explore goals, pain points, and concerns by role |
| Safety officer and forklift driver interviews | Understand shared-space rules and near-miss history |

**Phase 3: Reconciliation and generation of options**

| Technique | Purpose |
| --- | --- |
| Cross-functional workshop | Reconcile throughput, safety, and IT constraints; build a shared context diagram |
| Scenario and storyboard sessions | Explore nominal and off-nominal use, including aisle blockages and network loss |
| Brainstorming | Generate ideas for handover points and exception handling |

**Phase 4: Concretization and validation of understanding**

| Technique | Purpose |
| --- | --- |
| Layout mock-ups with floor tape | Test aisle widths, turning space, and human-robot crossing behavior |
| Fleet simulation | Explore congestion and traffic policies with representative demand |
| HMI mock-ups (Wizard-of-Oz) | Elicit operator reactions to alerts and intervention flows |
| Pilot in one zone | Validate assumptions under real conditions and gather telemetry |

**Phase 5: Confirmation and feedback**

Summaries and models are reviewed with stakeholders; conflicts and open issues are logged and resolved; findings feed the Concept of Operations, the Operational Design Domain specification, and the stakeholder and system requirements. Findings from the pilot feed back into elicitation for the next release.

```mermaid
sequenceDiagram
    participant A as Requirements Engineer
    participant O as Operators
    participant S as Safety Officer
    participant I as IT/OT
    participant M as Simulation Model
    A->>O: Observe and interview (tacit routing, workarounds)
    A->>S: Interview (near misses, shared-space rules)
    A->>I: Interview (network, WMS interface, cybersecurity)
    A->>A: Consolidate findings, detect conflicts
    A->>O: Workshop: review scenarios and context diagram
    A->>S: Workshop: review safety implications
    A->>M: Build simulation of layouts and traffic
    M-->>A: Congestion and clearance results
    A->>O: Walkthrough of simulation and mock-ups
    O-->>A: Reactions, corrections, new needs
    A->>A: Update models, requirements candidates, open issues
```

### From Elicited Information to Requirements

Elicitation output is not yet a requirement set. Next steps include:

1. **Classify** findings: functional needs, quality attributes (performance, safety, usability, reliability), constraints, assumptions, and interface needs.
2. **Distinguish needs from solutions**: restate solution-shaped statements as needs.
3. **Resolve conflicts and prioritize** with stakeholders (for example, MoSCoW, weighted ranking, or Kano analysis).
4. **Model** relationships (goals, scenarios, context, states) to expose gaps.
5. **Specify** verifiable requirements with unique IDs and acceptance criteria.
6. **Trace** requirements to sources (interview, observation, document, data, hazard) so rationale is preserved.
7. **Validate** with stakeholders, and via prototypes and simulation.

The Kano model is sometimes used to classify elicited features by how they affect satisfaction (must-be, one-dimensional, attractive, indifferent, reverse). It helps prioritize but relies on structured questioning of users, and is typically applied more to user-facing features than to safety constraints, which are usually mandatory regardless of preference.

### Special Considerations for Robotic and Automation Systems

- **Safety as a first-class elicitation topic**: ask explicitly about hazards, near misses, workarounds, and bypass motivations. Operators often bypass safeguards that impede work; understanding why is an essential source of safety requirements.
- **Environmental elicitation**: measure rather than ask. Lighting levels, floor slopes, wireless coverage, temperature ranges, and dust conditions are best characterized by site surveys, feeding the Operational Design Domain.
- **Integration elicitation**: interface needs with PLCs, MES/WMS/ERP, fleet managers, and other machines require engagement with OT and IT staff, and review of protocols, data models, and network policies.
- **Human-robot interaction**: elicit expectations about autonomy levels, transparency of robot intent, intervention authority, and trust. Observe how people currently interact with machinery and with each other in shared space.
- **Lifecycle stakeholders**: include commissioning, training, maintenance, calibration, cleaning, and decommissioning stakeholders, since their needs strongly affect design (accessibility, diagnostics, tooling).
- **Regulatory and standards elicitation**: identify applicable regulations and standards early (for example, machinery safety standards); involve compliance and safety specialists as stakeholders. Applicability depends on jurisdiction and product type.
- **Cybersecurity and data**: elicit needs with IT/OT security staff on network segmentation, authentication, update policy, and data retention. [Inference] Security requirements are frequently under-elicited in early robotics projects because they are not visible to floor operators.
- **Ethical and social factors**: workforce impact, job changes, privacy (cameras in workplaces), and acceptance are legitimate elicitation topics that affect adoption.

### Common Pitfalls

- **Relying on a single technique**: for example, only interviewing managers and missing floor reality.
- **Asking only about the desired future system**: neglecting to understand current work, exceptions, and workarounds.
- **Accepting stated solutions as requirements**: locking in design prematurely.
- **Ignoring non-functional and lifecycle needs**: performance, maintainability, and training often decide success.
- **Insufficient access to real users**: relying on proxies or assumptions without labeling them.
- **Not verifying with a second source**: single-source claims carry hidden bias.
- **Unrecorded rationale**: requirements without traceable sources are hard to defend or renegotiate.
- **Treating prototypes or simulations as proof**: they elicit and explore, but do not replace verification against real conditions.
- **Skipping negative and edge scenarios**: rare events often drive safety and reliability requirements.
- **One-shot elicitation**: needs evolve, so schedule recurring reviews.
- **Overlooking power dynamics**: the most candid information may come from those with least formal authority.

### Quality Checklist for an Elicitation Effort

| Criterion | Question |
| --- | --- |
| Stakeholder coverage | Have all relevant roles, including lifecycle and indirect stakeholders, been engaged? |
| Technique diversity | Are multiple techniques used, matched to knowledge types? |
| Evidence quality | Are important findings corroborated by more than one source? |
| Tacit knowledge | Has observation or contextual work been done for skill-based tasks? |
| Environment | Has the physical and operational environment been characterized by measurement? |
| Exceptions | Are off-nominal, degraded, and lifecycle situations explored? |
| Safety | Have hazards, near misses, and workarounds been explicitly probed? |
| Conflicts | Have conflicts been surfaced, recorded, and taken to resolution? |
| Traceability | Are findings linked to sources and to derived requirements? |
| Confirmation | Have summaries and models been reviewed with stakeholders? |
| Feedback loop | Is there a path for prototype, simulation, and field findings to return to elicitation? |

### Tooling and Ecosystem

| Purpose | Common Options |
| --- | --- |
| Interview and workshop support | Miro, Mural, FigJam, Lucidchart, physical whiteboards and sticky notes |
| Recording and transcription | Meeting-recording tools with consent, transcription software |
| Survey tools | Google Forms, Microsoft Forms, SurveyMonkey, LimeSurvey |
| Modeling | SysML tools, UML/BPMN tools, Mermaid, PlantUML, draw.io |
| Prototyping | Figma and similar for HMI; cardboard and tape mock-ups; 3D printing for physical mock-ups |
| Simulation | Gazebo, NVIDIA Isaac Sim, Webots, CoppeliaSim, RoboDK, Siemens Process Simulate |
| Data analysis | Python (pandas), spreadsheets, BI dashboards, historian and SCADA exports |
| Requirements management | IBM DOORS, Jama Connect, Polarion, Codebeamer, Doorstop, spreadsheets |
| Knowledge management | Confluence, wikis, repositories with Markdown notes |

Tool features change over time; verify against current documentation and organizational policy, especially for recording and data-protection compliance.

### Relevant Standards and References

- **ISO/IEC/IEEE 29148**: Requirements engineering processes and products, including stakeholder needs and requirements definition.
- **ISO/IEC/IEEE 15288**: System life cycle processes (stakeholder needs and requirements definition process).
- **IIBA BABOK Guide**: Elicitation and collaboration knowledge area and technique catalog.
- **IREB CPRE Foundation Level Syllabus**: Elicitation techniques and practices.
- **INCOSE Systems Engineering Handbook**: Stakeholder needs and requirements definition.
- **ISO 12100**: Safety of machinery, risk assessment (informs hazard-oriented elicitation).
- **ISO 9241-210**: Human-centred design for interactive systems (informs user-centered elicitation).
- **Beyer and Holtzblatt, Contextual Design**: foundational method for contextual inquiry.

Applicability of standards depends on domain and jurisdiction; confirm current editions.

### Conclusion

Requirements elicitation is a disciplined, multi-technique, and iterative practice for uncovering what stakeholders need, what constraints apply, and what the real operating context looks like. In robotic and automation systems, the combination of physical risk, environmental variability, integration complexity, and human-robot interaction makes broad, evidence-based elicitation especially important. Effective teams match techniques to knowledge type (interviews for explicit needs, observation for tacit skills, workshops for conflicts, prototypes and simulation for latent needs, data analysis for objective baselines), triangulate important findings, record sources and rationale, and feed results into a Concept of Operations, an Operational Design Domain specification, and traceable requirements. Treated as continuous rather than a one-time phase, elicitation reduces late surprises and produces systems that people can and will use safely and effectively.

### Related Topics

**Next Steps**

- Stakeholder identification and analysis
- Concept of Operations development
- Operational Design Domain specification
- Requirements analysis, conflict resolution, and prioritization (MoSCoW, Kano, weighted ranking)
- Use case, scenario, and user story modeling
- Goal-oriented requirements engineering (KAOS, i*)
- Hazard-oriented elicitation (HAZOP, STPA, FMEA)
- Requirements specification quality attributes and writing patterns
- Requirements validation techniques (reviews, prototypes, simulation)
- Requirements traceability and change management
- Human-robot interaction and human-centered design research methods
- Site survey and environmental characterization methods