## Human-Computer Interaction Foundations


### Overview

Human-Computer Interaction (HCI) is the interdisciplinary field concerned with the design, evaluation, and implementation of interactive computing systems for human use, and with the study of the major phenomena surrounding that interaction. HCI draws on cognitive psychology, computer science, design, and human factors engineering to explain and predict how people perceive, understand, and act upon interactive systems. Within Industrial and Organizational Ergonomics, HCI foundations provide the theoretical models underlying practical display, control, and usability guidance, explaining *why* those guidelines work in terms of the structure of human perception, cognition, and motor action.

### Historical Roots and Relationship to Human Factors

HCI emerged in the early 1980s as personal computing made the general population, rather than trained specialists, into computer users, shifting the field's central problem from operating specialized machinery (the traditional domain of human factors engineering) to designing general-purpose interactive software. HCI absorbed core human factors principles (Fitts's Law, stimulus-response compatibility, workload theory) while adding a strong design and cognitive-modeling tradition of its own, particularly through the work of Stuart Card, Thomas Moran, and Allen Newell, whose 1983 book *The Psychology of Human-Computer Interaction* introduced formal, quantitative models of user cognition applicable to interface design.

**Key Points**

- HCI and human factors/ergonomics overlap substantially but differ in typical scope: human factors traditionally emphasizes physical/perceptual-motor performance and safety in specialized work systems, while HCI traditionally emphasizes cognitive modeling and design of general interactive software — the two traditions have converged considerably as software has become embedded in nearly all work systems.
- Within this course's automation-focused context, HCI models of user cognition (below) provide the mechanistic explanation for why the display/control and usability principles covered elsewhere function as they do.

### The Human Processor Model (Model Human Processor)

Card, Moran, and Newell's **Model Human Processor (MHP)** represents the human as an information-processing system composed of three interacting subsystems, each with characteristic processing cycle times, analogous to a computer architecture:

- **Perceptual system**: processes sensory input (visual, auditory), with a characteristic cycle time on the order of 100 ms.
- **Cognitive system**: performs decision-making, memory retrieval, and reasoning, with a cycle time on the order of 70 ms.
- **Motor system**: executes physical responses, with a cycle time on the order of 70 ms.

The MHP allows analysts to predict, with reasonable accuracy, the time required for a user to perceive a stimulus, decide on a response, and execute it — forming the theoretical basis for engineering-style performance prediction models in interface design.

```mermaid
flowchart LR
    A[Stimulus] --> B[Perceptual System ~100ms]
    B --> C[Cognitive System ~70ms]
    C --> D[Motor System ~70ms]
    D --> E[Response/Action]
    E -.feedback.-> A
```

### GOMS: Goals, Operators, Methods, and Selection Rules

GOMS is a formal analytic technique built on the MHP for modeling and predicting expert user performance on routine, well-learned tasks.

- **Goals**: the end states the user wants to achieve.
- **Operators**: the atomic perceptual, cognitive, or motor actions available to the user (e.g., "move hand to mouse," "press key," "verify screen has updated").
- **Methods**: sequences of operators that accomplish a goal.
- **Selection rules**: rules governing which method a user chooses when more than one method is available.

**Application**: GOMS analysis can predict the execution time for an expert performing a routine task (e.g., completing a standard data-entry workflow) by summing the standard time values for each required operator, enabling comparison of alternative interface designs *before* building and user-testing them.

**Key Points**

- GOMS models predict *skilled, error-free, routine* performance; they do not model learning, novice exploration, or error recovery.
- Several GOMS variants exist with differing levels of formality and predictive precision, notably **KLM (Keystroke-Level Model)**, a simplified GOMS variant that predicts execution time from keystroke-level operator counts alone, widely used for rapid comparative interface evaluation.
- [Inference] Because GOMS/KLM require substantial upfront modeling effort and apply only to routine expert task execution, they are typically used for comparative evaluation of a small number of design alternatives on a well-defined task, rather than as a general-purpose evaluation method across an entire interface.

### Norman's Model of Interaction: The Gulfs of Execution and Evaluation

Donald Norman's model, from *The Design of Everyday Things*, frames interaction as a cycle in which the user must bridge two conceptual "gulfs":

- **Gulf of Execution**: the gap between the user's goal and the actions the system permits to achieve it — bridged by clear **affordances** (perceived possibilities for action) and legible mappings between controls and their effects.
- **Gulf of Evaluation**: the gap between the system's actual state and the user's understanding of that state after acting — bridged by clear, timely **feedback**.

Norman's seven-stage **Action Cycle** elaborates this: (1) forming a goal, (2) forming an intention, (3) specifying an action, (4) executing the action, (5) perceiving the resulting system state, (6) interpreting that state, (7) evaluating the outcome against the original goal. Interaction breakdowns can be diagnosed by identifying at which stage the user's mental process failed to map correctly onto the interface.

