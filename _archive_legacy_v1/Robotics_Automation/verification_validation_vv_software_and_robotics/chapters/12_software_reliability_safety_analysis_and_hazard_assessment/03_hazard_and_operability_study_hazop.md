## Hazard and Operability Study (HAZOP)


### Overview

Hazard and Operability Study (HAZOP) is a structured, team-based hazard identification technique that systematically examines a system's design by applying a fixed set of **guide words** to each element of a process or system, generating deviations from intended design behavior and reasoning through their potential causes, consequences, and safeguards. Originating in the chemical process industry in the 1960s at ICI, HAZOP has since been adapted for software and complex systems (notably via IEC 61882 and software-specific adaptations such as SHARD, Software Hazard Analysis and Resolution in Design) as a systematic alternative and complement to the failure-mode-driven techniques of FMEA and FTA. Within V&V, HAZOP's distinctive contribution is its **guide-word-driven systematic prompting**: rather than relying on an analyst's prior knowledge of specific failure modes (as FMEA does) or starting from a pre-identified top event (as FTA does), HAZOP forces structured consideration of an exhaustive set of deviation categories against every design element, surfacing hazards that might not be anticipated by either failure-mode-based or top-event-based analysis alone.

### The Guide Word Methodology

HAZOP's core mechanism is applying a standard set of **guide words** — each representing a category of deviation from design intent — systematically against each **parameter** (a design attribute of interest, such as flow, pressure, timing, or, in a software adaptation, a data value, message, or control signal) at each **node** (a specific point in the system or process under examination).

```mermaid
flowchart TD
    A[Select System Node<br/>e.g., 'velocity command sent to motor controller'] --> B[Select Parameter<br/>e.g., 'velocity value']
    B --> C[Apply Guide Words Systematically]
    C --> D["NO/NONE — velocity command not sent"]
    C --> E["MORE — velocity value exceeds intended range"]
    C --> F["LESS — velocity value below intended range"]
    C --> G["REVERSE — velocity direction reversed"]
    C --> H["AS WELL AS — additional unintended command sent alongside"]
    C --> I["OTHER THAN — completely different, malformed command sent"]
    C --> J["EARLY/LATE — command sent before/after intended timing"]
    D --> K[For each deviation: identify Cause,<br/>Consequence, existing Safeguards,<br/>and required Action]
    E --> K
    F --> K
    G --> K
    H --> K
    I --> K
    J --> K
```

**Standard guide words and their meaning**:

- **NO / NONE**: The intended function or parameter is completely absent (e.g., "no sensor reading received").
- **MORE / LESS**: A quantitative parameter deviates above or below its intended value or rate (e.g., "sensor reading rate is higher/lower than specified").
- **AS WELL AS**: An additional, unintended element occurs alongside the intended one (e.g., "an additional, spurious command is transmitted alongside the intended one").
- **PART OF**: Only a portion of the intended function or data occurs (e.g., "only part of a multi-field message is received").
- **REVERSE**: The logical opposite of the intended function occurs (e.g., "motor direction is reversed from commanded direction").
- **OTHER THAN**: A completely different outcome from the intended one occurs (e.g., "a malformed or entirely unexpected message type is received instead of the intended one").
- **EARLY / LATE**: The intended function occurs at the wrong time relative to its intended schedule — a guide word category with particular relevance to the timing-sensitive robotics systems discussed under Temporal Logic and Hybrid Systems and Timed Automata Verification in the previous chapter.

### HAZOP Session Structure and Team Composition

**Key Points**

