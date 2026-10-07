## Evaluating trust and usability through simulated scenarios


### Conceptual Foundations

Evaluating trust and usability through simulated scenarios is the methodology of using controlled, repeatable virtual environments — rather than costly and safety-constrained physical robot deployments — to measure how humans perceive, rely on, and effectively operate alongside a robot. Trust and usability are distinct but interlinked constructs: **usability** concerns whether a human can operate or work alongside the system effectively and efficiently (task success, error rate, time-to-completion, cognitive load), while **trust** concerns the human's *willingness to rely on* the robot's decisions or actions, particularly under uncertainty — and critically, trust can be poorly calibrated in either direction: **under-trust** (unwarranted disuse of a capable system) and **over-trust/over-reliance** (unwarranted dependence on a system that fails) are both documented failure modes with safety implications, especially in collaborative or advisory robot contexts.

Simulation is the dominant methodology for this evaluation for three converging reasons: it allows repeatable exposure to identical scenario conditions across participants (a controlled-experiment requirement difficult to guarantee with physical hardware), it allows safe staging of failure and near-failure events that would be unsafe or destructive to script on real hardware, and it substantially lowers the cost and logistical barrier of running human-subjects studies at scale. A recent scoping review of trust and cultural dimensions in HRI research found that, among studies meeting rigorous inclusion criteria, none involved direct interaction with physical robots — all instead used virtual reality environments to simulate HRI scenarios, reflecting simulation's practical dominance as the experimental medium for this class of research.

### Trust Measurement Instruments

Trust evaluation in simulated HRI scenarios typically combines standardized self-report instruments with behavioral and physiological measures:

