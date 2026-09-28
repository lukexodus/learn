## Human Reliability Analysis Methods


### Overview

Human Reliability Analysis (HRA) is the discipline of qualitatively and quantitatively assessing the probability that a human will fail to correctly perform a required task within a system, typically to feed into Probabilistic Risk Assessment (PRA) or Probabilistic Safety Assessment (PSA) for high-consequence industries such as nuclear power, aviation, chemical processing, and increasingly, automated and human-supervisory control systems. HRA methods produce a Human Error Probability (HEP) for defined tasks, which quantifies the likelihood of human failure events (HFEs) under specified conditions.

### Purpose and Core Concepts

HRA methods exist to answer three linked questions: what can go wrong (error identification), how likely is it (error quantification), and how can it be reduced (error reduction). Central to nearly all HRA methods is the concept of the **Human Error Probability (HEP)**, generally expressed as:

$$HEP = \frac{\text{Number of errors observed or predicted}}{\text{Number of opportunities for error}}$$

Most HRA methods also employ **Performance Shaping Factors (PSFs)**: contextual variables that increase or decrease the baseline HEP for a given task, such as time pressure, stress, procedure quality, training adequacy, human-machine interface design, and fatigue.

```mermaid
graph TD
    A[Task Analysis] --> B[Human Error Identification]
    B --> C[Human Error Quantification]
    C --> D[Apply Performance Shaping Factors]
    D --> E[Human Error Probability HEP]
    E --> F[Integrate into PRA/PSA Fault/Event Trees]
    F --> G[Error Reduction Recommendations]
```

### First-Generation HRA Methods

First-generation methods treat human performance analogously to hardware component reliability, applying fixed or PSF-adjusted probabilities to discrete task steps, generally without deep modeling of cognitive context.

**THERP (Technique for Human Error Rate Prediction)**

Developed by Swain and Guttmann for the U.S. Nuclear Regulatory Commission, THERP is the most widely known and historically foundational HRA method.

- **Key Points**:
  - Decomposes a task into a sequence of discrete sub-tasks represented in an HRA event tree
  - Assigns each sub-task a nominal HEP drawn from extensive tabulated data (primarily the THERP handbook, NUREG/CR-1278)
  - Nominal HEPs are then modified by PSFs (stress level, procedure quality, dependence between tasks) to produce a context-adjusted HEP
  - Explicitly models **dependence** between sequential human actions (zero, low, moderate, high, complete dependence), recognizing that failure on one step can increase failure probability on a related subsequent step
  - **Limitation**: Relies on a static, decomposition-based view of tasks, works best for well-proceduralized rule-based tasks, and is less suited to modeling knowledge-based, novel problem-solving errors

**HEART (Human Error Assessment and Reduction Technique)**

Developed by Williams, HEART is a simpler, more rapidly applicable method than THERP.

- **Key Points**:
  - Classifies tasks into one of several Generic Task Types (GTTs), each with an associated nominal error probability (e.g., "totally unfamiliar task performed at speed" carries a very high nominal HEP)
  - Applies Error Producing Conditions (EPCs), each with a maximum multiplying effect, weighted by an assessed proportion of effect (APOE) between 0 and 1
  - Final HEP formula:

$$HEP = GTT_{nominal} \times \prod_{i} \left[ (EPC_i - 1) \times APOE_i + 1 \right]$$

- Widely used outside nuclear power (e.g., rail, offshore, healthcare) due to its speed and lower data requirements
- **Limitation**: Heavily reliant on assessor judgment for selecting GTTs, EPCs, and APOE values, introducing analyst-to-analyst variability

**SLIM (Success Likelihood Index Method)**

SLIM derives HEPs through expert elicitation, having assessors rate tasks against a defined set of PSFs on numerical scales, then calibrating the resulting Success Likelihood Index (SLI) against known HEPs using a logarithmic transformation.

- **Key Points**:
  - Relies heavily on structured expert judgment rather than tabulated historical data
  - Flexible across domains where empirical HEP data is sparse
  - **Limitation**: Quality of output strongly depends on the expertise and calibration of the elicitation panel

### Second-Generation HRA Methods

Second-generation methods emerged to address first-generation limitations, particularly the weak treatment of cognitive processes, error mechanisms, and context-dependent behavior, aligning more closely with cognitive models such as Rasmussen's Skill-Rule-Knowledge framework and Reason's error taxonomy.

**CREAM (Cognitive Reliability and Error Analysis Method)**

Developed by Erik Hollnagel, CREAM explicitly links error quantification to underlying cognitive failure mechanisms rather than treating error probability as a black box.

- **Key Points**:
  - Uses Common Performance Conditions (CPCs) — analogous to PSFs — to determine a Control Mode, describing how much cognitive control the operator has over the situation:
    - **Scrambled control**: Chaotic, largely random performance
    - **Opportunistic control**: Reactive, minimal planning
    - **Tactical control**: Planning based on known procedures/rules
    - **Strategic control**: Full situational awareness, long-term planning
  - The Control Mode determines a probability range for action failure, providing both a qualitative (why) and quantitative (how likely) output
  - Supports both a basic (screening) and extended (detailed, retrospective/prospective) mode of analysis
  - Strongly aligned with rule-based and knowledge-based mistake analysis, rather than only skill-based slips/lapses