- HAZOP is distinctively a **team-based, facilitated workshop technique** rather than a technique conducted by a single analyst working independently — a HAZOP session typically brings together a multidisciplinary team (systems engineers, software developers, safety engineers, and domain/operations experts) under a trained facilitator who systematically works through nodes and guide words, with a dedicated scribe recording causes, consequences, existing safeguards, and follow-up actions for each identified deviation.
- This team-based structure is a deliberate design feature, not merely a logistical choice: the guide-word prompting mechanism is specifically intended to draw out perspectives and failure scenarios that no single team member would have identified independently, exploiting cross-disciplinary knowledge diversity in a structured way — a methodological characteristic that distinguishes HAZOP from the more individually-conducted analytical style typical of FMEA scoring or FTA tree construction.
- For each identified deviation, the standard HAZOP worksheet records: the **cause** (what could produce this deviation), the **consequence** (what happens if it occurs, unmitigated), existing **safeguards** (design features, controls, or procedures already in place that would prevent, detect, or mitigate the deviation), and required **actions** (further design changes, additional analysis, or additional verification/test coverage needed where existing safeguards are judged insufficient).

### Worked Example: HAZOP Applied to a Robotic Navigation Command Pipeline

| Node | Parameter | Guide Word | Deviation | Cause | Consequence | Safeguard | Action |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Path planner → controller | Waypoint command | NONE | No waypoint sent | Planner node crash or deadlock | Robot stops receiving navigation updates, may continue last command indefinitely | Watchdog timeout on command staleness | Verify watchdog timeout value is appropriately tuned; add explicit planner-liveness monitoring |
| Path planner → controller | Waypoint command | MORE | Waypoint far outside operational area | Planner coordinate transform error | Robot commanded to travel to unreachable/unsafe location | Bounds-checking on received waypoints | Confirm bounds-check covers full possible transform-error range |
| Sensor → perception node | Obstacle distance | LATE | Distance reading delayed beyond control loop deadline | Network congestion on sensor topic | Stale distance used in collision-avoidance decision | Message timestamp staleness check | Verify staleness threshold aligns with actual required response time (connects to MTL timing requirements) |
| Perception → planner | Obstacle classification | OTHER THAN | Classification returns unexpected/undefined category | Perception model edge case on novel input | Planner logic enters unhandled code path | None identified | Add explicit default-case handling; add to regression suite as a defect-derived test case |

**Key Points**

- This worked example illustrates HAZOP's distinctive value: the "OTHER THAN" deviation on obstacle classification surfaces an unhandled-default-case risk that neither a component-failure-mode-driven FMEA survey nor a specific-top-event-driven FTA analysis would necessarily have prompted directly — the guide word's systematic application to this specific parameter is what surfaces it, illustrating HAZOP's complementary discovery mechanism relative to the other two techniques.
- The "Action" column's outputs directly feed into concrete V&V activities covered elsewhere in this curriculum: watchdog timeout verification (connecting to timed-automata verification under Hybrid Systems and Timed Automata Verification), bounds-checking confirmation (connecting to contract-based verification under Design by Contract and Hoare Logic), and defect-derived regression test addition (directly connecting to Automated Regression Suites) — HAZOP's structured worksheet output is designed to translate directly into actionable verification and design follow-up items, not remain a purely documentary artifact.

### HAZOP vs. FMEA vs. FTA: Complementary Analytical Perspectives

| Aspect | HAZOP | FMEA | FTA |
| --- | --- | --- | --- |
| Reasoning direction | Systematic deviation prompting per node/parameter | Bottom-up, from component failure modes | Top-down, from a specified undesired event |
| Discovery mechanism | Guide-word-driven, team-based prompting | Analyst enumeration of known failure modes | Deductive decomposition of a specific hazard |
| Best suited for | Surfacing unanticipated deviations, process/design review | Systematically scoring and prioritizing known failure modes | Deep analysis of a specific, already-identified hazardous scenario |
| Output format | Structured worksheet (cause/consequence/safeguard/action) | Ranked table (RPN or Action Priority) | Boolean logic tree with minimal cut sets |
| Team structure | Facilitated multidisciplinary workshop | Typically individual or small-team analysis | Typically individual or small-team analysis |

**Key Points**

