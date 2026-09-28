## Human Error Taxonomies of Slips, Lapses, and Mistakes

### Overview

Human error taxonomies provide structured classification schemes for understanding why humans deviate from intended actions or outcomes in sociotechnical systems. The foundational taxonomy in this domain, developed primarily by James Reason, separates unintended actions into three categories: slips, lapses, and mistakes. This classification underlies error analysis in aviation, nuclear power, healthcare, and industrial automation contexts, and directly informs how ergonomists design human-machine interfaces to prevent, detect, and recover from error.

### The Skill-Rule-Knowledge (SRK) Framework Foundation

Before classifying error types, it is necessary to understand the behavioral level at which the error occurs. Jens Rasmussen's Skill-Rule-Knowledge framework describes three levels of human performance:

- **Skill-based behavior**: Highly practiced, automatic sensorimotor patterns requiring minimal conscious attention (e.g., typing, driving a familiar route)
- **Rule-based behavior**: Application of stored rules or procedures to recognized situations (e.g., "if alarm X sounds, execute procedure Y")
- **Knowledge-based behavior**: Novel problem-solving using conscious analytical reasoning when no pre-stored rule applies

Reason's taxonomy maps error types onto this framework: slips and lapses occur at the skill-based level, while mistakes occur at the rule-based or knowledge-based levels.

```mermaid
graph TD
    A[Human Performance Levels] --> B[Skill-Based Behavior]
    A --> C[Rule-Based Behavior]
    A --> D[Knowledge-Based Behavior]
    B --> E[Slips - execution failures]
    B --> F[Lapses - memory failures]
    C --> G[Rule-Based Mistakes]
    D --> H[Knowledge-Based Mistakes]
    E --> I[Action not as planned]
    F --> J[Memory/monitoring failure]
    G --> K[Misapplication of good rule /<br/>Application of bad rule]
    H --> L[Incomplete or incorrect<br/>mental model]
```

### Core Definitions

**Slips**

A slip occurs when the intention is correct, but the execution of the action deviates from that intention. The plan was adequate; the action carrying it out failed. Slips are attentional failures.

- **Example**: A worker intends to press the "stop" button on a control panel but presses the adjacent "reset" button because the two are visually similar and closely positioned.
- **Key Points**:
  - Occurs during automatic, skill-based execution
  - The correct intention was formed
  - Failure happens at the action-execution stage
  - Often triggered by strong habit intrusion, interference from a similar but more frequent action, or interruption during a routine sequence

**Lapses**

A lapse is a failure of memory that results in the omission of a planned action or step, or a failure to retrieve information needed to complete a task. Unlike slips, lapses are not always observable to an external party because they are internal to the mental process (e.g., forgetting) rather than a visible incorrect action.

- **Example**: A technician performs a multi-step shutdown checklist and skips step 6 because they were interrupted by a phone call and, upon returning, believed they had already completed it.
- **Key Points**:
  - Involves memory storage or retrieval failure
  - Common in checklist-based procedures, especially after interruption
  - May be undetectable until consequences manifest downstream
  - Prospective memory failures (forgetting to perform a future intended action) are a major subtype

**Mistakes**

A mistake occurs when the action proceeds exactly as planned, but the plan itself was inadequate to achieve the intended outcome. Mistakes are failures of the planning or problem-solving process, not execution.

- **Rule-based mistakes**: Misapplication of a normally good rule to a situation where it does not apply, or correct application of a bad/outdated rule. Example: applying a familiar troubleshooting rule that worked for a previous fault signature to a superficially similar but mechanically different fault.
- **Knowledge-based mistakes**: Occur when no applicable rule exists and the operator must reason from first principles under time pressure and incomplete information, leading to errors from bounded rationality, confirmation bias, or an incomplete mental model of the system.
- **Key Points**:
  - The action matches the intention/plan
  - The plan itself was wrong
  - Much harder to detect in real time because the operator believes they are acting correctly
  - Strongly linked to inadequate training, poor situational awareness, or flawed system models

### Comparative Table

| Dimension | Slip | Lapse | Mistake |
| --- | --- | --- | --- |
| Intention | Correct | Correct | Incorrect (flawed plan) |
| Execution | Incorrect | Action omitted/order disrupted | Correct (as planned) |
| Behavioral level | Skill-based | Skill-based (memory) | Rule- or knowledge-based |
| Observability | Usually visible | Often invisible until effect appears | Visible only when outcome deviates |
| Typical cause | Attentional capture, habit intrusion | Interruption, prospective memory failure | Wrong rule selection, incomplete mental model |
| Detection difficulty | Low-moderate | Moderate-high | High |

### Reason's Generic Error-Modelling System (GEMS)

James Reason integrated slips, lapses, and mistakes into the Generic Error-Modelling System, which traces how failures cascade through the SRK levels. GEMS proposes that operators default to skill-based routines first; if a mismatch is detected, they shift to rule-based diagnosis; if no rule applies, they escalate to knowledge-based reasoning. Errors can occur at any transition point, and the taxonomy of slip/lapse/mistake corresponds directly to where in this cascade the failure occurred.

