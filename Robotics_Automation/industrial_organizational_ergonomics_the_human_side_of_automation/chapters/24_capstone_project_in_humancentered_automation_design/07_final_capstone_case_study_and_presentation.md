## Final Capstone Case Study and Presentation


### Overview and Purpose

The final capstone case study and presentation is the culminating deliverable in which the full human-centered automation design project — spanning systems analysis, function allocation, prototyping, change management, evaluation, and ethical sign-off — is synthesized into a coherent narrative and communicated to an audience of stakeholders, evaluators, or organizational decision-makers. Within a capstone project in human-centered automation design, this phase demonstrates integrative competency: the ability to connect research methods, design decisions, and evaluation findings into a single defensible account of how and why the system was designed as it was, rather than presenting each phase as an isolated technical exercise.

**Key Points**

- The case study is a synthesis document, not a chronological project diary; it should be organized around the argument that the design decisions were sound and evidence-based, drawing selectively from each project phase to support that argument.
- The presentation format differs from the written case study in structure and depth, and both should be prepared with their respective audiences and time constraints in mind.
- Traceability across phases — from stakeholder requirements through function allocation, prototyping, implementation, and evaluation results — is the single most important structural feature evaluators typically look for.
- Honest treatment of limitations, unmet criteria, and residual risk strengthens rather than weakens the case study, since it demonstrates the same rigor applied throughout the evaluation and ethical review phases.

---

### Structure of the Written Case Study

#### Recommended Section Structure

| Section | Content | Draws Primarily From |
| --- | --- | --- |
| Executive summary | Problem statement, solution overview, key outcomes in brief | All phases (synthesized) |
| Problem and context | Organizational setting, drivers for the automation project, current-state pain points | Systems analysis and requirements gathering |
| Stakeholder and requirements analysis | Stakeholder map, elicitation methods used, resulting requirements specification | Systems analysis and stakeholder requirements gathering |
| Task and function allocation | Task analysis summary, function allocation rationale and decisions | Function allocation decision-making |
| Design and prototyping | Prototype iterations, evaluation methods applied, key design changes and their justification | Prototyping and iterative human-in-the-loop evaluation |
| Implementation and change management | Rollout strategy, training program, communication plan, resistance encountered and addressed | Change management and implementation planning |
| Evaluation results | Performance against acceptance criteria across technical, human, and organizational levels | Evaluation frameworks for human-automation system performance |
| Ethical review and governance | Ethical considerations addressed, sign-off process and outcome, residual risk disclosure | Ethical review and organizational sign-off |
| Limitations and lessons learned | Honest account of what did not go as planned, unmet criteria, and what would be done differently | Reflective synthesis across all phases |
| Recommendations and next steps | Concrete follow-on actions: further monitoring, phase-two automation targets, unresolved issues | Reflective synthesis across all phases |

#### Case Study Structural Flow

```mermaid
flowchart TD
    A[Problem and context] --> B[Stakeholder and
    requirements analysis]
    B --> C[Task and function
    allocation]
    C --> D[Design and
    prototyping]
    D --> E[Implementation and
    change management]
    E --> F[Evaluation results]
    F --> G[Ethical review
    and governance]
    G --> H[Limitations and
    lessons learned]
    H --> I[Recommendations
    and next steps]
```

---

### Establishing Traceability Across Phases

A key evaluative criterion for a capstone case study is demonstrated traceability: each major design decision should be explicitly linked back to the requirement, stakeholder concern, or evaluation finding that motivated it, rather than presented as an unexplained design choice.

#### Traceability Matrix Example

| Requirement (from Systems Analysis) | Function Allocation Decision | Prototyping Evidence | Evaluation Outcome |
| --- | --- | --- | --- |
| Operators shall correctly identify active automation mode within 2 seconds | Decision-selection stage kept at low automation level; mode indicator required at action-implementation stage | Wizard-of-Oz test revealed initial mode indicator was insufficiently salient; redesigned with color and audio cue | Mode-identification accuracy of 96% achieved in summative usability test, meeting acceptance criterion |
| System shall support manual recovery within X seconds of automation failure | Manual override control retained and prioritized in interface layout | Degraded-mode scenario testing during prototyping surfaced initial override-control discoverability issue | Degraded-mode recovery success rate met target after redesign; documented in evaluation report |

**Example**

In the case study narrative, rather than stating "the interface includes a mode indicator," the traceable version states that stakeholder interviews and mode-confusion incident review identified mode ambiguity as a critical risk, this was formalized as a human factors requirement, addressed through a specific function allocation choice keeping decision authority with the operator, tested and refined across two Wizard-of-Oz iterations, and ultimately validated against the original requirement during summative evaluation — demonstrating the full arc from problem identification to verified solution.

---

### Presentation Design Considerations

#### Adapting Content for Oral Presentation

| Written Case Study Element | Presentation Adaptation |
| --- | --- |
| Detailed methodology sections | Condensed to method names and rationale in one or two sentences per method |
| Full traceability matrix | Illustrated via one or two representative examples rather than the complete table |
| Comprehensive evaluation metrics | Highlight the 3–5 metrics most central to the project's success claim |
| Extended literature/framework references | Named briefly where they inform a specific decision, not explained in depth |
| Full limitations discussion | Summarized to the most significant 2–3 limitations, with pointers to written detail |

