## Hierarchical and Cognitive Task Analysis

### Overview and Purpose

Task analysis is a family of methods for decomposing work into its constituent elements to understand what operators do, what they must know, and where systems fail to support them. Within research methods for ergonomics and human factors, two complementary approaches dominate: Hierarchical Task Analysis (HTA), which decomposes observable task structure into goals and sub-goals, and Cognitive Task Analysis (CTA), which extracts the underlying mental processes, decision strategies, and knowledge structures that observable behavior alone does not reveal.

**Key Points**

- HTA answers "what has to be done and in what order" through a goal-hierarchy decomposition.
- CTA answers "what must the operator know, perceive, judge, or decide" to accomplish those goals.
- Both feed downstream ergonomics work: interface design, training curricula, error analysis, workload assessment, and automation allocation decisions.
- Neither method is a single fixed procedure; each is a family of techniques applied flexibly depending on domain and analytic goal.

---

### Hierarchical Task Analysis (HTA)

#### Conceptual Foundation

HTA, originally developed by Annett and Duncan in the early 1970s for training needs analysis, represents a task as a hierarchy of goals, operations, and plans. The core unit is the **operation**: a unit of behavior defined by an input (starting state or goal), an activity performed, and a feedback signal indicating success or failure. Operations are described in terms of goals rather than physical actions, which keeps the analysis meaningful even when the underlying equipment changes.

#### Structural Components

- **Goal**: The overall objective of the task being analyzed, stated as the top-level box (numbered 0).
- **Sub-goals**: Goals are decomposed into sub-goals, each numbered hierarchically (1, 2, 3...; then 1.1, 1.2...).
- **Operations**: The lowest level of decomposition still meaningful to the analysis; further decomposition should stop once the analyst and stakeholders agree a unit is sufficiently understood (the "P × C rule": stop when the product of probability of inadequate performance and cost of inadequate performance is acceptably low).
- **Plans**: Statements specifying the sequence and conditions under which sub-goals are carried out (e.g., "Do 1, then 2. If check at 2 fails, do 3, then return to 2").

#### Decomposition Procedure

1. Define the overall goal and the boundaries of the system under analysis.
2. Identify major sub-goals (typically 4–8) that jointly achieve the overall goal.
3. Write the plan governing the sequence, conditions, and contingencies for those sub-goals.
4. Recursively decompose each sub-goal into further sub-goals and plans until the stopping rule is met.
5. Validate the hierarchy with subject-matter experts (SMEs) and, where feasible, direct observation.

#### Diagrammatic Representation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" font-family="Arial, sans-serif">
<text x="400" y="20" text-anchor="middle" font-size="14" font-weight="bold">HTA Structure Example: Operate Manual Press Brake (svg_diagram)</text>
<rect x="320" y="40" width="160" height="50" rx="4" fill="#e8f0fe" stroke="#1a56db" stroke-width="1.5" />
<text x="400" y="60" text-anchor="middle" font-size="12" font-weight="bold">0. Bend sheet</text>
<text x="400" y="76" text-anchor="middle" font-size="12">metal to spec</text>

<text x="400" y="105" text-anchor="middle" font-size="11" font-style="italic">Plan 0: Do 1-2-3-4 in order. If check at 3 fails, redo 2.</text>

<line x1="400" y1="90" x2="120" y2="140" stroke="#555" stroke-width="1.2" />
<line x1="400" y1="90" x2="320" y2="140" stroke="#555" stroke-width="1.2" />
<line x1="400" y1="90" x2="490" y2="140" stroke="#555" stroke-width="1.2" />
<line x1="400" y1="90" x2="680" y2="140" stroke="#555" stroke-width="1.2" />
<rect x="40" y="140" width="160" height="45" rx="4" fill="#fff" stroke="#333" />
<text x="120" y="167" text-anchor="middle" font-size="11">1. Set up die and material</text>
<rect x="240" y="140" width="160" height="45" rx="4" fill="#fff" stroke="#333" />
<text x="320" y="167" text-anchor="middle" font-size="11">2. Position workpiece</text>
<rect x="410" y="140" width="160" height="45" rx="4" fill="#fff" stroke="#333" />
<text x="490" y="167" text-anchor="middle" font-size="11">3. Execute bend</text>
<rect x="600" y="140" width="160" height="45" rx="4" fill="#fff" stroke="#333" />
<text x="680" y="167" text-anchor="middle" font-size="11">4. Inspect &amp; unload</text>