```mermaid
flowchart LR
    Start[Task Encountered] --> Skill{Familiar<br/>Pattern?}
    Skill -- Yes --> SkillExec[Execute Automatic Routine]
    SkillExec --> SlipLapse[Vulnerable to<br/>Slips and Lapses]
    Skill -- No --> Rule{Stored Rule<br/>Matches?}
    Rule -- Yes --> RuleExec[Apply Rule]
    RuleExec --> RuleMistake[Vulnerable to<br/>Rule-Based Mistakes]
    Rule -- No --> Knowledge[Reason from<br/>First Principles]
    Knowledge --> KMistake[Vulnerable to<br/>Knowledge-Based Mistakes]
```

### Distinguishing Errors from Violations

Reason's broader taxonomy separates unintentional errors (slips, lapses, mistakes) from violations, which are intentional deviations from known safe procedures or rules (e.g., bypassing a safety interlock to save time). Violations are motivational or organizational in origin rather than cognitive, and are typically subclassified as routine violations, situational violations, and exceptional violations. This distinction matters for automation design because slips and lapses are addressed through interface and interruption-management design, while violations require addressing organizational incentives, workload, and safety culture. [Inference: the precise sub-classification of violations varies slightly across texts and industry adaptations of Reason's model.]

### Application to Automation and Human-Machine Interfaces

In automated and semi-automated systems, this taxonomy directly shapes design interventions:

- **Preventing slips**: Increase physical/visual differentiation between controls with different consequences (e.g., shape-coding, spatial separation, confirmation dialogs for high-consequence actions), reduce mode ambiguity so operators don't act on the wrong system state.
- **Preventing lapses**: Use forcing functions and external memory aids (checklists with physical tick-off requirements, automated step-sequencing that blocks skipped steps, interruption-recovery cues that show "last completed step").
- **Preventing mistakes**: Improve training to correct flawed mental models, provide decision-support systems that surface relevant rules and disconfirming evidence, and design automation transparency so operators understand *why* the system is behaving a certain way rather than relying on an outdated heuristic.

### Error Detection SVG (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" font-family="sans-serif">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Slip / Lapse / Mistake Decision Path (svg_diagram)</text>
<rect x="20" y="60" width="180" height="60" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="110" y="85" text-anchor="middle" font-size="12">Was the intention/plan correct?</text>
<line x1="200" y1="90" x2="280" y2="90" stroke="#333" marker-end="url(#arrow)" />
<text x="240" y="80" text-anchor="middle" font-size="10">No</text>
<rect x="280" y="60" width="180" height="60" rx="8" fill="#fde8e8" stroke="#a54a4a" />
<text x="370" y="85" text-anchor="middle" font-size="12">MISTAKE</text>
<text x="370" y="100" text-anchor="middle" font-size="10">(bad plan, executed as intended)</text>
<line x1="110" y1="120" x2="110" y2="170" stroke="#333" marker-end="url(#arrow)" />
<text x="130" y="150" text-anchor="middle" font-size="10">Yes</text>
<rect x="20" y="170" width="180" height="60" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="110" y="195" text-anchor="middle" font-size="12">Did the action match the plan?</text>
<line x1="200" y1="200" x2="280" y2="200" stroke="#333" marker-end="url(#arrow)" />
<text x="240" y="190" text-anchor="middle" font-size="10">No</text>
<rect x="280" y="170" width="200" height="60" rx="8" fill="#fff4d6" stroke="#a58a4a" />
<text x="380" y="192" text-anchor="middle" font-size="12">SLIP or LAPSE</text>
<text x="380" y="208" text-anchor="middle" font-size="10">visible execution error = slip</text>
<text x="380" y="222" text-anchor="middle" font-size="10">omitted/forgotten step = lapse</text>
<line x1="110" y1="230" x2="110" y2="260" stroke="#333" marker-end="url(#arrow)" />
<text x="150" y="250" text-anchor="middle" font-size="10">Yes</text>
<rect x="20" y="260" width="180" height="30" rx="8" fill="#e8fde8" stroke="#4aa54a" />
<text x="110" y="280" text-anchor="middle" font-size="12">No error / success</text>
</svg>

### Worked Example: Automated Manufacturing Line

Consider an operator monitoring a semi-automated packaging line with an alarm-driven interface.

- **Slip scenario**: The operator intends to acknowledge alarm A on the HMI but taps the adjacent "silence all" button because both are small, grouped closely, and visually similar under time pressure.
- **Lapse scenario**: During a changeover procedure, the operator is interrupted to answer a supervisor's question and subsequently forgets to re-engage the safety guard interlock, believing the changeover sequence was already complete.
- **Mistake scenario**: The operator observes a fault code they have seen before that historically indicated a sensor calibration issue, applies the standard recalibration rule, but the code actually indicates a downstream mechanical jam this time; the rule was misapplied to a superficially similar but distinct fault (rule-based mistake).

### Related Topics

- Skill-Rule-Knowledge (SRK) framework and its ergonomic design implications
- James Reason's Swiss Cheese Model of organizational accidents
- Violations vs. errors: routine, situational, and exceptional violation taxonomy
- Resilience engineering and Safety-II perspectives on error variability
- Human Reliability Assessment (HRA) techniques (e.g., THERP, CREAM, HEART)
- Interruption management and prospective memory support in interface design
- Error recovery and detection latency in automated control systems