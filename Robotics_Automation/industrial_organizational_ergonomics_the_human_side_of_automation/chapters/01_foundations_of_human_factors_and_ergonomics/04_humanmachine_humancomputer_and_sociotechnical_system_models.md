## Human-Machine, Human-Computer, and Sociotechnical System Models


### Overview

System models in human factors and ergonomics provide formal conceptual frameworks for representing how humans, machines, computational interfaces, and organizational context jointly determine performance and safety outcomes. These models exist at increasing levels of scope: **human-machine models** describe the basic perception-decision-action loop between an operator and a physical or logical system; **human-computer models** extend this to information-processing interactions mediated by computing interfaces; and **sociotechnical system models** situate the human-machine relationship within organizational, cultural, and environmental context. Understanding this progression is foundational for analyzing automation, since automation problems typically cannot be resolved at only one level of this hierarchy.

### The Basic Human-Machine System Model

**Definition**: A human-machine system model represents the operator and the machine as coupled elements exchanging information and control action through a closed loop.

**Core Structure**

The canonical human-machine system model, often attributed to early human factors engineering formalizations (e.g., in the tradition of Sheridan, Chapanis, and later systems-engineering handbooks), consists of the following functional loop:

1. **Displays**: The machine presents information about its state to the human (visual, auditory, tactile).
2. **Perception**: The human senses and attends to the displayed information.
3. **Cognitive processing / decision-making**: The human interprets the information, forms a judgment, and selects a response.
4. **Controls**: The human acts on the machine via a control interface (levers, switches, input devices).
5. **Machine response**: The machine's internal process changes state based on the control input.
6. **Feedback**: The changed machine state is again presented via displays, closing the loop.

**Key Points**

