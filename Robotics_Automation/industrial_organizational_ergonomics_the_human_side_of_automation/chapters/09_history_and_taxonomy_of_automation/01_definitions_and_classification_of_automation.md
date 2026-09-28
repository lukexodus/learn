## Definitions and Classification of Automation


### Definition and Scope

Automation refers to the application of technology to perform tasks or functions that were previously performed, in whole or in part, by human operators, with the technology executing the task according to programmed or pre-specified logic with reduced or eliminated real-time human intervention. Within the human side of automation, precise definition and classification matter because the ergonomic, cognitive, and organizational implications of automating a system differ substantially depending on which functions are automated and to what degree, not simply whether "automation" is present or absent as a binary condition.

### Core Definitional Elements

An automated system, for classification purposes, is generally characterized along several independent dimensions:

- **Function automated**: Which specific task or decision the technology performs (e.g., sensing, information processing, decision selection, or physical action execution)
- **Degree of automation**: How much of that function the technology performs versus the human, ranging from fully manual to fully autonomous
- **Consistency of automation**: Whether the degree of automation is fixed or varies (adapts) based on context, workload, or system state
- **Reversibility**: Whether the human retains the practical ability to override or resume manual control of the automated function

### The Four-Stage Information-Processing Model of Automation

A widely used classification framework decomposes human (and correspondingly, system) information processing into four sequential stages, and treats automation as separately applicable to each stage rather than as a single undifferentiated function:

1. **Information acquisition**: Sensing and initial processing of raw data from the environment (e.g., automated sensors registering a signal)
2. **Information analysis**: Cognitive processing that transforms acquired information into a meaningful, integrated understanding of the current state (e.g., automated trend detection or diagnosis)
3. **Decision and action selection**: Choosing among possible response options based on the analyzed information (e.g., an automated system selecting a recommended action)
4. **Action implementation**: Physically executing the selected action (e.g., an actuator carrying out the chosen response)

Automation can be applied independently, and to differing degrees, at each of these four stages. A system might fully automate information acquisition and analysis (stages 1-2) while leaving decision and action stages (3-4) to a human operator, a configuration classified very differently in its human factors implications than a system automating all four stages.

```mermaid
flowchart LR
    A[Stage 1: Information Acquisition] --> B[Stage 2: Information Analysis]
    B --> C[Stage 3: Decision and Action Selection]
    C --> D[Stage 4: Action Implementation]
    A -.can be automated independently.- A
    B -.can be automated independently.- B
    C -.can be automated independently.- C
    D -.can be automated independently.- D
```

### Levels of Automation

Beyond identifying which stage is automated, classification frameworks specify a **level of automation (LOA)**, representing the degree of automation applied within a given stage, typically arranged on an ordinal scale from fully manual to fully autonomous. A representative generalized ordering:

| Level (Low to High) | Description |
| --- | --- |
| Manual | Human performs the function entirely with no automated assistance |
| Decision support | System gathers and presents information, but human performs all analysis and decisions |
| Automated analysis with human decision | System analyzes and may suggest options; human selects and implements the action |
| Automated decision with human veto | System selects an action and will implement it unless the human intervenes within a set period |
| Full automation with notification | System selects and implements the action autonomously, informing the human afterward |
| Full autonomy | System performs the function with no human awareness or intervention capability |

Because level of automation can vary independently across the four information-processing stages described above, a complete classification of a given system typically specifies a level for each stage rather than a single overall score (for example: high automation at information acquisition and analysis, but low automation — human-retained — at decision selection).

### Types of Automation by Design Intent

Beyond the stage/level framework, automated systems are also classified by the temporal and adaptive character of their automation deployment:

- **Static automation**: The level of automation for a given function is fixed at design time and does not change during operation
- **Adaptive (or dynamic) automation**: The level of automation changes during operation in response to real-time conditions such as operator workload, task criticality, or system state, with control shifting between human and automated performance as conditions warrant
- **Adaptable automation**: Similar to adaptive automation, but the shift in automation level is initiated by the human operator's choice rather than by the system's own assessment of conditions

### Function Allocation as a Related but Distinct Concept

Automation classification is closely related to, but distinct from, **function allocation**, which addresses the prior question of which functions should be assigned to human versus machine performance at all, independent of the degree to which a machine-assigned function is itself automated. Classical function allocation approaches (comparative lists of tasks humans versus machines perform better) provide static, binary assignment guidance, while automation-level classification addresses the finer-grained question of how much of an already-machine-assigned function should be automated and at which processing stage.

### Example: Classifying an Automated System

**Example**

A quality-control station on a production line uses a camera system to detect surface defects.

- **Stage 1 (Acquisition)**: Fully automated — the camera captures images without human involvement
- **Stage 2 (Analysis)**: Fully automated — image-processing software flags candidate defects
- **Stage 3 (Decision)**: Partially automated — the system recommends "reject" or "accept" but a human operator makes the final accept/reject call for flagged items
- **Stage 4 (Implementation)**: Manual — the human operator physically removes rejected units from the line

This system would be classified as high automation at stages 1-2, moderate automation (decision support with human final authority) at stage 3, and manual at stage 4 — a profile distinct from, and carrying different human factors implications than, a system automating all four stages.

### Why Stage- and Level-Specific Classification Matters for Ergonomic Analysis

Treating "automation" as a single binary or scalar property obscures critical differences in human factors outcomes. Automating stages 1-2 (acquisition and analysis) while retaining stages 3-4 (decision and action) with the human generally preserves operator engagement and situational awareness, since the human continues to actively process information toward a decision. Automating stages 1-3 while retaining only stage 4 (action implementation) can instead produce a supervisory monitoring role, which carries substantially different vigilance, skill degradation, and out-of-the-loop performance risks. This distinction underlies much of the subsequent analysis of automation's cognitive and organizational effects.

[Inference] The specific point along the level-of-automation scale at which out-of-the-loop risk becomes significant is task- and context-dependent; classification frameworks describe the ordinal structure of automation degree but do not by themselves specify a universal threshold at which human factors risk sharply increases.

### Key Points

- Automation should be classified along multiple dimensions (function/stage automated, level of automation, static versus adaptive/adaptable deployment) rather than treated as a single binary condition
- The four-stage information-processing model (acquisition, analysis, decision/action selection, action implementation) allows automation to be applied independently and to differing degrees at each stage
- Level of automation frameworks specify an ordinal degree of automation within each stage, from fully manual to fully autonomous
- Automation classification is distinct from function allocation: allocation addresses which functions are assigned to human versus machine, while automation level addresses how much of an assigned function is automated

### Related Topics

- History of automation in industrial and organizational contexts
- Human-automation function allocation
- Levels of automation and adaptive automation
- Out-of-the-loop performance problem
- Situational awareness in automated systems
- Trust in automation