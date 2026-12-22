## Safety Assurance Cases (GSN, CAE)


### Overview

A **safety assurance case** (often shortened to *safety case*) is a structured argument, supported by a body of evidence, that a system is acceptably safe to operate in a defined context. It makes the reasoning behind a safety claim explicit and reviewable: instead of presenting a pile of test reports and analyses and leaving the reader to infer why they matter, the case states a top-level claim, decomposes it into sub-claims, and links each leaf claim to evidence.

A commonly cited definition (from UK Defence Standard 00-56 and echoed in ISO/IEC/IEEE 15026-2 and UL 4600) describes a safety case as a structured argument, supported by evidence, intended to justify that a system is acceptably safe for a specific application in a specific operating environment.

In robotics and automation, assurance cases are used for:

- Industrial and collaborative robot cells (aggregating risk assessment, safety function validation, and standards conformance).
- Autonomous mobile robots (AMRs), automated guided vehicles, and autonomous vehicles (where UL 4600 explicitly requires a safety case).
- Machine-learning-enabled perception and planning components, where conventional prescriptive standards do not give complete guidance.
- Medical and surgical robots, where regulators expect a documented argument that residual risk is acceptable.
- Safety-related software and ML component assurance (for example, AMLAS) feeding into a system-level case.

This topic covers the structure of an assurance case, the two dominant notations **GSN (Goal Structuring Notation)** and **CAE (Claims, Arguments, Evidence)**, argument patterns, confidence and defeaters, tooling, lifecycle maintenance, and worked robotics examples.

### Core Concepts

**Key Points**

- **Claim:** a proposition about the system that is asserted to be true (for example, "The cobot cell is acceptably safe to operate").
- **Argument:** the reasoning that connects evidence to a claim, showing why the evidence is sufficient to believe the claim.
- **Evidence:** artifacts that support leaf-level claims, such as test results, analysis reports, FMEDA results, review records, simulation results, and certification documents.
- **Context:** the assumptions about the system, its environment, its operating limits, and the definitions that scope the claim. A claim without context is ambiguous.
- **Assumption:** a statement taken to be true without being demonstrated within the case (for example, "operators are trained per procedure X").
- **Justification:** a statement explaining why a particular argument step or strategy is appropriate.
- **Defeater:** a reason to doubt that an argument step or evidence supports the claim (also called a doubt or challenge).
- **Confidence argument:** an argument about how much trust to place in the safety argument itself, as distinct from the argument that the system is safe.
- **Safety argument vs. confidence argument:** the *risk argument* shows that hazards are adequately mitigated; the *confidence argument* shows that the evidence and reasoning behind the risk argument are trustworthy.

**Structure of a typical case**

```mermaid
flowchart TD
    C["Top claim: System is acceptably safe in its operating context"] --> ST["Strategy: argue over identified hazards"]
    CTX["Context: operating envelope, definitions, standards"] -.-> C
    ST --> H1["Sub-claim: Hazard H1 is mitigated"]
    ST --> H2["Sub-claim: Hazard H2 is mitigated"]
    ST --> H3["Sub-claim: Hazard identification is complete"]
    H1 --> E1["Evidence: FMEDA, test report"]
    H2 --> E2["Evidence: simulation, field trial results"]
    H3 --> E3["Evidence: HAZOP, STPA, review records"]
```

**Properties of a good case**

- **Defined scope:** system boundary, operating context, lifecycle phase, and version are explicit.
- **Compelling:** a competent, skeptical reviewer would find the argument persuasive.
- **Traceable:** every leaf claim links to specific, versioned evidence.
- **Honest about limits:** assumptions, residual risk, and known gaps are stated rather than hidden.
- **Maintainable:** structured so that changes to the system or evidence identify the affected parts of the argument.

### Relationship to Standards

Assurance cases complement rather than replace conformance to functional safety standards. A case can cite standards conformance as evidence, but it also addresses topics standards do not fully cover.

| Standard / guidance | Role of safety case |
| --- | --- |
| IEC 61508 | Requires a functional safety assessment and documented safety justification, and a case is a common form of this documentation |
| ISO 26262 | Requires a safety case as a work product, compiling the argument that safety goals are achieved |
| UL 4600 | Safety standard for autonomous products that is built around a safety case, with requirements on the case's content and on its independent assessment |
| ISO 21448 (SOTIF) | Safety of the intended functionality, with argument structure for performance limitations and unknown scenarios |
| ISO/IEC/IEEE 15026-2 | Defines assurance case content requirements |
| ISO 10218 / ISO 13849-1 / IEC 62061 | Machinery safety conformance serves as evidence in an industrial robot case |
| ISO 13482 | Personal care robot safety requirements, supports case evidence |
| EN 50129 (rail), DO-178C and ARP4754A (aviation), and defense standards (for example, Def Stan 00-56) | Sector-specific safety case or assurance expectations |
| SCSC Goal Structuring Notation Community Standard | Defines GSN syntax and semantics |
| SCSC Assurance Case Guidance and the AMLAS guidance | Practical guidance for case construction and machine learning component assurance |