- This model formalizes the core principle established by wartime cockpit-design research (e.g., Chapanis's landing-gear/flap control studies): system performance depends on the fidelity and compatibility of the display-control loop, not solely on operator skill.
- The model treats the human and machine as functionally symmetric information-processing elements, which enables **function allocation** analysis — the decision of which functions in the loop should be assigned to the human versus automated by the machine.

**Function Allocation: Fitts' List**

A canonical extension of the human-machine model is Paul Fitts' 1951 comparative analysis of human versus machine capabilities, often summarized as "Men Are Better At / Machines Are Better At" (MABA-MABA) lists. This framework proposes that certain functions (e.g., detecting small variations, exercising judgment in novel situations) are better suited to humans, while others (e.g., rapid/repetitive computation, applying large forces consistently) are better suited to machines.

**[Inference/Critique — noted in later HFE literature]**: The static MABA-MABA framework has been substantially critiqued in modern human factors literature for treating function allocation as a fixed, one-time division of labor rather than a dynamic, context-dependent, and often shared responsibility — a critique central to modern human-automation interaction research (e.g., adaptive automation, levels of automation frameworks).

### Human-Machine System Diagram

```mermaid
flowchart LR
    D[Machine Displays] --> P[Human Perception]
    P --> C[Human Cognition and Decision-Making]
    C --> A[Human Action via Controls]
    A --> M[Machine Process / State Change]
    M --> D
```

### Human-Computer Interaction Models

**Definition**: Human-computer interaction (HCI) models extend the basic human-machine loop to interactions specifically mediated by computational interfaces, emphasizing information representation, mental models, and interaction sequences rather than purely physical control-display coupling.

**Core Frameworks**

- **Norman's Seven Stages of Action**: Donald Norman's model decomposes user interaction with a system into seven stages across two "gulfs":
  1. Forming the goal
  2. Forming the intention
  3. Specifying the action sequence
  4. Executing the action
  5. Perceiving the system state
  6. Interpreting the system state
  7. Evaluating the outcome against the goalThis model introduces two critical diagnostic concepts:
  - **Gulf of Execution**: The gap between a user's intention and the means available in the interface to carry it out.
  - **Gulf of Evaluation**: The gap between the system's actual state and the user's ability to perceive and interpret that state from the interface.
- **Model Human Processor (MHP)**: Developed by Card, Moran, and Newell, this model represents the human as an information-processing system composed of a perceptual processor, cognitive processor, and motor processor, each with characterized processing cycle times, enabling quantitative prediction of task completion times (e.g., via the GOMS — Goals, Operators, Methods, Selection rules — modeling technique).
- **Mental Models**: A user's internal, often incomplete or inaccurate, representation of how a system works, which governs their expectations and interpretation of system behavior. Mismatches between a user's mental model and the system's actual operating logic are a major source of interaction error, particularly relevant to automated systems where internal logic may not be transparent to the operator.

**Key Points**

- HCI models shift emphasis from physical control-display compatibility (the focus of classical human-machine models) toward **information architecture, feedback timeliness, and conceptual transparency**.
- The Gulf of Execution and Gulf of Evaluation concepts are directly applicable to automation interface design: an automated system that acts without clear indication of *why* (poor evaluation feedback) or that offers no clear means for the operator to intervene (poor execution affordance) exhibits classic HCI design failures, independent of whether the underlying automation logic is technically correct.

### Human-Computer Interaction Model Diagram

```mermaid
flowchart TD
    G[User Goal] --> I[Intention Formation]
    I --> S[Action Specification]
    S --> E[Execution]
    E -->|Gulf of Execution| SYS[System / Interface]
    SYS --> PC[System State Perceived]
    PC --> IN[System State Interpreted]
    IN -->|Gulf of Evaluation| EV[Outcome Evaluation vs Goal]
    EV --> G
```

### Sociotechnical System Models

**Definition**: A sociotechnical system model represents an organization as the joint interaction of a **technical subsystem** (equipment, processes, physical layout) and a **social subsystem** (people, roles, relationships, culture), positing that overall system performance is optimized only when both subsystems are jointly and deliberately designed, rather than allowing the technical subsystem to unilaterally determine social structures.

**Historical Origin**: Sociotechnical systems theory originates from research at the Tavistock Institute of Human Relations (UK) in the 1950s, notably studies of coal-mining work reorganization following mechanization, which found that technically "optimal" work reorganization that ignored existing informal social/work-group structures produced worse morale and productivity outcomes than designs that preserved autonomous work-group structures.

**Core Principles**

- **Joint optimization**: Neither the technical subsystem nor the social subsystem should be optimized independently; the two must be co-designed.
- **Minimal critical specification**: Only specify what is essential for the task and outcome, leaving discretion to the social subsystem (workers) wherever possible, rather than over-specifying procedures.
- **Boundary management**: Systems have permeable boundaries with their external environment (regulatory, economic, social), and internal system design must account for this openness (drawing on general systems theory / open-systems thinking).
- **Variance control at source**: Deviations or problems should be identified and controlled as close as possible to the point where they originate, rather than downstream.

**Macroergonomic Extension**: Organizational ergonomics (macroergonomics) operationalizes sociotechnical systems theory for HFE practice, providing structured methodologies (e.g., Macroergonomic Analysis and Design, MEAD) for jointly analyzing and redesigning technical and social subsystems in a given organization.

### Sociotechnical System Diagram

```mermaid
flowchart TD
    subgraph ENV[External Environment: Regulatory, Economic, Social Context]
        subgraph STS[Sociotechnical System Boundary]
            T[Technical Subsystem: Equipment, Processes, Physical Layout]
            S[Social Subsystem: Roles, Relationships, Culture, Skills]
            T <-->|Joint Optimization| S
        end
    end
    ENV -.influences.-> STS
    STS -.impacts.-> ENV
```

### Comparative Summary Across the Three Model Levels

| Model Level | Scope | Primary Concern | Representative Framework |
| --- | --- | --- | --- |
| Human-Machine | Single operator, single machine/control loop | Display-control compatibility, function allocation | Fitts' List, classical control-loop model |
| Human-Computer | Operator and computational interface | Information architecture, mental models, feedback | Norman's Seven Stages, Model Human Processor, GOMS |
| Sociotechnical System | Organization, including technical and social subsystems | Joint optimization of technology and social structure | Tavistock sociotechnical theory, MEAD |

### Integration Across Model Levels: Why All Three Matter for Automation

**Key Points**

- Automation failures frequently originate at a different model level than where they are observed.
- Analyzing automation problems using only the human-machine model level (e.g., "was the alarm loud enough?") without considering the sociotechnical level (e.g., "does the organization's staffing model allow time to respond to the alarm?") produces incomplete diagnoses and ineffective fixes.

A single automation-related incident often requires analysis across all three levels simultaneously. Consider an automated manufacturing cell where an operator fails to respond to a safety-critical alert in time:

- At the **human-machine level**, the question is whether the alert display and control interface provided a perceivable, actionable signal.
- At the **human-computer level**, the question is whether the alert's meaning and required response were clearly interpretable given the operator's mental model of the automated system's logic (Gulf of Evaluation).
- At the **sociotechnical level**, the question is whether staffing levels, shift scheduling, and organizational alarm-management culture (e.g., alarm fatigue from excessive nuisance alarms, a known macroergonomic issue) created conditions under which even a well-designed alert would likely be missed or dismissed.

This layered analytic structure is a recurring theme in modern human factors treatments of automation, where incidents are rarely explained fully by an interface flaw or an organizational flaw alone, but by their interaction.

**Related Topics**

- Fitts' List and modern critiques of static function allocation (levels of automation frameworks, adaptive automation)
- Norman's Gulf of Execution and Gulf of Evaluation applied to automation interface design
- GOMS modeling and Model Human Processor for quantitative interaction prediction
- Tavistock Institute studies and the origins of sociotechnical systems theory
- Macroergonomic Analysis and Design (MEAD) methodology
- Alarm management and alarm fatigue in automated process control
- Levels of automation and human-automation function allocation frameworks