**ATHEANA (A Technique for Human Event Analysis)**

Developed for the NRC as a response to the recognition that first-generation methods systematically underestimated risk from unusual, context-driven human failure events not captured by standard procedural task decomposition.

- **Key Points**:
  - Focuses heavily on identifying **Error-Forcing Contexts (EFCs)**: combinations of plant conditions, PSFs, and inadequate procedures/training that can lead operators to depart significantly from expected behavior, sometimes appearing "irrational" from a purely procedural viewpoint
  - Explicitly incorporates a deeper cognitive model of operator behavior, closely referencing Rasmussen's SRK framework and Reason's error taxonomy
  - Requires substantial multidisciplinary effort (human factors specialists, operations personnel, PRA analysts) and is resource-intensive relative to first-generation methods

### Comparative Table

| Method | Generation | Core Mechanism | Data Source | Best Suited For |
| --- | --- | --- | --- | --- |
| THERP | First | Task decomposition + HRA event tree | Tabulated historical data (NUREG/CR-1278) | Well-proceduralized nuclear/process tasks |
| HEART | First | Generic Task Types × Error Producing Conditions | Tabulated GTT/EPC values | Rapid assessments across varied industries |
| SLIM | First | Expert-elicited PSF ratings, calibrated | Structured expert judgment | Domains lacking empirical HEP data |
| CREAM | Second | Common Performance Conditions → Control Mode | Cognitive model + CPC scoring | Context-driven rule/knowledge-based errors |
| ATHEANA | Second | Error-Forcing Context identification | Multidisciplinary qualitative + quantitative analysis | Rare, high-consequence, context-driven events |

### Integration with PRA/PSA

HRA-derived HEPs are inserted as basic events into fault trees and event trees within a broader Probabilistic Risk Assessment, alongside hardware and software failure probabilities. A Human Failure Event (HFE) node in a fault tree carries the quantified HEP as its failure probability, allowing human contributions to total system risk to be combined mathematically with equipment failure rates.

```mermaid
graph TD
    subgraph PRA Fault Tree
    TOP[System Failure] --> OR1{OR Gate}
    OR1 --> HW[Hardware Failure<br/>P = 1e-4]
    OR1 --> HFE[Human Failure Event<br/>HEP from HRA method]
    end
    HRA[HRA Method: THERP/HEART/CREAM] --> HFE
```

### Application to Automation and the Human Side of Automation

As systems shift toward higher levels of automation, HRA methodology faces new challenges beyond its traditional nuclear-plant origins:

- Traditional HRA methods were developed for manual and procedural tasks; supervisory control of automated systems introduces new error modes such as automation complacency, skill degradation from disuse, and mode confusion, which are not well captured by GTTs or CPCs designed for direct manual control
- CREAM's Control Mode concept is particularly relevant to automated supervisory roles, since low-workload monitoring tasks can push operators toward "scrambled" or "opportunistic" control during rare high-demand events, precisely when strategic control is most needed
- ATHEANA's Error-Forcing Context concept has been extended in some analyses to model "automation surprises," where the operator's mental model of automation behavior diverges from actual automation logic, a context not created by procedural violation but by design-induced misunderstanding [Inference: this extension is discussed in academic human factors literature but is not a standardized, universally adopted sub-method]
- Newer research applies dynamic and simulation-based HRA (e.g., dynamic PRA with human performance simulation) to better capture time-dependent, adaptive operator behavior in highly automated control rooms, though these remain less mature and less standardized than THERP/HEART/CREAM

### Worked Example: Applying HEART to an Automated Line Task

A technician must manually override an automated safety interlock during a rare, high-pressure fault recovery procedure.

- **Generic Task Type**: "Restore or shift a system to original or new state following procedures, with some checking" → nominal HEP ≈ 0.003 (illustrative value; actual GTT tables specify exact figures)
- **Error Producing Conditions applied**: Time pressure (moderate APOE), unfamiliarity due to rare occurrence (high APOE), poor HMI feedback on interlock state (moderate APOE)
- **Result**: The compounded HEP is substantially higher than the nominal value, flagging this task as a priority for redesign (e.g., adding explicit interlock-state confirmation on the HMI, providing simulator-based refresher training for rare fault scenarios)

### Related Topics

- Human error taxonomies of slips, lapses, and mistakes (basis for HRA error classification)
- Skill-Rule-Knowledge framework and Control Modes in CREAM
- Probabilistic Risk Assessment (PRA) and fault tree/event tree analysis
- Performance Shaping Factors and their measurement in workplace ergonomics
- Automation complacency and out-of-the-loop performance decrement
- Simulator-based human performance data collection for HRA validation
- Dynamic and simulation-based HRA for highly automated control environments