[Inference] Exact obligations (for example, whether a standalone safety case document is mandatory, and its required content) vary by standard, edition, and jurisdiction, so the applicable certification basis should be checked.

### Goal Structuring Notation (GSN)

GSN is a graphical notation that represents the elements of an argument and their relationships. It was developed at the University of York and is maintained as a community standard by the Safety-Critical Systems Club (SCSC). The notation shown here follows the widely used GSN Community Standard; confirm details against the version in use.

#### Core GSN elements

| Element | Shape | Purpose |
| --- | --- | --- |
| **Goal** | Rectangle | A claim to be supported (for example, "G1: Collision hazard is acceptably mitigated") |
| **Strategy** | Parallelogram | Describes how a goal is decomposed into sub-goals (for example, "Argue over each identified hazard") |
| **Solution** | Circle | A reference to evidence that supports a goal directly |
| **Context** | Rounded rectangle (stadium) | Scoping information (system definition, operating environment, standards) |
| **Assumption** | Ellipse labeled "A" | A statement assumed true without support in this case |
| **Justification** | Ellipse labeled "J" | A rationale for why a goal or strategy is appropriate |
| **Undeveloped goal** | Rectangle with a diamond beneath | A goal that is intentionally not yet developed (a known gap) |
| **Module** | Tabbed rectangle | A package of argument that can be referenced from elsewhere |
| **Away goal** | Goal with module label | A goal supported elsewhere (in another module) |
| **Away solution / context** | Similar, with module label | Evidence or context defined in another module |

**Relationships**

- **SupportedBy** (solid line, filled arrowhead): links a goal to the strategies, sub-goals, or solutions that support it.
- **InContextOf** (solid line, hollow arrowhead): links a goal or strategy to context, assumption, or justification elements.

**Extensions** in the community standard and related work include **Choice** and **Multiplicity** (for patterns), **Entity instantiation**, and the **Challenge** or **defeater** annotations used in confidence arguments.

#### GSN diagram (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="sans-serif" font-size="12">

<text x="20" y="22" font-size="15" font-weight="bold" fill="currentColor">GSN Example: Collaborative Robot Cell Safety Argument (svg_diagram)</text>

<rect x="260" y="40" width="240" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="272" y="62" fill="currentColor">G1: Robot cell is acceptably</text>

<text x="272" y="80" fill="currentColor">safe in defined operating context</text>

<rect x="20" y="45" width="170" height="50" rx="22" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="36" y="66" fill="currentColor">C1: Cell definition,</text>

<text x="36" y="82" fill="currentColor">layout, payload limits</text>

<line x1="260" y1="70" x2="190" y2="70" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsn-hollow)" />

<polygon points="290,150 520,150 500,195 270,195" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="300" y="168" fill="currentColor">S1: Argue over each hazard</text>

<text x="300" y="184" fill="currentColor">from the hazard log</text>

<line x1="380" y1="100" x2="380" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsn-filled)" />

<ellipse cx="650" cy="172" rx="75" ry="32" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="598" y="168" fill="currentColor">A1: Operators trained</text>

<text x="598" y="184" fill="currentColor">per procedure</text>

<line x1="505" y1="172" x2="575" y2="172" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsn-hollow)" />

<rect x="30" y="250" width="200" height="64" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="42" y="272" fill="currentColor">G2: Crushing hazard H1</text>

<text x="42" y="290" fill="currentColor">mitigated to PL d</text>

<rect x="280" y="250" width="200" height="64" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="292" y="272" fill="currentColor">G3: Collision hazard H2</text>

<text x="292" y="290" fill="currentColor">mitigated (speed and</text>

<text x="292" y="304" fill="currentColor">separation monitoring)</text>

<rect x="530" y="250" width="200" height="64" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="542" y="272" fill="currentColor">G4: Hazard identification</text>

<text x="542" y="290" fill="currentColor">is sufficiently complete</text>

<line x1="340" y1="195" x2="130" y2="250" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsn-filled)" />

<line x1="380" y1="195" x2="380" y2="250" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsn-filled)" />

<line x1="420" y1="195" x2="630" y2="250" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsn-filled)" />

<circle cx="130" cy="395" r="42" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="96" y="391" fill="currentColor">Sn1: FMEDA</text>

<text x="92" y="407" fill="currentColor">and PL report</text>

<line x1="130" y1="314" x2="130" y2="353" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsn-filled)" />

<circle cx="380" cy="395" r="42" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="346" y="391" fill="currentColor">Sn2: Validation</text>

