## Definitions of Human Factors, Ergonomics, and Human Factors Engineering


### Overview

Human Factors (HF), Ergonomics, and Human Factors Engineering (HFE) are closely related terms that are frequently used interchangeably in practice but carry distinct historical connotations, disciplinary emphases, and formal definitions depending on the professional body or region using them. Precision in these definitions matters because the term chosen often signals a discipline's methodological orientation — physiological/biomechanical versus cognitive/systems-engineering — even when the underlying goal (optimizing human-system interaction) is shared.

### Formal Definition: Ergonomics / Human Factors (IEA)

The **International Ergonomics Association (IEA)**, the global federating body for national ergonomics and human factors societies, provides the most widely cited formal definition, treating "ergonomics" and "human factors" as synonymous:

> Ergonomics (or human factors) is the scientific discipline concerned with the understanding of interactions among humans and other elements of a system, and the profession that applies theory, principles, data and methods to design in order to optimize human well-being and overall system performance.

**Key Points**

- The definition explicitly frames ergonomics/HF as both a **scientific discipline** (a body of theory and research methods) and a **profession** (an applied practice).
- The unit of analysis is the **system**, not the individual human or the individual machine in isolation. This systems-level framing is central and distinguishes HFE from adjacent fields like occupational medicine or industrial design.
- Two co-equal outcome goals are specified: **human well-being** and **system performance**. Neither goal is subordinate to the other in the formal definition, though in practice organizational priorities may weight them differently.

### The IEA Domains of Specialization

The IEA further decomposes ergonomics/human factors into three interacting domains of specialization. These domains are not mutually exclusive; most real-world HFE problems draw on more than one simultaneously.

#### Physical Ergonomics

Concerned with human anatomical, anthropometric, physiological, and biomechanical characteristics as they relate to physical activity. Core topics include:

- Working postures and posture-related musculoskeletal loading
- Materials handling (lifting, carrying, pushing, pulling)
- Repetitive motion and cumulative trauma disorders
- Workplace layout and anthropometric fit
- Occupational safety and health as related to physical workload

#### Cognitive Ergonomics

Concerned with mental processes — perception, memory, reasoning, and motor response — as they affect interactions among humans and other system elements. Core topics include:

- Mental workload and attention allocation
- Decision-making under uncertainty or time pressure
- Human-computer interaction and interface usability
- Human reliability and error mechanisms
- Skilled performance and training

#### Organizational Ergonomics (Macroergonomics)

Concerned with the optimization of sociotechnical systems, including organizational structures, policies, and processes. Core topics include:

- Communication and teamwork structures
- Work design and job scheduling (including shift work)
- Participatory design methods
- Organizational culture and safety climate
- Human resource management as it intersects with system design

### Formal Definition: Human Factors Engineering

**Human Factors Engineering (HFE)** is typically defined with a narrower, more design-and-engineering-oriented emphasis than the broader IEA definition of ergonomics/human factors as a discipline. A representative definition, consistent with usage in standards such as those from NASA, the U.S. Department of Defense (MIL-STD-1472), and the Human Factors and Engineering Design Handbook lineage, is:

> Human Factors Engineering is the application of knowledge about human capabilities and limitations to the design of systems, equipment, facilities, procedures, and environments to ensure effective, safe, and efficient human use.

**Key distinguishing characteristics of HFE relative to the broader HF/ergonomics discipline:**

- HFE is explicitly **design-and-engineering-centric**: its primary deliverable is a specification, standard, or design artifact (e.g., control panel layout, procedure, interface) rather than a general body of research findings.
- HFE is frequently embedded within **systems engineering processes**, appearing as a formal discipline alongside reliability engineering, safety engineering, and human reliability analysis in regulated industries (aerospace, nuclear, defense, medical devices).
- HFE places heavy emphasis on **quantifiable human performance data** (reaction time, error rate, anthropometric percentiles, workload indices) that can be traced into engineering requirements and verified through testing.

### Terminological Distinctions in Practice

| Term | Primary Historical Origin | Typical Connotation | Common Institutional Usage |
| --- | --- | --- | --- |
| Ergonomics | European (UK/continental) physiology and industrial medicine | Broader discipline; often emphasizes physical/biomechanical fit | CIEHF (UK), most non-US national societies, ISO standards |
| Human Factors | North American experimental/engineering psychology | Broader discipline; often emphasizes cognitive/perceptual-motor aspects | HFES (US), aviation/military psychology literature |
| Human Factors Engineering | US military/aerospace engineering tradition | Applied, design-specification-oriented subset | MIL-STD-1472, NASA-STD-3001, NUREG-0700, FDA human factors guidance |

