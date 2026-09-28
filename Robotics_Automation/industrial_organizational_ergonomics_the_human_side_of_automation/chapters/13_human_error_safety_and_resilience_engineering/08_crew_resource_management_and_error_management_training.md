## Crew Resource Management and Error Management Training


### Overview

Crew Resource Management (CRM) is a structured training methodology aimed at improving safety by optimizing the use of all available resources, including human, informational, and equipment resources, to reduce error and manage the errors that inevitably occur. Originating in commercial aviation following investigations into accidents attributable to failures in communication, leadership, and decision-making rather than technical malfunction, CRM has since been adapted across healthcare, maritime operations, nuclear power, and other high-consequence industrial domains. Error management training extends CRM's principles specifically toward the systematic detection, containment, and recovery from human error, treating error as an inevitable feature of human performance to be managed rather than an anomaly to be eliminated.

### Historical Origins

CRM emerged in the late 1970s following a NASA workshop convened after a review of aviation accident data revealed that the majority of accidents were attributable to failures in interpersonal communication, leadership, and decision-making within the flight crew, rather than to mechanical failure or individual technical incompetence. A pivotal case frequently cited in CRM training is the 1978 United Airlines Flight 173 accident, in which a flight crew's fixation on a landing gear problem led to fuel exhaustion and a crash, despite a flight engineer's awareness of the fuel state; the accident was attributed largely to a breakdown in crew communication and assertiveness rather than to any single mechanical or individual failure. [Inference: while this case is a standard and widely cited example in CRM training literature, this synthesis of its causal narrative reflects the conventional CRM training presentation rather than a full NTSB technical account.]

```mermaid
timeline
    title Evolution of CRM Generations
    Late 1970s : Generation 1 - Cockpit Resource Management, psychological/interpersonal focus
    1980s : Generation 2 - Crew Resource Management, broadened to full crew
    1990s : Generation 3 - Integration with normal operations and error management
    2000s : Generation 4 - Threat and Error Management (TEM) framework
    2000s-present : Generation 5 - Extended to maintenance, dispatch, and other domains
```

### Core CRM Skill Domains

CRM training programs, while varying by industry, generally address a consistent set of non-technical skill domains:

- **Communication**: Clear, closed-loop communication, standardized phraseology, and active listening
- **Situational awareness**: Maintaining an accurate, shared understanding of the current state of the system and environment
- **Decision-making**: Structured approaches to gathering information, generating options, and making time-critical decisions under uncertainty
- **Leadership and followership**: Appropriate exercise of authority by leaders and appropriate assertiveness by team members, avoiding both excessive deference and unwarranted challenge
- **Workload management**: Recognizing and redistributing workload to avoid overload on any single team member during high-tempo operations
- **Teamwork and coordination**: Explicit role clarity and mutual monitoring/cross-checking among team members

**Key Points**:

- CRM does not train specific technical skills (e.g., how to fly the aircraft or operate the machine); it trains the interpersonal and cognitive skills that determine whether existing technical skills and available information are used effectively as a team
- CRM explicitly acknowledges the influence of hierarchical authority gradients, training junior team members to voice safety concerns assertively (e.g., using structured graded assertiveness techniques) and senior team members to actively solicit and welcome such input

### Graded Assertiveness and Structured Communication Tools

A widely taught CRM technique for addressing steep authority gradients is a graded assertiveness escalation model, often summarized with the mnemonic **PACE** (Probe, Alert, Challenge, Emergency) or similar variants:

1. **Probe/Question**: Ask an open question to draw attention to a potential concern ("What's our fuel state looking like?")
2. **Alert**: State the concern more directly ("I'm concerned we're getting low on fuel.")
3. **Challenge**: Assert a specific recommended action ("I think we need to declare an emergency and land now.")
4. **Emergency action**: If the concern is not addressed and safety is imminently threatened, take decisive action within one's own authority

Another widely used structured communication tool is **SBAR (Situation, Background, Assessment, Recommendation)**, developed originally in military contexts and widely adopted in healthcare CRM programs, which standardizes how team members hand off critical information to reduce ambiguity and omission.

```mermaid
graph LR
    A[Probe:<br/>ask a question] --> B[Alert:<br/>state concern directly]
    B --> C[Challenge:<br/>assert recommended action]
    C --> D[Emergency:<br/>take decisive action]
    style A fill:#e8f0fe
    style B fill:#fff4d6
    style C fill:#fde8e8
    style D fill:#f5c6c6
```

### Threat and Error Management (TEM) Framework

The Threat and Error Management framework, developed primarily through research by Robert Helmreich and colleagues at the University of Texas, represents the integration of CRM training with a formal model of how errors arise and are (or are not) managed during normal operations. TEM classifies operational hazards into three linked categories:

- **Threats**: External factors not caused by the crew/team that increase operational complexity (e.g., adverse weather, equipment malfunction, high traffic/production density, time pressure from external scheduling)
- **Errors**: Actions or inactions by the crew/team that deviate from organizational or team expectations, directly corresponding to the slip, lapse, and mistake taxonomy discussed elsewhere in this chapter
- **Undesired states**: Conditions that result from ineffectively managed threats or errors, representing a reduction in the margin of safety (e.g., an aircraft in an unstable approach configuration, a chemical process operating outside its normal parameter envelope)

