## IEA Domains of Physical, Cognitive, and Organizational Ergonomics


### Overview

The **International Ergonomics Association (IEA)** formally decomposes the discipline of ergonomics/human factors into three domains of specialization: **physical**, **cognitive**, and **organizational** ergonomics. This tripartite structure, first articulated in the IEA's official discipline definition, is the most widely referenced taxonomy in the field for classifying research topics, professional specializations, and applied interventions. The domains are not mutually exclusive or strictly bounded; the majority of real-world human-system problems involve interaction effects across all three, and the taxonomy functions primarily as an organizing framework for analysis and practice rather than a strict partition.

### Physical Ergonomics

**Definition**: Physical ergonomics addresses human anatomical, anthropometric, physiological, and biomechanical characteristics as they relate to physical activity within a system.

**Core Subtopics**

- **Working postures**: Analysis of static and dynamic posture during task performance, including neutral joint angle maintenance and the biomechanical cost of sustained non-neutral postures.
- **Materials handling**: Manual lifting, carrying, pushing, and pulling tasks, commonly assessed using models such as the NIOSH Lifting Equation, which calculates a Recommended Weight Limit (RWL) based on load, horizontal/vertical distance, asymmetry, frequency, and coupling factors.
- **Repetitive motion / cumulative trauma**: Study of musculoskeletal disorders (MSDs) arising from repeated force application, awkward posture, and insufficient recovery time, including conditions such as carpal tunnel syndrome and tendinitis.
- **Workplace layout**: Design of workstation dimensions, reach envelopes, and clearance based on population anthropometric data.
- **Work-related musculoskeletal disorders (WMSDs)**: The umbrella category of injury/disorder that physical ergonomics interventions primarily aim to prevent.
- **Occupational safety and health**: Physical hazard identification and control as it intersects with task design.

**Key Methods and Tools**

- Anthropometric percentile tables (e.g., 5th to 95th percentile stature, reach, grip strength by population)
- Rapid Upper Limb Assessment (RULA) and Rapid Entire Body Assessment (REBA) for posture risk scoring
- Electromyography (EMG) for muscular load measurement
- NIOSH Lifting Equation for manual handling risk assessment

**Worked Example**: A warehouse redesign task requires workers to retrieve items from shelving. Physical ergonomics analysis would apply the NIOSH Lifting Equation to determine whether the lowest/highest shelf heights, given typical box weights and lift frequency, exceed the Recommended Weight Limit, and would recommend shelf height adjustments or mechanical lift-assist devices accordingly.

### Cognitive Ergonomics

**Definition**: Cognitive ergonomics is concerned with mental processes — including perception, memory, reasoning, and motor response — as they affect interactions among humans and other elements of a system.

**Core Subtopics**

- **Mental workload**: The proportion of an operator's finite cognitive capacity consumed by a task, often assessed using subjective instruments such as the NASA Task Load Index (NASA-TLX).
- **Decision-making under uncertainty**: How operators form judgments and select actions when information is incomplete, ambiguous, or time-constrained, drawing on models such as Naturalistic Decision Making (NDM) and Recognition-Primed Decision (RPD) models.
- **Human-computer interaction**: Interface design principles governing how users perceive, interpret, and act on system-presented information.
- **Human reliability and error**: Analysis of error mechanisms, commonly categorized using taxonomies such as Reason's slips/lapses/mistakes/violations framework.
- **Skilled performance and training**: How practice and experience reshape cognitive strategies, attentional allocation, and automaticity in task execution.
- **Situation awareness**: The operator's perception of elements in the environment, comprehension of their meaning, and projection of future states — formalized in Endsley's three-level model (perception, comprehension, projection).

**Key Methods and Tools**

- NASA-TLX and other subjective workload rating scales
- Signal Detection Theory for analyzing detection/discrimination performance under uncertainty
- Cognitive Task Analysis (CTA) for eliciting expert mental models and decision strategies
- Eye-tracking for measuring visual attention allocation
- Heuristic evaluation and usability testing for interface assessment

**Worked Example**: An air traffic control display redesign requires assessing whether controllers can maintain adequate situation awareness during high-traffic periods. Cognitive ergonomics analysis would apply workload measurement (NASA-TLX) during simulated high-density scenarios and evaluate whether display information density supports rapid perception and projection of aircraft trajectories, informing decisions about information layering, alerting thresholds, and automation support.

