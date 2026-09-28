## Situation Awareness and Endsley's Three-Level Model

### Definition and Scope

Situation awareness (SA) is the operator's perception and understanding of the current state of a dynamic environment and its projected future evolution, sufficient to support effective decision-making and action. It is one of the most heavily applied constructs in cognitive ergonomics, particularly in aviation, air traffic control, military command, process control, and other complex, dynamic, time-pressured domains, and functions as an integrative construct that draws directly on the perception, attention, memory, and mental model processes covered as separate topics.

### Endsley's Formal Definition

Endsley's widely-adopted formal definition characterizes situation awareness as: the perception of elements in the environment within a volume of time and space, the comprehension of their meaning, and the projection of their status in the near future. This definition directly maps onto the three-level model structure below, with each clause corresponding to one level.

### The Three-Level Model

#### Level 1: Perception of Elements

**Key Points**

- The foundational level: detecting and perceiving the status, attributes, and dynamics of relevant elements in the environment
- Draws directly on the sensation, perception, and attention processes; Level 1 SA failure most commonly manifests as failing to notice or detect a relevant cue that was physically available (related to inattentional blindness and the vigilance decrement)
- Represents the majority of documented SA-related errors in applied incident analysis: failing to perceive available information is empirically the most common SA failure category, more frequent than failures at Levels 2 or 3 [Unverified: exact proportional breakdowns vary across the specific incident datasets and domains analyzed in the underlying SA error taxonomy literature]

#### Level 2: Comprehension of Meaning

**Key Points**

- Integrating perceived Level 1 elements into a holistic understanding of what they mean relative to operator goals, drawing directly on mental models and relevant long-term memory/schema to interpret raw perceived data
- Level 2 failure occurs when elements are correctly perceived but their significance or interrelationship is misunderstood — the operator has the data but not the correct interpretation
- This level is where an inaccurate or outdated mental model most directly produces SA breakdown, since comprehension is fundamentally an act of mapping perceived data onto an internal model of system behavior

#### Level 3: Projection of Future Status

**Key Points**

- Extrapolating current comprehended system state forward in time to anticipate how the situation will evolve, supporting proactive rather than merely reactive decision-making
- Considered the most cognitively demanding level, requiring accurate Levels 1 and 2 as a foundation plus a sufficiently accurate mental model of system dynamics to extrapolate correctly
- Associated with expert-novice differences: experienced operators demonstrate more accurate Level 3 projection, generally attributed to richer, more calibrated mental models built through domain experience rather than to superior raw information-processing speed

### SA as Both Product and Process

Endsley's framework distinguishes situation awareness (the state — an operator's current SA at a given moment, the product) from situation assessment (the ongoing cognitive process of acquiring and updating that awareness). This distinction matters for measurement: SA is typically measured as a snapshot state, while situation assessment refers to the continuous underlying process that produces and updates that state as the environment changes.

### Factors Influencing Situation Awareness

**Key Points**

- **Workload** — both excessive and insufficient workload can degrade SA; overload can prevent adequate perception/comprehension, while underload (as in low-engagement automated monitoring) can allow attention to disengage from relevant cues
- **System/interface design** — display clutter, poor information salience, or inconsistent automation mode indication directly impair Level 1 and Level 2 SA by making relevant information difficult to perceive or interpret correctly
- **Experience and training** — more experienced operators generally hold richer, more accurate mental models supporting faster and more accurate comprehension and projection, consistent with the memory/mental-model expertise effects discussed under skill-based performance
- **Attention allocation strategy** — effective SA requires not just attending to currently salient cues but proactively sampling low-salience but relevant information sources, a strategy that must often be deliberately trained rather than assumed to develop automatically with experience

### SA Measurement Techniques

**Example**

Three principal categories of SA measurement are used in applied ergonomics research and system evaluation:

1. **Freeze-probe techniques (e.g., SAGAT — Situation Awareness Global Assessment Technique)** — the simulation is unpredictably frozen and displays blanked, and the operator is queried on current system state (Level 1), its meaning (Level 2), and anticipated future state (Level 3); considered a rigorous, objective measure but requires simulation environments capable of freezing and can be intrusive to task flow
2. **Real-time probe techniques (e.g., SPAM — Situation Present Assessment Method)** — SA-relevant queries are posed during ongoing task performance without freezing the simulation, with response time to the query itself treated as an additional workload-sensitive metric alongside response accuracy
3. **Subjective rating techniques (e.g., SART — Situation Awareness Rating Technique)** — operators rate their own perceived SA post-task or post-scenario along dimensions such as demand, supply, and understanding; lower cost and non-intrusive but subject to the same self-insight and recall limitations affecting subjective workload measures

### Situation Awareness in Automated and Human-Machine Systems

Automation introduces SA challenges that are extensively documented in the human factors literature and directly connect to concepts covered under mental models and workload:

- **Out-of-the-loop performance decrement** — a well-documented phenomenon in which operators supervising rather than actively controlling an automated system exhibit degraded SA precisely because passive monitoring provides fewer of the active engagement cues (manual control feedback, continuous attention demands) that support SA maintenance during manual operation
- Automation mode confusion (introduced under memory and mental models) is fundamentally a Level 2 SA failure: the operator perceives system indications but misinterprets which automated mode is governing current behavior, producing incorrect comprehension despite available Level 1 data
- Effective automation interface design for SA support emphasizes maintaining operator engagement and providing continuously visible, salient indication of automation mode and reasoning, directly targeting the out-of-the-loop decrement by supporting Level 1 perception of automation state even during passive supervisory periods
- The distinction between SA measurement approaches has particular relevance in automated system evaluation: freeze-probe techniques (SAGAT) are widely used specifically to assess whether operators maintain adequate SA of automation state during supervisory monitoring, where degraded engagement might otherwise go undetected by primary task performance measures alone

### Diagram: Endsley's Three-Level Situation Awareness Model

```mermaid
flowchart TD
    A[Environment: Dynamic System State] --> B["Level 1: Perception of Elements"]
    B --> C["Level 2: Comprehension of Meaning"]
    C --> D["Level 3: Projection of Future Status"]
    D --> E[Decision-Making]
    E --> F[Action / Response Execution]
    F -.feedback loop.-> A
    G[Mental Models] -.informs.-> C
    G -.informs.-> D
    H[Workload State] -.modulates.-> B
    H -.modulates.-> C
    H -.modulates.-> D
```

### Related Topics

- Sensation, perception, and attention
- Memory systems and mental models
- Human decision-making under uncertainty
- Mental workload theory and measurement
- Automation trust, reliance, and complacency
- Human error classification and taxonomy