## Function Allocation Decision-Making in System Design


### Overview and Purpose

Function allocation is the process of deciding which tasks or functions within a system should be performed by human operators, which by automation, and which through some shared or dynamic arrangement between the two. Within a capstone project in human-centered automation design, function allocation decisions translate the requirements and task analysis established earlier into concrete architecture: they determine the fundamental division of labor around which interfaces, training, and procedures must be built, making this one of the highest-leverage — and historically most poorly handled — decision points in automation system design.

**Key Points**

- Function allocation is not a one-time, static assignment; modern approaches treat it as a dynamic, context-dependent decision that can shift during operation.
- Classical allocation frameworks based on comparing human versus machine capabilities have known limitations and have been substantially supplemented by frameworks that account for teamwork, adaptability, and the second-order effects of automation on human performance.
- Poor function allocation is a root cause of many automation-related failures: over-automation produces skill decay and out-of-the-loop performance problems, while under-automation fails to relieve operator workload where it is most needed.
- Function allocation decisions should be traceable back to the requirements and task analysis outputs from earlier project phases rather than made independently of them.

---

### Historical Foundations: Fitts' List

The earliest widely used function allocation framework, developed by Paul Fitts in 1951 (often summarized as "MABA-MABA" — Men Are Better At / Machines Are Better At), compares humans and machines across capability dimensions and assigns each function to whichever is superior on the relevant dimension.

| Dimension | Humans Historically Better At | Machines Historically Better At |
| --- | --- | --- |
| Speed | — | Rapid, consistent response |
| Power output | — | Sustained high force/power |
| Consistency | — | Repetitive precision without fatigue |
| Information processing | Reasoning, judgment, improvisation in novel situations | High-volume, high-speed calculation |
| Memory | Flexible, associative recall | Large-capacity, precise storage/retrieval |
| Perception | Pattern recognition in ambiguous/novel stimuli | Detection of pre-specified signals at high speed |
| Reasoning under uncertainty | Inductive reasoning, improvisation | Deductive, rule-based computation |

#### Limitations of Fitts' List

- **Static comparison**: Assumes capabilities are fixed, when in practice both human skill and machine capability change substantially with technology and training.
- **Ignores second-order effects**: Allocating a function to automation because the machine "does it better" in isolation ignores how removing the human from that function affects the human's understanding, skill maintenance, and ability to intervene when the automation fails.
- **Treats allocation as static**: A single fixed division of labor, rather than one that can adapt to context (workload, automation reliability, situation criticality).
- **Ignores joint human-machine system performance**: Comparing humans and machines function-by-function in isolation does not guarantee the combined sociotechnical system performs well as a whole.

---

### Post-Fitts Frameworks

#### Levels of Automation (LOA) Taxonomy

Rather than a binary human-or-machine allocation, automation can be assigned along a continuum of levels describing how much of the decision-making and action-execution process is delegated to the machine, commonly summarized following Sheridan and Verplank's ten-level scale (abbreviated here):

| Level (approx.) | Description |
| --- | --- |
| 1 | The computer offers no assistance; human does it all |
| 3–4 | The computer suggests alternatives; human selects and executes |
| 5–6 | The computer selects an action; human can veto before execution |
| 7–8 | The computer executes automatically, informing the human afterward, or only if asked |
| 10 | The computer acts fully autonomously, ignoring the human entirely |

This taxonomy allows function allocation to specify not just *who* performs a function but *how much authority* the automation holds at each stage — information acquisition, information analysis, decision selection, and action implementation — recognizing that a system might automate information analysis heavily while keeping decision selection at a low automation level.

#### Four-Stage Model of Automation (Parasuraman, Sheridan, and Wickens)

Automation level can be specified independently across four processing stages, allowing more granular and often more appropriate allocation than a single overall automation level:

```mermaid
flowchart LR
    A[Information
    Acquisition] --> B[Information
    Analysis]
    B --> C[Decision
    Selection]
    C --> D[Action
    Implementation]
```

**Example**

A radiation-therapy planning system might apply a high level of automation to Information Acquisition (automatically pulling and registering imaging data) and Information Analysis (automatically identifying candidate tumor boundaries), while deliberately keeping Decision Selection at a low automation level (clinician must actively approve the treatment plan) and Action Implementation at a moderate level (automated delivery only after explicit clinician authorization) — a differentiated allocation that a single overall "level of automation" rating could not represent.

#### Adaptive and Adaptable Automation

Rather than fixing allocation in advance, adaptive automation dynamically shifts function allocation during operation based on real-time indicators (operator workload, physiological state, task criticality), while adaptable automation allows the human operator to actively request a change in allocation. This directly connects function allocation decisions to workload and situation awareness assessment instruments, since triggering criteria for adaptive shifts typically rely on the same workload and SA measures used in evaluation research.

---

### Decision Framework for Function Allocation

#### Guiding Questions Beyond "Who Does It Better"