<text x="490" y="200" text-anchor="middle" font-size="11" font-style="italic">Plan 3: Do 3.1, 3.2, 3.3 in sequence</text>

<line x1="490" y1="185" x2="410" y2="220" stroke="#555" stroke-width="1" />
<line x1="490" y1="185" x2="490" y2="220" stroke="#555" stroke-width="1" />
<line x1="490" y1="185" x2="570" y2="220" stroke="#555" stroke-width="1" />
<rect x="330" y="220" width="150" height="45" rx="4" fill="#fef9e7" stroke="#b7950b" />
<text x="405" y="242" text-anchor="middle" font-size="10">3.1 Align foot pedal</text>
<text x="405" y="256" text-anchor="middle" font-size="10">and confirm clearance</text>
<rect x="500" y="220" width="150" height="45" rx="4" fill="#fef9e7" stroke="#b7950b" />
<text x="575" y="242" text-anchor="middle" font-size="10">3.2 Depress pedal,</text>
<text x="575" y="256" text-anchor="middle" font-size="10">monitor stroke</text>
<rect x="670" y="220" width="120" height="45" rx="4" fill="#fef9e7" stroke="#b7950b" />
<text x="730" y="242" text-anchor="middle" font-size="10">3.3 Release,</text>
<text x="730" y="256" text-anchor="middle" font-size="10">retract ram</text>

<text x="400" y="300" text-anchor="middle" font-size="11" fill="#555">Decomposition stops at operations where P × C (failure probability × cost) is acceptable</text>

</svg>

#### Strengths and Limitations

| Aspect | Detail |
| --- | --- |
| Strength | Provides a systematic, auditable record of task structure; scalable from simple to highly complex systems |
| Strength | Flexible stopping rule prevents over-analysis of trivial sub-tasks |
| Strength | Widely used as the foundation for downstream methods (SHERPA, THERP task inputs, training design) |
| Limitation | Captures observable/procedural structure but not the cognitive strategies behind decisions |
| Limitation | Quality depends heavily on analyst skill and SME access; inter-analyst reliability can be inconsistent |
| Limitation | Static representation struggles with highly adaptive, non-proceduralized work |

---

### Cognitive Task Analysis (CTA)

#### Conceptual Foundation

CTA emerged from cognitive psychology and naturalistic decision-making research to address a gap left by procedural methods: much of expert performance, particularly under time pressure, uncertainty, or novel conditions, relies on tacit knowledge, pattern recognition, and situation assessment that experts often cannot articulate directly. CTA techniques are designed to elicit this hidden knowledge structure.

#### Family of Techniques

**Critical Decision Method (CDM)**

A retrospective, semi-structured interview built around a specific non-routine incident recalled by the expert. The analyst uses cued-recall probes (e.g., "What options did you consider at that point?", "What information would have changed your decision?") across multiple sweeps through the incident timeline.

**Concept Mapping / Knowledge Elicitation**

Experts construct or validate a network of concepts and relationships to externalize domain knowledge structure, often used to compare novice versus expert mental models.

**Applied Cognitive Task Analysis (ACTA)**

A structured, practitioner-oriented toolkit comprising three interview methods:

1. Task diagram interview — broad overview of task steps and identification of cognitively demanding steps.
2. Knowledge audit — probes specific cognitive demands (e.g., "big picture" thinking, noticing anomalies, improvising).
3. Simulation interview — walks the expert through a realistic scenario to elicit situation assessment and decision points.