**Key concepts introduced by this model, foundational to interface design vocabulary:**

- **Affordances**: properties of an object that suggest how it can be used (a button affords pushing).
- **Signifiers**: explicit signals (labels, icons, visual cues) that communicate where an action should take place, distinct from affordances themselves.
- **Mapping**: the relationship between controls and their effects, ideally following natural, spatially compatible correspondence (directly related to stimulus-response compatibility, covered under display/control design).
- **Feedback**: information returned to the user about the effect of an action, needed to close the Gulf of Evaluation.

### Mental Models and Conceptual Models

A **mental model** is a user's internal representation of how a system works, built from experience, training, and the system's visible behavior, used to predict system behavior and guide interaction. A **conceptual model** is the designer's intended representation of the system, ideally communicated to the user through the interface's design so that the user's mental model converges with the system's actual operation.

**Key Points**

- Mismatches between a user's mental model and a system's actual behavior are a major source of interaction errors, particularly in complex or automated systems where internal logic is not directly observable — this is the same underlying mechanism responsible for **mode confusion** in highly automated systems (see History of Human-Machine Systems Design, Display and Control Design Principles).
- Well-designed conceptual models are typically simpler than the underlying implementation, deliberately abstracting away internal complexity the user does not need in order to operate the system successfully.

### Direct Manipulation and Interaction Paradigms

Ben Shneiderman's concept of **direct manipulation** describes interfaces where users act on visible objects through physical, reversible, incremental actions with immediately visible results (e.g., dragging a file icon), replacing command-language interaction with a more perceptually and motorically grounded interaction style. This principle underlies the historical progression of interaction paradigms:

| Era | Dominant Paradigm |
| --- | --- |
| 1960s-1970s | Command-line interfaces (typed commands) |
| 1980s-1990s | WIMP (Windows, Icons, Menus, Pointer) / GUI, direct manipulation |
| 2000s-2010s | Touch and gesture-based mobile interaction |
| 2010s-Present | Voice, multimodal, and conversational interfaces |
| Emerging | Mixed reality (AR/VR) and human-AI conversational/agentic interaction |

### Cognitive Walkthrough

A structured, theory-driven inspection method (complementary to heuristic evaluation) in which evaluators step through a task sequence one action at a time, at each step asking a fixed set of questions grounded in HCI learnability theory: Will the user try to achieve the right effect at this step? Will the user notice that the correct action is available? Will the user associate the correct action with the effect they are trying to achieve? If the user performs the correct action, will they see progress toward their goal? This method is specifically oriented toward evaluating **learnability for first-time or infrequent users**, complementing GOMS/KLM's focus on expert routine performance.

### Distributed Cognition

**Distributed cognition** (Edwin Hutchins) extends the unit of cognitive analysis beyond the individual user's head to include the tools, artifacts, displays, and other people involved in a task — cognition is understood as a process distributed across a system of humans and artifacts rather than occurring solely inside one person. This perspective is closely aligned with, and historically influential on, the **Joint Cognitive Systems** concept in Cognitive Systems Engineering (see History of Human-Machine Systems Design), reinforcing that complex work systems should be analyzed and designed at the level of the whole human-artifact ensemble.

### Relevance to Automation and Interface Design

HCI's foundational models provide the mechanistic explanations underlying automation interface concerns addressed elsewhere in this chapter:

- **Mode confusion** is directly explainable as a mismatch between the operator's mental model of the automation's state and its actual internal state — a Gulf of Evaluation failure in Norman's terms, arising when feedback about mode changes is insufficiently salient.
- **GOMS/KLM-style analysis** can be applied to compare candidate automated-system interfaces on routine supervisory tasks (e.g., acknowledging an alert, adjusting a setpoint) before costly implementation and field testing.
- **Distributed cognition** motivates evaluating an automated decision-support tool not as an isolated component but as part of the full human-artifact ensemble, consistent with the Joint Cognitive System framing that automation redistributes rather than eliminates cognitive work.
- **Affordances and signifiers** are directly relevant to autonomous and semi-autonomous system design, where the interface must clearly signal the current division of control authority between human and machine (see Levels of Automation) so operators can correctly anticipate what actions are available and what the system will do next.

### Related Topics / Next Steps

- GOMS and Keystroke-Level Model in depth, with worked examples
- Norman's Gulfs of Execution/Evaluation applied to automation mode displays
- Distributed cognition and Joint Cognitive Systems
- Cognitive walkthrough vs. heuristic evaluation as complementary inspection methods
- Direct manipulation principles in modern touch and gesture interfaces
- Mental models and trust calibration in human-AI interaction