1. **What happens to human performance if this function is removed from active practice?** — assesses skill decay and out-of-the-loop risk.
2. **What is the cost of an automation failure at this function, and can the human detect and recover from it?** — assesses the criticality of maintaining human situation awareness even when automation performs the function under normal conditions.
3. **Does automating this function change the operator's role in a way that affects job satisfaction, accountability, or perceived control?** — connects to organizational and human factors requirements.
4. **Is the function's difficulty stable, or does it vary with context such that a fixed allocation will be suboptimal in some conditions?** — motivates adaptive allocation consideration.
5. **What are the legal, regulatory, or liability implications of automating this decision-level function?** — particularly relevant for decision-selection-stage automation in safety-critical or accountability-sensitive domains.

#### Function Allocation Decision Procedure

1. **Derive candidate functions from the task analysis** (Hierarchical Task Analysis output) developed during requirements gathering.
2. **Classify each function by processing stage** (acquisition, analysis, decision, action) using the four-stage model.
3. **Evaluate each function against the guiding questions above**, not solely relative capability comparison.
4. **Propose a level of automation per stage per function**, rather than a single blanket allocation.
5. **Assess joint system performance implications** — how does this allocation affect operator situation awareness, workload, and skill maintenance across the full task, not just the isolated function?
6. **Validate with stakeholders** (drawing on participatory methods) — operators and supervisors should review proposed allocations, since acceptance and trust are strongly shaped by whether affected personnel had input into the allocation decision.
7. **Specify adaptive triggers, if applicable** — define the conditions (workload thresholds, reliability degradation, criticality escalation) under which allocation shifts dynamically.
8. **Document allocation decisions with rationale**, linked to the requirements specification for traceability.

#### Function Allocation Decision Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" font-family="Arial, sans-serif">
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold">Function Allocation Decision Flow (svg_diagram)</text>
<rect x="300" y="40" width="180" height="50" rx="5" fill="#e8f0fe" stroke="#1a56db" />
<text x="390" y="70" text-anchor="middle" font-size="11">Candidate function
from task analysis</text>
<line x1="390" y1="90" x2="390" y2="120" stroke="#555" stroke-width="1.3" marker-end="url(#arrowF)" />
<rect x="270" y="120" width="240" height="55" rx="5" fill="#fef9e7" stroke="#b7950b" />
<text x="390" y="142" text-anchor="middle" font-size="11">Classify by processing stage:</text>
<text x="390" y="158" text-anchor="middle" font-size="10">acquisition / analysis / decision / action</text>
<line x1="390" y1="175" x2="390" y2="205" stroke="#555" stroke-width="1.3" marker-end="url(#arrowF)" />
<rect x="230" y="205" width="320" height="55" rx="5" fill="#fdedec" stroke="#c0392b" />
<text x="390" y="227" text-anchor="middle" font-size="11">Evaluate: skill-decay risk, failure</text>
<text x="390" y="243" text-anchor="middle" font-size="11">detectability, criticality, role impact</text>
<line x1="390" y1="260" x2="390" y2="290" stroke="#555" stroke-width="1.3" marker-end="url(#arrowF)" />
<rect x="200" y="290" width="380" height="55" rx="5" fill="#eafaf1" stroke="#1e8449" />
<text x="390" y="312" text-anchor="middle" font-size="11">Assign per-stage automation level;</text>
<text x="390" y="328" text-anchor="middle" font-size="11">specify adaptive triggers if applicable</text>
</svg>

---

### Common Allocation Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Leftover principle | Automating everything technically feasible, then assigning humans whatever remains, without regard for whether the resulting human role is coherent or supportable | Design the human role deliberately as a positive allocation decision, not a residual |
| Clumsy automation | Automation that reduces workload during already-low-workload phases but adds workload during high-workload phases (e.g., reprogramming demands during an emergency) | Evaluate allocation across the full range of operating conditions, including degraded/emergency phases |
| Ironies of automation | Automating routine operation while leaving humans responsible for the rare, hardest cases (automation failure, edge cases) without the practice needed to handle them well | Preserve deliberate skill-maintenance opportunities; consider partial/adaptable automation |
| Allocation without traceability | Allocation decisions made ad hoc without connection to documented requirements or task analysis | Maintain explicit traceability from requirements to allocation rationale |
| Ignoring team-level effects | Allocating functions individually without considering how the change reshapes coordination among multiple operators or roles | Model function allocation within full team/task context, not function-by-function in isolation |

---

### Application to the Capstone Project

In a human-centered automation design capstone, function allocation decisions should be documented as a formal deliverable that maps each function identified in the task analysis to a specified automation level per processing stage, accompanied by explicit rationale tied to the guiding questions above and to the human factors requirements established during stakeholder requirements gathering. This allocation document becomes the direct input to subsequent interface design, procedure development, and training needs analysis, and should be revisited iteratively as usability testing and evaluation in later project phases reveal whether the chosen allocation actually supports the situation awareness, workload, and trust outcomes intended.

---

**Related Topics**

- Systems Analysis and Stakeholder Requirements Gathering
- Hierarchical and Cognitive Task Analysis
- Workload and Situation Awareness Assessment Instruments
- Adaptive Automation and Dynamic Function Allocation
- Trust Calibration and Complacency in Human-Automation Interaction
- Out-of-the-Loop Performance Problem in Supervisory Control