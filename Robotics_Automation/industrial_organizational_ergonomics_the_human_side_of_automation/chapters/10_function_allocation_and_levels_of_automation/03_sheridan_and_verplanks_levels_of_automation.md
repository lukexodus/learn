## Sheridan and Verplank's Levels of Automation

### Origin and Purpose

**Key Points**

- The Levels of Automation (LOA) scale was developed by Thomas Sheridan and William Verplank in a 1978 technical report prepared for the Office of Naval Research, in the context of designing supervisory control systems for undersea teleoperation.
- The scale was created to address a limitation of earlier function allocation approaches such as the **Fitts List / MABA-MABA framework**: rather than treating automation as a binary human-or-machine assignment per function, Sheridan and Verplank proposed a **graduated continuum** describing how much decision-making and action authority is retained by the human versus delegated to the computer/machine for a given function.
- The scale was formulated specifically around the allocation of the **decision and action-selection** stages of a task — that is, it addresses not merely who senses or acts, but who decides what action to take and how much the human is informed of, or consulted on, that decision.

### The Ten-Level Scale

The Sheridan-Verplank scale defines ten discrete levels, ordered from full human control to full computer autonomy:

| Level | Description |
| --- | --- |
| 1 | The computer offers no assistance; the human must make all decisions and take all actions. |
| 2 | The computer offers a complete set of decision/action alternatives. |
| 3 | The computer narrows the selection down to a few choices. |
| 4 | The computer suggests one alternative. |
| 5 | The computer executes that suggestion if the human approves. |
| 6 | The computer allows the human a restricted time to veto before automatic execution. |
| 7 | The computer executes automatically, then necessarily informs the human. |
| 8 | The computer executes automatically, then informs the human only if asked. |
| 9 | The computer executes automatically, then informs the human only if it (the computer) decides to. |
| 10 | The computer decides everything and acts autonomously, ignoring the human entirely. |

**Key Points**

- The scale is ordered such that increasing level number corresponds to increasing computer autonomy and decreasing human involvement in both the decision and the notification of that decision.
- The transition between Level 6 and Level 7 is frequently treated as the critical boundary in human factors analysis: at Level 6 and below, the human retains a meaningful veto opportunity *before* action occurs; at Level 7 and above, the human is only informed *after* the action has already been executed, fundamentally changing the human's role from controller to after-the-fact observer.
- [Inference] Because the scale was formulated in 1978 for a specific naval teleoperation context, its ten discrete levels are often treated in later literature as illustrative benchmarks along a continuum rather than as the only permissible granularity — subsequent researchers have proposed both coarser and finer-grained variants.

```mermaid
flowchart LR
    L1[1: No assistance] --> L2[2: Offers all alternatives]
    L2 --> L3[3: Narrows to a few choices]
    L3 --> L4[4: Suggests one alternative]
    L4 --> L5[5: Executes if approved]
    L5 --> L6[6: Executes unless vetoed in time]
    L6 --> L7[7: Executes, then informs automatically]
    L7 --> L8[8: Executes, informs only if asked]
    L8 --> L9[9: Executes, informs only if computer decides]
    L9 --> L10[10: Fully autonomous, no human involvement]
    subgraph Human retains veto before action
    L1
    L2
    L3
    L4
    L5
    L6
    end
    subgraph Human informed after or not at all
    L7
    L8
    L9
    L10
    end
```

### Interpreting the Scale: Key Structural Features

**Key Points**

- The scale conflates two conceptually separable dimensions — **decision authority** (who chooses the action) and **feedback/transparency** (whether and when the human is informed) — into a single ordered continuum. This conflation is one of the most frequently noted structural properties of the original formulation in later critical literature.
- Levels 2–4 describe a progression of **decision support** in which the computer's role expands from presenting all options, to narrowing options, to recommending a single option — the human retains final action authority throughout.
- Levels 5–6 describe a transition zone in which the computer's recommended action becomes the default outcome, contingent on human approval (Level 5) or absence of a timely veto (Level 6) — this is the boundary at which authority begins to shift from human-initiated to computer-initiated action.
- Levels 7–10 describe a progression of **diminishing transparency** given a computer that already acts autonomously — the human's informational position degrades from guaranteed notification (7) to conditional notification (8–9) to no notification (10).

### Relationship to Later Frameworks

**Key Points**

- The Sheridan-Verplank scale was substantially extended by **Parasuraman, Sheridan, and Wickens (2000)**, who applied a similar graduated-level logic independently across each of four functional stages (information acquisition, information analysis, decision selection, action implementation) rather than treating automation as a single overall level — directly addressing the conflation critique above by allowing, for example, high automation of information acquisition alongside low automation of decision selection within the same system.
- The scale is a direct conceptual successor to the **Fitts List / MABA-MABA** framework: where the Fitts List assigns each function a binary human-or-machine allocation, Sheridan-Verplank replaces that binary assignment with a ten-point graduated continuum applied to the decision/action functions specifically.
- The Sheridan-Verplank scale remains a standard reference point in human factors engineering, human-robot interaction, and automotive automation research (informing, alongside independent developments, later graduated-automation classification efforts such as SAE J3016 for vehicle automation) for characterizing where a given automated decision aid sits along the control-authority spectrum.

### Worked Example: Automated Alarm Response System

Consider a process-control alarm system that detects an abnormal condition and can potentially shut down equipment automatically.

| Level | System Behavior in This Example |
| --- | --- |
| 2 | System displays all possible corrective actions; operator selects and executes manually. |
| 4 | System highlights its single recommended corrective action; operator must manually initiate it. |
| 6 | System will automatically execute the shutdown in 30 seconds unless the operator cancels it. |
| 7 | System executes the shutdown immediately and displays a notification to the operator. |
| 9 | System executes the shutdown and logs the event, but does not proactively alert the operator. |

**[Inference]** This progression illustrates why the Level 6/7 boundary is treated as ergonomically significant in practice: Level 6 preserves a meaningful human veto window appropriate for consequential but reversible actions, while Level 7 and above are typically reserved for situations where the time-criticality of the hazard outweighs the value of human review — the appropriate level for a given real system is a design judgment informed by the specific risk and time-criticality profile of the function in question, rather than a fixed universal choice.

### Critiques and Limitations

**Key Points**

- As with static function allocation generally, a single fixed Sheridan-Verplank level assigned to a function at design time does not adapt to changing operator workload or situational criticality — a limitation directly addressed by later **adaptive automation** approaches that allow the level itself to shift dynamically during operation.
- The conflation of decision authority and feedback/transparency into one ordered scale means two systems at the "same level" description can differ substantially in practice depending on how narrowly or broadly each level is interpreted for a specific application — a source of ambiguity noted in subsequent applications of the framework and part of the motivation for the more structurally explicit four-stage Parasuraman-Sheridan-Wickens model.

### Conclusion

The Sheridan-Verplank Levels of Automation scale marked a foundational advance over binary function allocation approaches by introducing a graduated, ten-point continuum of computer decision authority and human notification. While its conflation of authority and transparency, and its static, single-level-per-function structure, were subsequently addressed by extended frameworks, the scale remains a core historical and pedagogical reference point for characterizing the degree of automation in supervisory control systems across human factors engineering and organizational ergonomics.

**Related Topics**

- The Fitts List and the MABA-MABA framework
- Parasuraman-Sheridan-Wickens four-stage automation model (2000)
- SAE J3016 levels of driving automation
- Adaptive and adjustable automation
- Supervisory control theory