### Organizational Ergonomics (Macroergonomics)

**Definition**: Organizational ergonomics, also referred to as macroergonomics, concerns the optimization of sociotechnical systems, including their organizational structures, policies, and processes.

**Core Subtopics**

- **Communication and teamwork**: Structures and protocols governing information flow and coordination among team members, particularly in high-consequence, time-pressured environments.
- **Work design and job scheduling**: Task allocation, job rotation, and scheduling patterns, including shift work design and its relationship to fatigue and circadian disruption.
- **Participatory design**: Methods for involving end-users directly in the design process for systems, procedures, or facilities they will operate.
- **Organizational culture and safety climate**: The shared beliefs, norms, and practices within an organization that shape risk-taking behavior and safety-relevant decision-making.
- **Human resource management**: Policies (selection, training, incentive structures) considered as system-design variables affecting overall sociotechnical performance.
- **Sociotechnical systems theory**: The foundational theoretical framework underlying macroergonomics, positing that organizational performance emerges from the joint optimization of the technical system and the social system, rather than optimizing either in isolation.

**Key Methods and Tools**

- Macroergonomic Analysis and Design (MEAD) methodology
- Participatory ergonomics programs
- Organizational safety climate surveys
- Sociotechnical systems analysis frameworks

**Worked Example**: A hospital experiencing high nurse turnover and medication error rates conducts a macroergonomic analysis rather than treating each error as an isolated individual failure. The analysis examines shift scheduling patterns (fatigue exposure), communication protocols during shift handoff, incentive structures around reporting near-misses, and the broader safety climate — identifying that a punitive error-reporting culture, rather than any single interface or device, is suppressing near-miss reporting and preventing systemic risk identification.

### Interaction Among the Three Domains

**Key Points**

- The three domains frequently interact within a single intervention; treating them as fully independent typically produces incomplete or ineffective designs.
- A change in one domain can create unintended consequences in another (e.g., a physical ergonomics fix that increases cognitive workload).

A single design change often has cross-domain consequences. For example, introducing an exoskeleton to reduce physical strain in a warehouse (a physical ergonomics intervention) may introduce new cognitive demands related to learning the device's operation and monitoring its state (cognitive ergonomics), and may require revised training programs and supervisory protocols (organizational ergonomics) to be adopted safely and effectively. Comprehensive ergonomic analysis therefore typically requires cross-domain consideration even when the primary intervention is nominally located within a single domain.

### Domain Relationship Diagram

```mermaid
flowchart TD
    A[Ergonomics / Human Factors - IEA Discipline] --> B[Physical Ergonomics]
    A --> C[Cognitive Ergonomics]
    A --> D[Organizational Ergonomics - Macroergonomics]

    B --> B1[Posture and Biomechanics]
    B --> B2[Materials Handling]
    B --> B3[Workplace Layout / Anthropometry]

    C --> C1[Mental Workload]
    C --> C2[Decision-Making and Situation Awareness]
    C --> C3[Human-Computer Interaction]

    D --> D1[Work Design and Scheduling]
    D --> D2[Communication and Teamwork]
    D --> D3[Safety Culture and Sociotechnical Systems]

    B -.cross-domain interaction.-> C
    C -.cross-domain interaction.-> D
    D -.cross-domain interaction.-> B
```

### Comparative Summary Table

| Domain | Primary Unit of Analysis | Representative Method | Representative Outcome Metric |
| --- | --- | --- | --- |
| Physical | Body / biomechanics | NIOSH Lifting Equation, RULA/REBA | Musculoskeletal injury rate, joint load |
| Cognitive | Mind / information processing | NASA-TLX, Cognitive Task Analysis | Workload score, error rate, response time |
| Organizational | Sociotechnical system | MEAD, participatory design, climate surveys | Turnover rate, near-miss reporting rate, throughput |

**Related Topics**

- NIOSH Lifting Equation and manual handling risk assessment methods
- Situation awareness models (Endsley's three-level model) and measurement techniques
- Sociotechnical systems theory and macroergonomic analysis and design (MEAD)
- Mental workload measurement techniques (NASA-TLX, subjective vs. physiological methods)
- Participatory ergonomics program design
- Cross-domain design trade-offs in automation-related interventions