#### Presentation Structure Template

1. **Opening hook** — a concrete operational problem or incident that motivated the project.
2. **Project scope and objectives** — what the automation system was intended to achieve.
3. **Design process walkthrough** — brief tour through requirements, allocation, and prototyping, emphasizing key pivots driven by evidence.
4. **Evaluation results** — the core performance evidence, ideally visualized (charts, before/after comparisons).
5. **Ethical and organizational considerations** — brief acknowledgment of governance and workforce impact handling.
6. **Limitations and future work** — honest, concise treatment.
7. **Closing recommendation** — a clear, specific statement of what should happen next.

#### Presentation Visual Design Guidance

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" font-family="Arial, sans-serif">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">Presentation Time Allocation Guide (svg_diagram)</text>
<rect x="50" y="60" width="60" height="140" fill="#e8f0fe" stroke="#1a56db" />
<text x="80" y="215" text-anchor="middle" font-size="9">Problem/</text>
<text x="80" y="228" text-anchor="middle" font-size="9">Scope (10%)</text>
<rect x="110" y="90" width="90" height="110" fill="#fef9e7" stroke="#b7950b" />
<text x="155" y="215" text-anchor="middle" font-size="9">Design</text>
<text x="155" y="228" text-anchor="middle" font-size="9">Process (25%)</text>
<rect x="200" y="70" width="150" height="130" fill="#eafaf1" stroke="#1e8449" />
<text x="275" y="215" text-anchor="middle" font-size="9">Evaluation</text>
<text x="275" y="228" text-anchor="middle" font-size="9">Results (35%)</text>
<rect x="350" y="120" width="80" height="80" fill="#fdedec" stroke="#c0392b" />
<text x="390" y="215" text-anchor="middle" font-size="9">Ethics/Gov.</text>
<text x="390" y="228" text-anchor="middle" font-size="9">(10%)</text>
<rect x="430" y="110" width="80" height="90" fill="#e8e8e8" stroke="#555" />
<text x="470" y="215" text-anchor="middle" font-size="9">Limitations</text>
<text x="470" y="228" text-anchor="middle" font-size="9">(10%)</text>
<rect x="510" y="100" width="90" height="100" fill="#f4ecf7" stroke="#6c3483" />
<text x="555" y="215" text-anchor="middle" font-size="9">Recommend-</text>
<text x="555" y="228" text-anchor="middle" font-size="9">ations (10%)</text>
</svg>

---

### Anticipating Evaluator Questions

A well-prepared final presentation anticipates the questions a critical evaluator is likely to raise, based on common weak points in capstone automation projects:

| Likely Question | What a Strong Answer Demonstrates |
| --- | --- |
| "How do you know the requirements you gathered were complete?" | Understanding of requirements validation criteria and stakeholder sign-off process |
| "Why was this function allocated to automation rather than the operator (or vice versa)?" | Application of the function allocation decision framework beyond simple capability comparison |
| "What happens when the automation fails?" | Evidence from degraded-mode prototyping and evaluation, not just nominal-condition performance |
| "How did you address resistance or concerns from affected workers?" | Specific change management and participatory engagement actions, not generic reassurance |
| "What would you do differently, and why?" | Genuine, specific reflection rather than a vague or deflective answer |
| "What is the residual risk, and who accepted it?" | Direct reference to the ethical review and sign-off documentation |

---

### Common Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Chronological diary structure | Presenting the project as "first we did X, then we did Y" without an organizing argument | Structure around the case for the design's soundness, using phases as supporting evidence |
| Missing traceability | Design decisions presented without connection to the requirements or evidence that motivated them | Build and reference an explicit traceability matrix |
| Overstating success | Glossing over unmet criteria or limitations to present an uncritically positive account | Present limitations honestly; this strengthens rather than undermines credibility |
| Presentation mirrors the written document | Attempting to present the full written case study verbally within a limited time slot | Adapt content deliberately for oral format, per the adaptation guidance above |
| Evaluation results without context | Presenting metrics without connection to the acceptance criteria that defined success | Explicitly compare results against the originally defined criteria from requirements gathering |

---

### Application as the Capstone's Closing Deliverable

The final case study and presentation should function as evidence that the entire human-centered automation design process — from initial stakeholder engagement through ethical sign-off — was conducted as an integrated, evidence-based practice rather than a sequence of disconnected exercises. A strong final deliverable makes the reasoning connecting each phase explicit, treats limitations and residual risk as part of a credible account rather than omissions, and closes with specific, actionable recommendations that demonstrate the project's findings have genuine operational consequence beyond the academic exercise itself.

---

**Related Topics**

- Systems Analysis and Stakeholder Requirements Gathering
- Function Allocation Decision-Making in System Design
- Prototyping and Iterative Human-in-the-Loop Evaluation
- Change Management and Implementation Planning
- Evaluation Frameworks for Human-Automation System Performance
- Ethical Review and Organizational Sign-Off