<text x="352" y="407" fill="currentColor">test results</text>

<line x1="380" y1="314" x2="380" y2="353" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsn-filled)" />

<polygon points="630,314 646,330 630,346 614,330" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="560" y="372" fill="currentColor">Undeveloped: argument over</text>

<text x="560" y="388" fill="currentColor">hazard analysis completeness</text>

</svg>

**Reading the diagram:** G1 is the top-level goal, scoped by context C1. Strategy S1 decomposes G1 over the hazard log, with assumption A1 attached to the strategy. The sub-goals G2 and G3 are supported by solutions (evidence), and G4 is shown as undeveloped, which marks a known gap that the case must close before it can be considered complete.

#### GSN text form (for version control)

Graphical diagrams are hard to diff and review. A textual serialization is useful in repositories. One illustrative YAML structure (not a standardized interchange format):

```yaml
module: cobot_cell_safety_case
version: 1.3.0
elements:
  - id: G1
    type: goal
    text: "Robot cell is acceptably safe in defined operating context"
    context: [C1]
    supported_by: [S1]
  - id: C1
    type: context
    text: "Cell layout rev D, payload <= 10 kg, TCP speed <= 250 mm/s in collaborative mode"
  - id: S1
    type: strategy
    text: "Argue over each hazard in hazard log HL-042 rev 7"
    assumptions: [A1]
    supported_by: [G2, G3, G4]
  - id: A1
    type: assumption
    text: "Operators are trained per procedure OP-12"
  - id: G2
    type: goal
    text: "Crushing hazard H1 is mitigated to PL d"
    supported_by: [Sn1]
  - id: Sn1
    type: solution
    text: "FMEDA and PL calculation report, doc FS-REP-017 rev 4"
  - id: G4
    type: goal
    text: "Hazard identification is sufficiently complete"
    status: undeveloped
```

#### GSN modeling rules of thumb

- A goal is a **proposition**, written as a full statement that can be true or false ("Hazard H1 is mitigated"), not a noun phrase ("Hazard mitigation") or an action.
- A strategy describes the **reasoning approach** ("Argue over each hazard"), and the sub-goals beneath it must collectively justify the parent goal under that approach.
- A solution refers to a **specific, versioned artifact**, not a vague description ("Test results").
- Context elements define terms and boundaries, and assumptions are listed explicitly so reviewers can challenge them.
- Keep each diagram view readable (a common guideline is a small number of elements per view), and use modules or away goals to partition large cases.
- Mark unfinished work as undeveloped and track it, instead of silently omitting it.

### Claims, Arguments, Evidence (CAE)

CAE is a notation and framework developed by Adelard (now part of NCC Group). It is widely used in the UK nuclear, defense, and transport sectors and is described in the Adelard ASCE tool documentation and in related literature. It predates and parallels GSN.

#### CAE elements

| Element | Description |
| --- | --- |
| **Claim** | A proposition about the system, often phrased as a positive statement (for example, "The control system is sufficiently reliable") |
| **Argument** | The inference that connects sub-claims or evidence to a claim |
| **Evidence** | Facts, data, or documented results that support the lowest-level claims |
| **Side-warrant** | A justification for why an argument step is valid (the CAE equivalent of a justification) |
| **Sub-claim** | An intermediate claim supporting a higher claim |

The Adelard ASCE tool is the main commercial CAE implementation. [Inference] Some details in this section reflect general ASCE and CAE usage, and tool-specific behavior and available features should be checked against current vendor documentation.

#### CAE building blocks

Adelard's CAE guidance describes a set of recurring **argument building blocks** that capture common reasoning patterns:

| Building block | Pattern |
| --- | --- |
| **Decomposition** | A claim about a whole is supported by claims about its parts (by component, by function, by hazard, by lifecycle phase) |
| **Substitution** | A claim about one item is supported by a claim about an equivalent or analogous item (for example, a prior version or a similar product) |
| **Concretion** | A general claim is supported by a more specific claim that is easier to evidence |
| **Calculation / proof** | A claim is supported by a mathematical or logical derivation from stated premises |
| **Evidence incorporation** | A claim is supported directly by evidence items (tests, analyses, reviews) |

These blocks guide construction and help review, because a reviewer can ask whether the building block is applied correctly (for example, for decomposition, whether the sub-claims cover all parts and whether interactions between parts are addressed).

#### CAE structure (Mermaid)

```mermaid
flowchart TD
    CL["Claim: AMR navigation is acceptably safe near people"] -->|"Argument: decomposition by safety function"| SC1["Sub-claim: Protective stop on person detection is reliable"]
    CL -->|"Argument: decomposition by safety function"| SC2["Sub-claim: Speed is limited in shared zones"]
    CL -->|"Argument: decomposition by safety function"| SC3["Sub-claim: Residual risk is acceptable"]
    SC1 --> EV1["Evidence: scanner FMEDA, detection test campaign"]
    SC2 --> EV2["Evidence: speed monitoring verification report"]
    SC3 --> EV3["Evidence: risk assessment and residual risk review"]
    SW["Side-warrant: test campaign covers the defined person sizes and approach speeds"] -.-> SC1
```