**Think-Aloud Protocol Analysis**

Operators verbalize their reasoning while performing a task (concurrent) or immediately afterward (retrospective), producing verbal protocols later coded for decision strategies, information-seeking patterns, and error recovery.

**Cognitive Walkthrough**

Analysts step through a task from the user's perspective at each interface decision point, asking whether the correct action is available, visible, and correctly interpretable.

#### General CTA Procedure

1. **Identify cognitively demanding tasks** — often located using a preliminary HTA to flag operations with high judgment, diagnosis, or time-pressure content.
2. **Select participants** — typically domain experts, sometimes contrasted with novices for comparative analysis.
3. **Elicit knowledge** — apply one or more of the techniques above (CDM, ACTA, think-aloud).
4. **Analyze and represent** — code transcripts into decision requirements tables, cognitive demands tables, or process/decision-flow diagrams.
5. **Verify** — validate the extracted model with the same or additional experts to confirm fidelity.

#### Cognitive Demands Table (ACTA Knowledge Audit Output)

| Cognitive Demand | Why Difficult | Cues and Strategies Used | Novice Error |
| --- | --- | --- | --- |
| Diagnosing sensor conflict on control panel | Multiple alarms trigger simultaneously with overlapping signatures | Expert attends to rate-of-change rather than absolute value; cross-checks secondary gauge | Fixates on the loudest alarm; misses root cause |
| Anticipating downstream equipment failure | Failure precursors are subtle and rare | Pattern recognition from prior near-misses; mental simulation of failure propagation | Waits for explicit alarm before acting |

#### CTA Process Flow

```mermaid
flowchart TD
    A[Preliminary task familiarization] --> B[Identify cognitively demanding sub-tasks]
    B --> C{Select elicitation method}
    C -->|Retrospective incident| D[Critical Decision Method]
    C -->|Structured toolkit| E[ACTA: task diagram, knowledge audit, simulation interview]
    C -->|Real-time verbalization| F[Think-aloud protocol]
    D --> G[Transcribe and code responses]
    E --> G
    F --> G
    G --> H[Build decision requirements / cognitive demands table]
    H --> I[Validate with experts]
    I --> J{Model confirmed?}
    J -->|No| B
    J -->|Yes| K[Apply to design, training, or automation allocation]
```

#### Strengths and Limitations

- Captures tacit expertise inaccessible to procedural observation. [Well established in naturalistic decision-making literature]
- Directly informs interface design for high-stakes, time-critical domains (aviation, emergency medicine, process control).
- Resource-intensive: requires skilled interviewers and time-consuming transcript coding.
- Retrospective methods are subject to memory reconstruction bias; think-aloud can alter the very cognitive process being studied [Inference: the degree of alteration is task- and individual-dependent and not precisely quantifiable across domains].

---

### HTA and CTA in Combination

In practice, the two methods are typically sequenced rather than used in isolation. HTA is applied first to map the overall goal-operation structure and identify candidate nodes where judgment, diagnosis, or adaptive decision-making is required. CTA is then applied selectively to those flagged nodes to unpack the cognitive content that a purely behavioral decomposition cannot capture. This combined output feeds directly into the ergonomics of automation: nodes with well-specified, low-variability cognitive demands are strong candidates for full automation, while nodes with high situational cognitive demands (identified through CTA) are candidates for human-in-the-loop or decision-support designs rather than full automation, since removing the human from a poorly understood judgment process tends to produce automation surprises and skill degradation.