**Note [Unverified in strict universality]:** While this table reflects dominant usage patterns, terminology is not strictly standardized across all organizations, and many bodies (including IEA-affiliated societies) use "ergonomics" and "human factors" fully interchangeably regardless of region.

### Related and Overlapping Terms

- **Engineering Psychology**: A term used primarily in academic psychology departments (particularly in the US) to describe the application of experimental psychology methods to human-machine system design. Largely overlaps with the cognitive ergonomics domain.
- **Human-Computer Interaction (HCI)**: A related but distinct field focused specifically on interaction between humans and computing systems, drawing heavily on cognitive ergonomics but also incorporating computer science, interaction design, and software engineering perspectives.
- **Usability Engineering**: A practice-oriented subset primarily concerned with software and product interface design, often considered an applied specialization within cognitive ergonomics/HCI rather than a standalone discipline.
- **Human Reliability Analysis (HRA)**: A quantitative methodology, often used in nuclear and process safety industries, for estimating the probability of human error in a defined task sequence — draws directly on HFE principles but is methodologically distinct (probabilistic risk assessment).

### Conceptual Relationship Diagram

```mermaid
flowchart TD
    A[Ergonomics / Human Factors - IEA discipline] --> B[Physical Ergonomics]
    A --> C[Cognitive Ergonomics]
    A --> D[Organizational Ergonomics / Macroergonomics]
    C --> E[Human Factors Engineering - applied design discipline]
    C --> F[Human-Computer Interaction]
    C --> G[Engineering Psychology]
    E --> H[System/Equipment Design Specifications]
    E --> I[Human Reliability Analysis]
```

### Worked Example: Applying the Definitions to a Single Scenario

Consider redesigning a hospital medication-dispensing cabinet interface:

- **Ergonomics (as overarching discipline)** frames the overall goal: optimize the interaction between nursing staff and the dispensing system to improve both patient safety (well-being, extended to the patient as a system stakeholder) and dispensing throughput (system performance).
- **Physical ergonomics** addresses the cabinet's reach envelope, drawer height, and touchscreen angle relative to nurse anthropometric data.
- **Cognitive ergonomics** addresses the touchscreen menu structure, alert design for look-alike/sound-alike medications, and the mental workload imposed during a busy shift.
- **Organizational ergonomics** addresses how the cabinet's workflow integrates with shift handoff procedures, staffing ratios, and interruption patterns on the ward.
- **Human factors engineering**, as the applied output, produces the specific verified design requirements: e.g., minimum touch-target size, alert color-coding standard, and confirmation-step sequence, validated through usability testing against a defined error-rate criterion.

This example illustrates why practitioners frequently move fluidly between these terms within a single project: they describe different levels of abstraction (guiding discipline, domain of analysis, applied engineering output) rather than mutually exclusive fields.

### Common Misconceptions

- **Misconception**: "Ergonomics" refers only to chair and desk comfort. **Correction**: Office furniture is one narrow application of physical ergonomics; the discipline spans cognitive, organizational, and physical domains across virtually any human-system interaction, including software, aviation, automation, and organizational policy.
- **Misconception**: "Human factors" and "human error" are the same concern. **Correction**: Human factors as a discipline treats "human error" as typically a symptom of system/design deficiency to be analyzed and corrected, not a terminal explanation or an indictment of the individual operator.
- **Misconception**: Human Factors Engineering is only relevant to physical hardware. **Correction**: Modern HFE, particularly in automation and software-intensive systems, applies as directly to interface logic, automated decision-support design, and procedure design as it does to physical equipment layout.

**Related Topics**

- IEA domains of specialization in greater depth (physical, cognitive, organizational ergonomics)
- Human reliability analysis methods (e.g., THERP, CREAM, HEART)
- Human-computer interaction versus cognitive ergonomics: methodological distinctions
- Systems engineering integration of human factors requirements
- Regulatory standards referencing human factors engineering (MIL-STD-1472, ISO 9241, NUREG-0700, FDA HFE guidance for medical devices)