#### CAE modeling rules of thumb

- Every claim is either supported by an argument and sub-claims or directly by evidence, so that no claim is left hanging.
- Arguments (the inference steps) are first-class elements, so reviewers can challenge the reasoning separately from the evidence.
- Side-warrants make implicit assumptions about validity explicit, and they are the main place where weak reasoning hides.
- The building blocks help check that decomposition is complete and that evidence actually addresses the claim made.

### GSN and CAE Compared

| Aspect | GSN | CAE |
| --- | --- | --- |
| Origin | University of York (Kelly, Kelly and Wilkinson), SCSC community standard | Adelard (Bishop, Bloomfield and colleagues) |
| Core elements | Goal, strategy, solution, context, assumption, justification | Claim, argument, evidence, side-warrant |
| Argument step representation | Strategy (optional) between goals | Argument as an explicit element between claims |
| Context handling | First-class context and assumption nodes | Typically captured in claim wording and side-warrants, with context documented alongside |
| Modularity | Modules, away goals, community standard extensions | Supported by tooling and structuring conventions |
| Pattern support | Well-established pattern catalogs (for example, Kelly's safety case patterns, AMLAS patterns) | Building blocks and generic argument patterns |
| Tooling | Several tools (for example, Astah GSN, AdvoCATE, Eclipse-based tools, general diagramming tools) | ASCE (Adelard) |
| Typical sectors | Aviation, automotive, rail, defense, medical, ML assurance | Nuclear, defense, rail, medical |

The two are closely related and largely translatable. Both express a hierarchical argument from a top claim to evidence, and both have been extended to support confidence arguments. The choice usually depends on organizational convention, tool availability, and the expectations of the regulator or customer.

### Argument Patterns

Argument patterns are reusable templates that capture proven structures for common claims. They reduce effort, improve consistency, and make review easier.

#### Hazard-directed decomposition

Argue that each identified hazard is adequately controlled, plus that the hazard identification itself is sufficiently complete.

```mermaid
flowchart TD
    G["Goal: System is acceptably safe"] --> S["Strategy: argue over all identified hazards"]
    S --> H1["Goal: Hazard 1 is mitigated"]
    S --> H2["Goal: Hazard 2 is mitigated"]
    S --> Hn["Goal: Hazard N is mitigated"]
    S --> HC["Goal: Hazard list is sufficiently complete"]
```

The completeness sub-goal matters because the argument is only as strong as the hazard list. It should be supported by evidence such as structured hazard analysis (HAZOP, STPA, FMEA, scenario-based analysis), review by diverse experts, and field data.

#### Standards-based (conformance) argument

Argue that the system conforms to a set of applicable standards, and that conformance to those standards is sufficient for the claim in this context. The second part is often omitted, and it is where reviewers probe: standards are written for a scope, and an unusual application may fall outside it.

#### Functional decomposition

Argue over the safety functions (for example, emergency stop, protective stop, speed and separation monitoring, safe torque off), claiming for each that it is specified correctly, implemented correctly, and performs with sufficient integrity.

#### Risk-reduction (ALARP or equivalent) argument

Argue that residual risk is tolerable, and that further risk reduction is not reasonably practicable, with the tolerability criteria and cost-benefit reasoning stated as context. The risk acceptance criteria used differ by sector and jurisdiction, so the criteria source is part of the context.

#### Lifecycle (process) argument

Argue that a competent, controlled development process was followed (requirements, design, verification, validation, change management), with evidence from process audits and work products. This is typically combined with a product-based argument, because process compliance alone does not demonstrate the safety of the product.

#### Operational and in-service argument

Argue that safety is maintained after deployment: monitoring, incident reporting, maintenance, and update procedures. This supports the case as a living document.

#### Machine-learning component assurance

For ML-based perception or decision components, a structured pattern is described in the AMLAS (Assurance of Machine Learning for use in Autonomous Systems) guidance from the University of York. It structures the argument around stages including:

- ML safety assurance scoping and safety requirements allocated to the ML component.
- Data management (requirements, generation, preprocessing, validation of data sets).
- Model learning (model specification, training and its assurance).
- Model verification (test-based and formal where applicable).
- Model deployment and operational monitoring.

[Inference] Specific AMLAS stage numbering and artifacts are best confirmed against the current published guidance. The general principle is that evidence for ML components must cover data quality, model performance across the operational design domain, robustness, and runtime monitoring, because conventional code-coverage arguments do not apply.

#### Defense-in-depth and runtime-monitor (safety envelope) argument

Argue that an unreliable but high-performance component (for example, a learned planner) is constrained by a simpler, independently verified monitor or safety envelope that is trustworthy to a higher integrity. The argument then shifts onto the integrity of the monitor and the completeness of its envelope, instead of the complex component.

### Confidence and Defeaters

An argument can look complete and still be unconvincing. Assurance practice therefore adds a **confidence argument** that addresses the question "why should we believe this argument?"

#### Assurance claim points and defeaters

- **Assurance claim point (ACP):** a location in the argument where a doubt can arise about the sufficiency of an inference or the quality of evidence. ACPs are used in assurance 2.0 and related frameworks to attach confidence claims to the argument structure.
- **Defeater:** an identified reason that the claim might be false or the argument step might not hold. Defeaters are recorded and either resolved with additional evidence or acknowledged as residual doubt.

**Types of defeater (following Toulmin-style and eliminative reasoning)**

| Defeater type | Question |
| --- | --- |
| Rebutting | Is there evidence that the claim is false? |
| Undermining | Is the evidence weak, unreliable, or from an inappropriate source? |
| Undercutting | Does the inference from evidence to claim fail to hold in this situation? |

#### Assurance 2.0

Assurance 2.0 (developed by Bloomfield and Rushby and collaborators) proposes making assurance cases more rigorous by:

- Treating the case as a defeasible argument, and actively searching for defeaters through eliminative argumentation instead of confirmatory evidence alone.
- Requiring that claims, arguments, and evidence be structured so that the logical validity of each step can be reviewed (steps that are not deductively valid must state the residual doubt).
- Applying systematic confidence assessment and independent challenge.
- Emphasizing that confirmation bias is a main failure mode of cases.

[Inference] Assurance 2.0 is an active research and practice area. The terminology and recommended structure may evolve, so consult current publications for details.

#### Mitigating confirmation bias

- **Independent review and challenge:** reviewers with an incentive to find holes, not to confirm.
- **Explicit counter-arguments and defeater logs:** record each challenge, the response, and its status.
- **Negative evidence:** include incident data, near-misses, test failures, and open anomalies, rather than only passing results.
- **Argument red-teaming:** structured sessions where a team attempts to refute the top claim.

### Evidence

Evidence must be relevant to the claim, trustworthy, sufficient, and traceable.

| Evidence type | Typical content | Robotics example |
| --- | --- | --- |
| Analysis | FMEA, FMEDA, FTA, STPA, HAZOP, reliability prediction, timing analysis | FMEDA for the safety controller; stopping-distance calculation |
| Test | Unit, integration, system, fault injection, EMC, environmental | Protective stop timing tests; STO fault injection |
| Simulation | Scenario-based, hardware-in-the-loop, software-in-the-loop | Simulated human-robot encounter scenarios across speed and angle |
| Field / operating experience | Proven-in-use data, incident reports | Operating hours of an AMR fleet with no hazardous events |
| Review and audit | Design reviews, code reviews, process audits, independent assessments | Independent functional safety assessment report |
| Formal verification | Model checking, theorem proving, static analysis | Verified safe-state logic of a monitor |
| Certification | Certificates and conformity declarations | Certified safety PLC, certified laser scanner |
| Standards conformance | Compliance matrices | ISO 10218-1/-2 and ISO 13849-1 compliance matrix |

**Evidence quality checklist**

- **Relevance:** does it address the exact claim, in the actual operating context and configuration?
- **Version match:** was it produced for the system version being claimed?
- **Independence:** was the evidence produced or reviewed independently where integrity demands it?
- **Coverage:** are the test or analysis conditions representative of the operational design domain, including edge cases?
- **Reproducibility:** can the result be regenerated from controlled inputs and tooling?
- **Confidence in tools:** are analysis and test tools qualified to an appropriate level?

**Statistical evidence caution:** demonstrating very low failure rates solely from operational or test experience requires very large exposure. For a failure rate $\lambda$ demonstrated with confidence $C$ and zero failures observed, the required exposure time $T$ is approximately:

$$T \approx \frac{-\ln(1-C)}{\lambda}$$

For example, demonstrating $\lambda \le 10^{-7}\ \text{h}^{-1}$ with $C = 95\%$ requires about $3\times10^{7}$ failure-free hours. This is why statistical operating experience alone cannot support the highest integrity claims, and why argument structure combining analysis, process, and testing is used. The calculation assumes a constant failure rate and a Poisson failure process, and real field evidence is often not that ideal.

### Building a Case: Workflow

```mermaid
flowchart TD
    A["1. Define scope, system, context, lifecycle phase"] --> B["2. Identify hazards and risks"]
    B --> C["3. Define top-level claim and acceptance criteria"]
    C --> D["4. Select argument patterns and decompose claims"]
    D --> E["5. Attach evidence to leaf claims"]
    E --> F["6. Identify gaps and defeaters, add confidence argument"]
    F --> G["7. Independent review and challenge"]
    G --> H["8. Release case with version and baseline"]
    H --> I["9. Maintain: monitor, update on change and incidents"]
    I --> B
```

**Step details**

1. **Scope and context:** record the system boundary, intended use, operational design domain, users, environment, interfaces to other systems, and lifecycle phase (concept, pre-deployment, in-service). State the version baseline.
2. **Hazard and risk analysis:** use structured methods (HAZOP, STPA, FMEA, what-if, scenario analysis) to produce the hazard log and risk estimates, and apply risk acceptance criteria.
3. **Top claim and criteria:** write the top-level claim with explicit, measurable acceptance criteria where possible (for example, residual risk targets, performance level, integrity target).
4. **Argument design:** choose the decomposition strategy (hazard, function, component, lifecycle), apply patterns, and make assumptions and justifications explicit.
5. **Evidence attachment:** link each leaf claim to specific versioned artifacts, and check relevance and sufficiency.
6. **Gap and defeater analysis:** review each inference for what could go wrong, add confidence claims, and record residual doubt.
7. **Independent review:** reviewers independent of the author challenge the case, and the review record is evidence itself.
8. **Baseline and release:** freeze the case with identifiers, versions, and a change log, and record the conditions on its validity.
9. **Maintenance:** update on design changes, operational data, incident reports, newly discovered hazards, and changes in the environment or standards.

### Worked Example: Autonomous Mobile Robot in a Shared Warehouse

**Scenario (illustrative):** an AMR operates in an aisle shared with pedestrians. The top-level claim concerns safe operation among people.

**Top-level structure**

- **G1:** The AMR is acceptably safe to operate in warehouse zones shared with pedestrians.
  - **C1 (context):** warehouse layout, maximum speed 1.5 m/s, payload up to 500 kg, lighting and floor conditions as defined in the operating environment specification rev B.
  - **C2 (context):** acceptance criteria for residual risk as defined by the operator's risk policy and applicable standards (for example, ISO 3691-4 for driverless industrial trucks).
  - **A1 (assumption):** pedestrians in shared zones have completed site induction.
  - **S1 (strategy):** argue over each hazard in the hazard log, and over completeness of the hazard log.
    - **G2:** Collision with a pedestrian is mitigated.
      - **S2:** argue over detection, decision, and actuation.
        - **G2.1:** Pedestrians within the stopping envelope are detected with sufficient reliability (evidence: certified safety laser scanner FMEDA, detection test campaign across body sizes, clothing, and approach angles).
        - **G2.2:** The speed limit and protective field switching keep the stopping distance within the detection range (evidence: stopping-distance analysis with braking tests at maximum load, per-speed field configuration verification).
        - **G2.3:** The safe stop path reaches the safe state within the process safety time (evidence: timing analysis, fault injection of the stop path, STO verification).
    - **G3:** Crushing or entrapment during docking and charging is mitigated (evidence: contact detection, force limits, tests).
    - **G4:** Load instability or load drop is mitigated (evidence: load handling analysis, tilt monitoring tests).
    - **G5:** Hazard identification is sufficiently complete (evidence: STPA of the full system, scenario-based analysis from site data, review by independent experts).
    - **G6:** Residual risk after mitigation is acceptable (evidence: residual risk assessment against C2).
  - **G7:** The safety argument remains valid during operation (evidence: incident reporting process, periodic function tests, change management procedure, software update safety impact analysis).

**Example: automated consistency checks on a case stored as data (Python)**

```python
from dataclasses import dataclass, field
from enum import Enum


class Kind(Enum):
    GOAL = "goal"
    STRATEGY = "strategy"
    SOLUTION = "solution"
    CONTEXT = "context"
    ASSUMPTION = "assumption"


@dataclass
class Node:
    id: str
    kind: Kind
    text: str
    supported_by: list[str] = field(default_factory=list)
    undeveloped: bool = False
    evidence_ref: str | None = None   # for solutions: versioned artifact ID


def check_case(nodes: dict[str, Node]) -> list[str]:
    """Return a list of structural problems in the argument."""
    problems: list[str] = []
    for n in nodes.values():
        # Every reference must resolve.
        for ref in n.supported_by:
            if ref not in nodes:
                problems.append(f"{n.id}: references unknown node {ref}")

        # A goal must be supported, or explicitly marked undeveloped.
        if n.kind is Kind.GOAL and not n.supported_by and not n.undeveloped:
            problems.append(f"{n.id}: goal has no support and is not marked undeveloped")

        # A strategy must lead to at least one goal.
        if n.kind is Kind.STRATEGY and not n.supported_by:
            problems.append(f"{n.id}: strategy has no sub-goals")

        # A solution must cite a versioned artifact.
        if n.kind is Kind.SOLUTION and not n.evidence_ref:
            problems.append(f"{n.id}: solution has no evidence reference")

    # Detect cycles in SupportedBy relationships.
    visiting: set[str] = set()
    done: set[str] = set()

    def dfs(nid: str) -> None:
        if nid in done:
            return
        if nid in visiting:
            problems.append(f"cycle detected at {nid}")
            return
        visiting.add(nid)
        for ref in nodes[nid].supported_by:
            if ref in nodes:
                dfs(ref)
        visiting.discard(nid)
        done.add(nid)

    for nid in nodes:
        dfs(nid)

    return problems


if __name__ == "__main__":
    nodes = {
        "G1": Node("G1", Kind.GOAL, "AMR is acceptably safe", supported_by=["S1"]),
        "S1": Node("S1", Kind.STRATEGY, "Argue over hazards", supported_by=["G2", "G5"]),
        "G2": Node("G2", Kind.GOAL, "Pedestrian collision mitigated", supported_by=["Sn1"]),
        "Sn1": Node("Sn1", Kind.SOLUTION, "Scanner FMEDA", evidence_ref="FS-REP-017@rev4"),
        "G5": Node("G5", Kind.GOAL, "Hazard list sufficiently complete"),
    }
    for p in check_case(nodes):
        print("PROBLEM:", p)
```

**Output**

```text
PROBLEM: G5: goal has no support and is not marked undeveloped
```

**Interpretation:** the checker flags that the completeness goal G5 has neither support nor an "undeveloped" marker. Such automated checks catch structural defects (dangling references, unsupported goals, evidence without a version reference, cycles), but they cannot judge whether the argument is persuasive or the evidence is sufficient. That judgment requires human review.

### Tooling and Workflow Integration

| Tool category | Examples | Notes |
| --- | --- | --- |
| Dedicated assurance case tools | Adelard ASCE (CAE and GSN), AdvoCATE (NASA), Astah GSN, other GSN editors | Offer structured editing, pattern libraries, and evidence links; features and licensing vary, so check vendor documentation |
| General diagramming | Draw.io / diagrams.net, Visio, Mermaid, Graphviz | Flexible, but with limited semantic checks unless supplemented with scripts |
| Requirements and ALM tools | DOORS, Polarion, Jama, codebeamer | Useful to link evidence and requirements to claims |
| Text-based approaches | YAML or JSON case models, Markdown, Git | Enable diffs, code review, and CI-based consistency checks |
| Model-based systems engineering | SysML-based traceability | Links hazards, requirements, architecture, and verification evidence |

**Continuous assurance practices**

- Store the case model in version control alongside the system, with the case versioned against system releases.
- Run automated checks in continuous integration (reference resolution, undeveloped goals, stale evidence versions, missing owners).
- Link evidence to build artifacts so that a new build invalidates or flags the evidence that depended on the previous build.
- Automate impact analysis: a change to a component identifies the claims and evidence that cite it.
- Track defeaters and open issues as managed items with owners and due dates.
- Keep a change log that records what changed in the argument, why, and who reviewed it.

### Maintaining the Case Over the Lifecycle

A safety case that is written once and filed is a common failure. The case needs to remain true as the system and its environment evolve.

**Triggers for case review**

- Software or firmware changes, including machine learning model retraining or data set changes.
- Hardware changes, component obsolescence, and supplier changes.
- Changes in the operating environment, layout, payload, speed, or user population.
- Incidents, near-misses, and operational anomalies.
- New hazards identified by field monitoring or external events (for example, recalls elsewhere in the industry).
- Updated standards, regulations, or regulator guidance.
- Expiry of evidence validity (for example, calibration or test intervals).

**Practices**

- Define the **safety case lifecycle stages** (for example, preliminary, interim, operational) and the expected maturity at each, since a preliminary case has more undeveloped elements than the one supporting deployment.
- Perform a documented **safety impact analysis** for each change, identifying which claims and evidence are affected.
- Define **leading indicators** and thresholds from field data that trigger case review.
- Make an **owner** responsible for case integrity, independent of the project delivery schedule where integrity demands it.

### Independent Assessment

Many standards and regulators expect independent assessment of the case. UL 4600, for instance, requires considerations around independent assessment, and ISO 26262 and IEC 61508 require functional safety assessment with defined independence levels.

**Assessor checks typically include**

- Is the top claim and its scope clear and appropriate?
- Is the hazard identification credible and sufficiently complete?
- Does each argument step actually support its parent claim?
- Is every assumption stated, and is each one validated or covered by operational procedures?
- Is the evidence relevant, current, and from competent sources?
- Are known weaknesses, open issues, and defeaters disclosed?
- Are residual risk and conditions of use communicated to operators and integrators?

### Common Pitfalls

- **Writing the case after the fact:** a case assembled at the end tends to justify decisions already made, rather than shaping design. Start the case early and evolve it.
- **Evidence dumping:** attaching many documents without an argument explaining why they matter.
- **Confusing conformance with safety:** claiming that standards compliance alone proves safety, without arguing that the standards are applicable and sufficient for this context.
- **Weak or missing hazard completeness argument:** the case is only as good as the hazard list.
- **Vague claims:** goals that are not testable propositions ("Safety is considered") cannot be supported or refuted.
- **Hidden assumptions:** unstated assumptions about environment, user behavior, or integration are a leading source of case failure.
- **Confirmation bias:** collecting supporting evidence while ignoring contrary data, open anomalies, and failed tests.
- **Stale evidence:** evidence produced for an earlier version or configuration cited for the current one.
- **Argument by process only:** claiming a product is safe because a good process was followed, without product-level evidence.
- **Overly large, unreadable diagrams:** a diagram that no reviewer can follow offers limited assurance. Partition into modules and use hierarchical views.
- **Ignoring confidence:** presenting claims as certain, with no statement of residual doubt or evidence strength.
- **Treating the case as a deliverable only:** a case that is not maintained loses validity as the system changes.
- **Over-reliance on statistical evidence:** field or test hours alone cannot demonstrate very low failure rates at practical exposure levels.
- **Tool-driven structure:** letting tool templates shape the argument rather than the actual safety reasoning.

### Verification and Validation Checklist

- Scope, system boundary, operating context, and version baseline are explicit.
- The top-level claim is a clear proposition with acceptance criteria.
- Every goal or claim is supported, or marked as undeveloped with an owner and plan.
- Every strategy or argument step has a stated rationale, with justifications where the step is non-obvious.
- All assumptions and context items are listed, and each has an owner or validation method.
- Every solution or evidence item references a specific versioned artifact.
- Hazard identification completeness is argued with independent techniques.
- Defeaters and open issues are recorded, with resolution status.
- A confidence argument or equivalent assessment exists for key inferences.
- Independent review has been performed and recorded.
- The case is under configuration control, with a change log and a maintenance plan.
- Triggers for case update (changes, incidents, field data) are defined and operational.

**Key Points**

- A safety assurance case is a structured, evidence-backed argument that a system is acceptably safe in a specified context, covering both why hazards are mitigated and why the argument can be trusted.
- GSN represents the argument with goals, strategies, solutions, context, assumptions, and justifications, and is well suited to patterns, modularity, and wide industry adoption. CAE represents it with claims, arguments, evidence, and side-warrants, with reusable building blocks, and is closely associated with the Adelard ASCE tool.
- Argument patterns (hazard-directed decomposition, functional decomposition, standards conformance, lifecycle, operational, ML assurance, safety envelope) provide reusable and reviewable structures.
- Confidence matters as much as structure: defeaters, assurance claim points, independent challenge, and honest disclosure of residual doubt counter confirmation bias.
- Evidence must be relevant, versioned, sufficiently independent, and representative of the real operating context, and statistical evidence alone cannot support very low failure rate claims.
- A case is a living artifact: it must be baselined, version-controlled, impact-analyzed on change, and updated from field experience.
- Assurance cases complement functional safety standards, and in autonomy and machine-learning applications they often carry the argument where prescriptive standards are incomplete.

**Conclusion**

Safety assurance cases turn scattered engineering artifacts into a coherent, challengeable argument that a robotic or automated system is safe enough for its intended use. GSN and CAE provide complementary, translatable notations for expressing that argument, and patterns, confidence arguments, and defeater analysis keep it honest. In robotics and automation, a well-built case integrates hazard analysis, functional safety evidence (such as FMEDA, diagnostic coverage, and common-cause analysis), validation results, and operational monitoring into one maintained structure, and it supports regulator and customer confidence while exposing gaps early enough to fix them.

**Related Topics**

- Goal Structuring Notation community standard and modular GSN
- Claims-Arguments-Evidence (CAE) building blocks and the Adelard ASCE tool
- Assurance 2.0 and eliminative argumentation
- AMLAS (Assurance of Machine Learning for use in Autonomous Systems)
- UL 4600 safety case requirements for autonomous products
- ISO 26262 safety case work product and dependent failure analysis
- ISO 21448 (SOTIF) argument structure
- Hazard analysis methods feeding the case (HAZOP, STPA, FMEA)
- Safety impact analysis and change management for cases
- Independent functional safety assessment
- Diagnostic coverage, failure rates, and common cause failure evidence
- Channel architectures (1oo1, 1oo2, 2oo3) as case evidence
- Runtime monitoring and safety envelope architectures
- Continuous assurance and case-as-code practices