- **Standardized trust questionnaires** — Likert-scale instruments (commonly 5- or 7-point Strongly-Disagree-to-Strongly-Agree scales) administered after or during a simulated interaction. Domain-specific variants exist, such as instruments purpose-built for industrial human-robot collaboration contexts, which include reverse-scored (negatively worded) items to control for acquiescence bias — participants rate agreement with statements, and negatively worded items are reverse-scored prior to analysis so that all items contribute in a consistent trust-positive direction to the aggregate score.
- **Multidimensional trust models** — rather than treating trust as a single scalar, contemporary research increasingly separates trust into components such as competence-based trust (confidence in the robot's capability) and relational/social trust dimensions, reflecting that people's willingness to rely on a robot is shaped by more than perceived accuracy alone.
- **Repeated-interaction and longitudinal designs** — because trust is known to shift over the course of continued interaction (including recovery or erosion after observed robot errors), studies frequently evaluate trust across multiple sessions or repeated exposures within a simulated scenario rather than from a single post-hoc questionnaire.
- **Reliability caveats on trust instruments themselves** — the reliability and validity of specific "off-the-shelf" trust questionnaires has itself been an object of critical HRI research; researchers examining this have cautioned that not all widely adopted trust measures perform equivalently across contexts, and instrument selection should be treated as a methodological decision requiring justification rather than a default choice.

### Usability Measurement in Simulated Scenarios

Usability evaluation within simulated human-robot scenarios draws on standard HCI methodology adapted to the robotics context:

- **Task performance metrics** — completion rate, time-to-completion, error rate, number of required interventions or corrections.
- **Cognitive/physiological load indicators** — physiological signals (e.g., heart-rate variability, galvanic skin response) are sometimes collected alongside self-report to disentangle genuine stress/workload responses from subjective interface impressions, particularly in high-stakes simulated event scenarios.
- **Event-specific reaction ratings** — for scenario-based evaluations involving discrete "test events" (e.g., a sudden robot stop, an unexpected obstacle, a system fault), participants are commonly asked to rate statements such as whether the situation was dangerous, whether the event was surprising, whether they detected the potential issue before it affected outcomes, and whether the interface gave them useful information to anticipate the event — this per-event rating pattern isolates the interface's contribution to situational awareness from the raw difficulty of the simulated event itself.
- **Pre/post health and side-effect screening** — in VR-based simulated scenarios specifically, simulator sickness is a confound that must be controlled for, since VR systems can induce motion sickness and related side effects that bias both physiological readings and subjective ratings; standardized simulator-sickness questionnaires are administered before and after the simulated session to detect and control for this bias.

### Simulated Scenario Design Patterns

Trust/usability evaluation scenarios in simulation are typically structured around one or more of the following design patterns:

1. **Baseline competence scenarios** — the robot performs reliably across a range of situations, establishing a trust baseline before any failure is introduced.
2. **Controlled failure/error injection** — a scripted robot error, delay, or incorrect action is introduced at a known point, allowing measurement of trust *recovery* dynamics and whether/how quickly usability metrics degrade and recover.
3. **Cross-scenario comparison** — the same participant pool is exposed to structurally different HRI contexts (e.g., an assistive guide robot, a teleoperated healthcare robot, a manufacturing robot) within the same study to test whether trust and usability judgments generalize or are strongly context-dependent; comparative cross-cultural studies using this design have found participants' trust perception scores differing significantly across such scenario types, with the relevance of trust to a given task itself acting as an indicator of participants' overall trust rating.
4. **Cross-cultural replication** — identical simulated scenarios administered to participant pools across different countries/cultures to isolate cultural background as a variable shaping trust and acceptance, since findings show both trust scores and the *factors* driving them can vary meaningfully across cultural contexts.

### Evaluation Pipeline

```mermaid
flowchart TD
    A[Define Trust/Usability Constructs to Measure] --> B[Design Simulated Scenario Set]
    B --> C[Baseline Competence Scenario]
    B --> D[Controlled Failure/Error Injection Scenario]
    B --> E[Cross-Context or Cross-Cultural Scenario Variants]
    C --> F[Participant Exposure - VR or Simulated HRI Session]
    D --> F
    E --> F
    F --> G[Pre/Post Health and Simulator-Sickness Screening]
    F --> H[Standardized Trust Questionnaire]
    F --> I[Usability Task Metrics: time, errors, completions]
    F --> J[Physiological Signal Capture - optional]
    F --> K[Per-Event Reaction Ratings]
    G --> L[Data Aggregation]
    H --> L
    I --> L
    J --> L
    K --> L
    L --> M[Statistical Analysis: trust calibration, usability trends]
    M --> N[Design Recommendations for Interface / Interaction Policy]
```

### Practical Example — Structuring a Post-Scenario Trust/Usability Questionnaire

```python
# Illustrative data structure for aggregating a mixed trust/usability
# instrument administered after a simulated HRI scenario. Reflects
# common patterns: Likert trust items (with reverse-scoring), objective
# task metrics, and per-event reaction ratings.

trust_items = {
    "q1_reliable": {"score": 4, "reverse": False},
    "q2_unpredictable": {"score": 2, "reverse": True},   # reverse-scored
    "q3_competent": {"score": 5, "reverse": False},
    "q4_would_not_rely_on": {"score": 2, "reverse": True},
}

def reverse_score(raw, scale_max=5):
    return (scale_max + 1) - raw

def compute_trust_index(items):
    adjusted = [
        reverse_score(v["score"]) if v["reverse"] else v["score"]
        for v in items.values()
    ]
    return sum(adjusted) / len(adjusted)

usability_metrics = {
    "task_completion_time_s": 142.3,
    "error_count": 1,
    "intervention_count": 0,
    "perceived_workload_score": 3,  # e.g., NASA-TLX-style single item
}

event_reaction = {
    "perceived_danger": 2,
    "surprise": 4,
    "early_detection": 2,
    "interface_usefulness": 4,
}

trust_index = compute_trust_index(trust_items)
print(f"Aggregate trust index: {trust_index:.2f} / 5")
```

This pattern — separating reverse-scored trust items, objective usability metrics, and per-event reaction ratings into distinct aggregation streams — mirrors how mixed-method HRI evaluation studies structure their data before statistical analysis, keeping subjective trust, objective performance, and event-specific situational-awareness measures analytically separable.

### Ethical and Methodological Considerations

- **Deception and failure staging**: simulated failure-injection scenarios necessarily involve controlled deception (participants do not know when or how a scripted failure will occur); this raises standard human-subjects ethical review requirements around debriefing and informed consent scope.
- **Over-trust risk in evaluation design itself**: because over-reliance is a known real-world failure mode, researchers studying trust must be careful that scenario design does not itself artificially inflate or deflate perceived robot competence in ways that wouldn't generalize to real deployment conditions.
- **Replicability**: formalized reporting recommendations have been proposed specifically for human-subjects HRI studies, reflecting a recognized field-wide need for more standardized methodology reporting so that trust/usability findings across different simulated-scenario studies can be meaningfully compared or replicated.
- **Instrument validity is not assumed**: as raised in critical trust-measurement research, adopting a "standard" questionnaire does not guarantee it validly measures the intended construct in a new scenario or population; scenario designers should treat instrument selection and, where feasible, validation against behavioral outcomes as part of the study design rather than an afterthought.

[Inference] The consistent pairing of physiological measures with self-report trust/usability instruments in recent simulated-scenario studies suggests a field-level move toward triangulating subjective trust reports against more objective psychophysiological correlates, likely motivated by known limitations of self-report alone (e.g., social-desirability bias, difficulty introspecting on rapid trust shifts during an interaction).

**Related Topics:**

- Trust calibration and over-reliance/under-reliance mitigation in autonomous system design
- VR simulator sickness confounds and control methodology (SSQ-style screening)
- Multidimensional trust models: competence-based vs. relational/social trust
- Cross-cultural HRI evaluation methodology
- Standardized reporting frameworks for human-subjects HRI research replicability
- Physiological signal integration (HRV, GSR) as objective trust/workload correlates