- These three techniques are frequently used together across a project's safety analysis lifecycle rather than as mutually exclusive alternatives: HAZOP's broad, systematic deviation-based sweep is often conducted earlier in design to surface a wide range of candidate hazards and deviations (including unanticipated ones the guide-word prompting specifically targets), FMEA's bottom-up component survey provides systematic, scored coverage of known component-level failure modes, and FTA's top-down decomposition is then applied to the highest-priority hazards identified by either preceding technique for deeper, quantitative analysis — this layered application directly parallels the combined-evidence-package philosophy discussed under Formal Methods in Safety-Critical Standards.
- HAZOP's team-based, cross-disciplinary discovery mechanism makes it particularly well suited to surfacing hazards arising from **interactions between subsystems or between software and physical/human elements** — exactly the kind of emergent, interface-level risk that a single-component-focused FMEA survey or a single-hazard-focused FTA tree might not directly prompt for, complementing both techniques' more narrowly scoped analytical structures.

### Software-Adapted HAZOP: SHARD and Related Methodologies

**Key Points**

- Standard HAZOP guide words were originally developed for continuous physical process parameters (flow, pressure, temperature) in chemical process plants; software-specific adaptations such as **SHARD (Software Hazard Analysis and Resolution in Design)** reinterpret the guide words for discrete software constructs — applying guide words to data flows, control flows, and timing rather than physical process variables, as illustrated in the navigation-pipeline worked example above (applying NONE/MORE/LATE/OTHER THAN to message parameters rather than fluid flow rates).
- [Inference] Given robotic systems' hybrid nature (spanning discrete software control logic, continuous physical dynamics, and direct physical/human interaction), software-adapted HAZOP variants are commonly reported as a natural fit for robotics hazard analysis specifically because the technique's guide-word framework transfers relatively directly across this hybrid boundary — the same guide words (NONE, MORE, LATE) can be meaningfully applied to a software message parameter, a physical sensor reading, or a mechanical actuator response, providing a degree of methodological continuity across the discrete-continuous divide that no single formal verification technique covered in the previous chapter achieves on its own, though the specific extent of HAZOP-for-robotics standardization varies across the industry and is less mature than automotive or process-industry HAZOP practice.

### HAZOP in Safety-Critical Standards and V&V Process Integration

**Key Points**

- HAZOP is explicitly referenced within several safety-critical hazard analysis frameworks, including as a recommended technique within ISO 26262's item-definition and hazard analysis phases and within IEC 61508's (the general functional safety standard underlying many domain-specific derivatives, as noted under Formal Methods in Safety-Critical Standards) safety lifecycle hazard identification activities — reflecting HAZOP's established status as a standard, industry-recognized hazard identification technique alongside FMEA and FTA.
- Consistent with the risk-based verification prioritization theme established throughout this chapter and the preceding formal methods chapter, HAZOP's identified high-consequence deviations and their corresponding "Action" items directly feed the same prioritization pipeline as FMEA's high-RPN failure modes and FTA's identified single-point-failure minimal cut sets — all three techniques ultimately funnel into the same downstream decision: which components, interfaces, and scenarios warrant the heaviest verification investment, whether that investment takes the form of formal methods (model checking, theorem proving), additional automated test coverage, or design-level mitigation.

### Common Pitfalls

- Conducting HAZOP as an unfacilitated or single-analyst exercise, undermining the cross-disciplinary discovery mechanism that is central to the technique's distinctive value relative to FMEA or FTA conducted individually
- Applying guide words mechanically without genuinely engaging domain expertise to assess plausibility of causes and severity of consequences, producing a worksheet that is procedurally complete but analytically shallow
- Treating HAZOP as a one-time design-review activity disconnected from downstream verification planning, failing to translate identified "Action" items into concrete test cases, formal verification targets, or design changes — mirroring the same living-document concern raised under Failure Mode and Effects Analysis
- Applying unadapted physical-process guide words directly to software or discrete-logic nodes without the kind of reinterpretation SHARD-style adaptations provide, producing awkward or low-value deviations that do not map meaningfully onto actual software failure characteristics

### Related Topics

- Failure Mode and Effects Analysis (FMEA)
- Fault Tree Analysis (FTA)
- Hazard Analysis and Risk Assessment (HARA)
- Formal Methods in Safety-Critical Standards
- Design by Contract and Hoare Logic
- Automated Regression Suites