#### Integration Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" font-family="Arial, sans-serif">
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold">HTA-CTA Integration for Automation Allocation (svg_diagram)</text>
<rect x="30" y="50" width="180" height="55" rx="5" fill="#e8f0fe" stroke="#1a56db" />
<text x="120" y="72" text-anchor="middle" font-size="12">HTA: Full goal</text>
<text x="120" y="88" text-anchor="middle" font-size="12">hierarchy built</text>
<line x1="210" y1="77" x2="290" y2="77" stroke="#555" stroke-width="1.5" marker-end="url(#arrow1)" />
<rect x="290" y="50" width="200" height="55" rx="5" fill="#fef9e7" stroke="#b7950b" />
<text x="390" y="72" text-anchor="middle" font-size="12">Flag operations with</text>
<text x="390" y="88" text-anchor="middle" font-size="12">high judgment content</text>
<line x1="490" y1="77" x2="570" y2="77" stroke="#555" stroke-width="1.5" marker-end="url(#arrow1)" />
<rect x="570" y="50" width="160" height="55" rx="5" fill="#fdedec" stroke="#c0392b" />
<text x="650" y="72" text-anchor="middle" font-size="12">CTA applied to</text>
<text x="650" y="88" text-anchor="middle" font-size="12">flagged nodes</text>
<line x1="650" y1="105" x2="650" y2="150" stroke="#555" stroke-width="1.5" marker-end="url(#arrow1)" />
<rect x="470" y="150" width="180" height="70" rx="5" fill="#eafaf1" stroke="#1e8449" />
<text x="560" y="172" text-anchor="middle" font-size="11">Low cognitive variability</text>
<text x="560" y="188" text-anchor="middle" font-size="11">→ candidate for full</text>
<text x="560" y="204" text-anchor="middle" font-size="11">automation</text>
<line x1="570" y1="77" x2="230" y2="150" stroke="#555" stroke-width="1" stroke-dasharray="4,2" />
<rect x="140" y="150" width="200" height="70" rx="5" fill="#fdedec" stroke="#c0392b" />
<text x="240" y="172" text-anchor="middle" font-size="11">High situational judgment</text>
<text x="240" y="188" text-anchor="middle" font-size="11">→ human-in-the-loop /</text>
<text x="240" y="204" text-anchor="middle" font-size="11">decision-support design</text>
</svg>

---

### Worked Example: Automated Chemical Batch Reactor Monitoring

**Example**

A plant introduces a semi-automated batch reactor. Analysts first run HTA on "Manage batch reaction to completion," yielding sub-goals: (1) load recipe parameters, (2) monitor reaction progression, (3) respond to deviation alarms, (4) close out batch. Sub-goal 3 ("respond to deviation alarms") is flagged as cognitively demanding because operators must integrate trend data, batch history, and tacit knowledge of reactor idiosyncrasies under time pressure. A Critical Decision Method interview with senior operators, focused on a past near-miss thermal runaway, reveals that experts rely on the *rate* of temperature rise rather than the absolute temperature threshold used by the automated alarm system — a cue the automation does not currently surface.

**Output**

The resulting design recommendation is to add a rate-of-change trend display to the operator interface rather than fully automating the shutdown decision, preserving operator judgment where CTA showed it added irreplaceable value.

---

### Common Pitfalls

- Stopping HTA decomposition arbitrarily by depth (e.g., "always go three levels down") rather than applying the P × C stopping rule.
- Treating CTA interview transcripts as literal, complete descriptions of cognition rather than as reconstructed verbal reports subject to the interview method's known biases.
- Applying CTA to every task node instead of using HTA first to target only the cognitively demanding ones, which wastes analyst and SME time.
- Failing to validate the final hierarchy or cognitive model with independent experts, risking a single analyst's or single expert's idiosyncratic view being treated as ground truth.

---

**Next Steps**

- Skill Decay and Automation-Induced De-skilling
- Situation Awareness Measurement (SAGAT, SART)
- Function Allocation Frameworks (Fitts' List and Beyond)
- Systematic Human Error Reduction and Prediction Approach (SHERPA)
- Naturalistic Decision-Making Theory
- Mental Workload Assessment Techniques (NASA-TLX, Subjective Workload Assessment Technique)