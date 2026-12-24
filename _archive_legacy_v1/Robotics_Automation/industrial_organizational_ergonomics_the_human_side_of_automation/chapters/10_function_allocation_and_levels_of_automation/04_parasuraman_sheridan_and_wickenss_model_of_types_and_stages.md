## Parasuraman, Sheridan, and Wickens's Model of Types and Stages

### Origin and Purpose

**Key Points**

- The model was published in a 2000 paper by Raja Parasuraman, Thomas Sheridan, and Christopher Wickens, titled *A Model for Types and Levels of Human Interaction with Automation*, directly building on the earlier **Sheridan-Verplank ten-level scale** (1978).
- The core contribution of the model is to resolve a structural limitation of the Sheridan-Verplank scale: rather than assigning a single overall automation level to an entire task or system, the model decomposes human information processing into four sequential functional stages and allows the level of automation to be independently specified **for each stage**.
- This directly addresses the earlier scale's conflation of decision authority and information handling into one continuum, and provides a framework capable of representing systems that are highly automated in some respects (e.g., data gathering) while remaining minimally automated in others (e.g., final decision authority).

### The Four Stages

The model maps automation onto a four-stage human information-processing model:

1. **Information Acquisition** — sensing, scanning, and registering raw data from the environment (analogous to human sensory and attentional processes).
2. **Information Analysis** — cognitive processing of acquired information: integration, inference, prediction, and pattern recognition (analogous to human working memory and cognitive processing).
3. **Decision and Action Selection** — the selection of a response or course of action from among alternatives (analogous to human decision-making).
4. **Action Implementation** — the execution of the selected response (analogous to human motor response/action execution).

```mermaid
flowchart LR
    S1[Stage 1: Information Acquisition] --> S2[Stage 2: Information Analysis]
    S2 --> S3[Stage 3: Decision and Action Selection]
    S3 --> S4[Stage 4: Action Implementation]
```

**Key Points**

- Each of the four stages can be automated to a different degree, typically expressed using the Sheridan-Verplank ten-level scale (or a comparable graduated scale) applied independently within that stage.
- This produces a **four-dimensional automation profile** for any given system, rather than a single scalar automation level — two systems with the same "overall" level of automation under a coarser scale can have substantially different profiles across the four stages, with correspondingly different human factors implications.

### Worked Example: Automation Profiles Across Systems

| System | Stage 1: Acquisition | Stage 2: Analysis | Stage 3: Decision Selection | Stage 4: Implementation |
| --- | --- | --- | --- | --- |
| Basic radar display | High (automated detection/display) | Low (human interprets) | Low (human decides) | Low (human acts) |
| Clinical decision support system | High (automated data aggregation) | High (automated risk scoring) | Low (clinician decides) | Low (clinician/nurse acts) |
| Autopilot in cruise flight | High | High | High (within programmed parameters) | High (automated control surfaces) |
| Collaborative robot (cobot) assembly cell | High (sensors) | Moderate (path/force planning) | Low–Moderate (human directs task sequence) | High (robot executes physical motion) |

**Key Points**

- The clinical decision support system example illustrates a deliberately **augmentation-paradigm** profile: Stages 1–2 are heavily automated (data gathering and risk analysis), but Stage 3 (the actual treatment decision) is retained by the human clinician — a profile the coarser Sheridan-Verplank single-level scale cannot represent as precisely.
- The cruise-flight autopilot example illustrates a **high-automation** profile across all four stages, consistent with the aviation "ironies of automation" concern: high automation of Stage 3–4 during normal operation leaves the pilot in a monitoring role that must nonetheless be ready to resume Stage 3–4 control during abnormal events.

### Types of Automation (the "Types" Half of the Model)

**Key Points**

- Beyond the four-stage decomposition, Parasuraman, Sheridan, and Wickens's framework is explicitly concerned with characterizing automation **type** as well as level — that is, which of the four stages is automated matters as much as how much automation is applied.
- The model implies that automation of the earlier stages (acquisition, analysis) is generally lower-consequence and more readily acceptable to human operators, because it supports rather than replaces human judgment, whereas automation of the later stages (decision selection, action implementation) more directly displaces human control authority and carries correspondingly greater human factors and accountability implications.
- This stage-differentiated view underlies a widely cited design heuristic in the subsequent human factors literature: automate the earlier stages liberally to reduce human workload and support situational awareness, while applying automation more cautiously to the later stages — particularly the decision-selection stage — in high-consequence domains.

### Evaluative Criteria Proposed Alongside the Model

**Key Points**

- Parasuraman, Sheridan, and Wickens proposed that the appropriate level of automation for any given stage should be determined by evaluating the automation's effect on several human performance criteria, most prominently:
  - **Mental workload** — whether automation reduces workload to an appropriate level without inducing underload/vigilance decrement or overload.
  - **Situational awareness** — whether automation preserves the human's understanding of the system state sufficient to intervene effectively when needed.
  - **Complacency and skill retention** — whether the automation level risks fostering overreliance or degrading the human's ability to perform the function manually if required.
  - **System reliability and the cost of automation failure** — the higher the cost of an undetected automation error, the more conservative (lower) the recommended level of automation, particularly at the decision-selection stage.
- This evaluative framework represents a substantive advance over the Fitts List and even over the original Sheridan-Verplank scale, because it ties the *choice* of automation level to explicit, measurable human performance criteria rather than to capability comparison alone.

### Comparative Positioning Within the Function Allocation Literature

| Framework | Year | Core Contribution | Key Limitation Addressed |
| --- | --- | --- | --- |
| Fitts List / MABA-MABA | 1951 | Binary function-by-function capability comparison | — |
| Sheridan-Verplank LOA scale | 1978 | Graduated 10-level continuum of decision authority | Fitts List's binary, all-or-nothing allocation |
| Parasuraman-Sheridan-Wickens model | 2000 | Independent graduated levels across 4 processing stages, tied to performance criteria | Sheridan-Verplank's single overall level and conflation of authority/transparency |

### Application to Modern Automation Design

**Key Points**

- The four-stage model remains a standard analytical tool in contemporary human factors evaluation of automated and semi-automated systems — including Industry 4.0 dashboards, driver-assistance systems, and AI-based clinical decision support — because it allows a designer to explicitly and separately specify how much of the perceptual, analytical, decisional, and executional burden is retained by the human.
- [Inference] In contemporary AI-assisted systems (e.g., large-language-model-based decision aids), the model's Stage 2 (Information Analysis) is frequently the stage receiving the greatest recent increase in automation sophistication, while many high-consequence deployments deliberately retain low automation at Stage 3 (Decision Selection) for accountability and regulatory reasons — an application of the "automate early stages liberally, later stages cautiously" heuristic described above, though the specific stage-by-stage profile varies considerably by deployment context.

### Conclusion

The Parasuraman-Sheridan-Wickens model advanced function allocation theory by decomposing automation into four independently gradable processing stages and by explicitly linking the choice of automation level within each stage to measurable human performance consequences — mental workload, situational awareness, complacency, and the cost of automation failure. This stage-differentiated, criteria-linked approach remains the dominant analytical framework for characterizing and designing the human-automation interface across contemporary industrial, aviation, healthcare, and transportation systems.

**Related Topics**

- Sheridan and Verplank's levels of automation
- The Fitts List and the MABA-MABA framework
- Mental workload measurement and the vigilance decrement
- Situational awareness models (Endsley's three-level model)
- Automation complacency and trust calibration
- Adaptive and adjustable automation