```mermaid
graph LR
    T[Threats<br/>external factors] --> M1{Managed?}
    M1 -- Yes --> Safe1[No adverse effect]
    M1 -- No --> E[Error<br/>slip/lapse/mistake]
    E --> M2{Managed/<br/>Trapped?}
    M2 -- Yes --> Safe2[Error recovered]
    M2 -- No --> U[Undesired State]
    U --> M3{Managed?}
    M3 -- Yes --> Safe3[Recovered before consequence]
    M3 -- No --> ADV[Adverse Outcome]
```

**Key Points**:

- TEM treats threats and errors as normal, expected features of every operational period, not as rare anomalies; the analytical focus is on the team's capacity to detect and manage them at each stage before they cascade into an undesired state and, ultimately, an adverse outcome
- This framework operationalizes error management training: rather than training only to prevent error occurrence (which is not fully achievable), teams are trained to detect errors quickly (error detection), contain their consequences (error containment), and recover from them (error recovery)

### Error Management Training: The Three-Stage Model

Error management training, closely associated with TEM and with researchers such as Helmreich and, in a broader organizational-psychology context, Michael Frese, focuses training explicitly on three sequential capabilities:

1. **Error avoidance**: Standard technical and procedural training aimed at reducing the initial occurrence of errors (the traditional focus of most technical training programs)
2. **Error detection**: Training team members to actively monitor for and recognize both their own and others' errors as early as possible, using cross-checking, standardized callouts, and explicit verification steps
3. **Error recovery/management**: Training teams to respond effectively once an error is detected, including containing its immediate consequences and adapting the plan to prevent escalation into an undesired state or adverse outcome

**Key Points**:

- This shift explicitly acknowledges that error avoidance alone is insufficient; even highly trained, motivated personnel will make slips, lapses, and mistakes, so systems and teams must also be resilient to the errors that do occur
- This connects directly to resilience engineering's emphasis on "responding" (knowing what to do) as a cornerstone capability distinct from pure error prevention

### CRM Beyond Aviation: Adaptation to Other Domains

**Healthcare (often termed Crew Resource Management for Healthcare or TeamSTEPPS)**

- Adapted CRM principles to operating rooms, emergency departments, and intensive care units, addressing the steep hierarchical gradient historically present between physicians and other clinical staff
- Emphasizes structured handoff communication (e.g., SBAR), pre-procedure briefings analogous to aviation pre-flight briefings, and structured debriefings after critical events

**Maritime Operations (Bridge Resource Management)**

- Adapted specifically to ship bridge teams, addressing similar authority-gradient and communication-breakdown patterns identified in aviation, particularly relevant following investigations into vessel groundings and collisions attributable to breakdowns in bridge team coordination

**Industrial and Process Control Settings**

- Increasingly adapted to control room teams in nuclear power, chemical processing, and other automated process industries, where team coordination during abnormal or emergency automated-system states parallels the flight-deck scenario that originated CRM

### Application to Automation and the Human Side of Automation

CRM and error management training carry specific implications for automated and semi-automated environments:

- As automation assumes more routine task execution, CRM's situational awareness and workload management domains become increasingly focused on monitoring automation state and maintaining engagement during low-workload automated phases, directly addressing the risk of automation complacency and the out-of-the-loop performance problem
- TEM's threat category extends naturally to automation-specific threats, such as automation mode confusion, sensor degradation feeding incorrect data to automated logic, or unexpected automation behavior at the edge of its design envelope; teams must be trained to recognize these as threats requiring active management, not simply trust the automation by default
- Error detection in highly automated systems often shifts from detecting a team member's manual error to detecting a discrepancy between the automation's behavior and the operator's mental model of what the automation should be doing, a form of error detection that traditional CRM training (designed for manual-task teams) must be explicitly extended to cover
- Graded assertiveness protocols are increasingly taught for automation-related concerns specifically, training operators to challenge or override automated system behavior when their situational assessment conflicts with the automation's actions, echoing findings from accidents where excessive deference to automated systems delayed appropriate human intervention

### Worked Example: TEM Applied to an Automated Control Room Shift

A control room team supervises a highly automated chemical batch process.

- **Threat**: An upstream automated sensor begins reporting slightly erratic temperature readings (external factor, not caused by the team) due to a developing calibration fault
- **Error**: The automated control logic, receiving the erratic input, makes a series of small compensatory adjustments; the shift supervisor, following standard practice of trusting automation during routine operation, does not immediately cross-check the readings against a secondary independent sensor (a lapse, given standard procedure calls for periodic cross-checking during any sensor anomaly indication)
- **Undesired state**: The batch process temperature drifts outside its normal control band without the team's full awareness, representing a reduced margin of safety
- **Error management intervention**: A junior operator, trained in graded assertiveness, notices the discrepancy between the displayed automated confidence indicator and the physical process behavior, and uses a structured "Alert" statement to raise the concern, prompting the team to cross-check manually and catch the drift before it escalates into an adverse outcome (e.g., an off-specification batch or a safety trip)

This example illustrates error detection and recovery operating successfully despite an initial unmanaged threat and error, consistent with the TEM model's emphasis on capturing failures at any of multiple recovery points rather than requiring flawless initial performance.

### Related Topics

- Human error taxonomies of slips, lapses, and mistakes (the error category within the TEM framework)
- Safety culture and organizational accidents (just culture as a prerequisite for open error reporting within CRM)
- Resilience engineering principles of Hollnagel and Woods (error management's "responding" capability)
- Out-of-the-loop performance and automation complacency in supervisory control
- Situational awareness models (e.g., Endsley's three-level model) as a CRM skill foundation
- Structured communication protocols: SBAR, closed-loop communication, standardized briefings
- Debriefing methodologies for team-based error learning