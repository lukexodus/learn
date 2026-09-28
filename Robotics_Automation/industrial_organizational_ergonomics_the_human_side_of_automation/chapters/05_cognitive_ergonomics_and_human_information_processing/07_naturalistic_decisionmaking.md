## Naturalistic Decision-Making

### Overview

Naturalistic decision-making (NDM) is a research paradigm that studies how experienced people actually make decisions in real-world settings characterized by time pressure, high stakes, ambiguous information, shifting conditions, and multiple stakeholders — as opposed to the artificial, context-free choice tasks used in classical decision theory. NDM emerged in the mid-1980s largely from research on firefighters, military commanders, and nurses, and it forms a core theoretical basis for how modern automation and decision-support systems should be designed to fit human cognition rather than replace it.

### Historical Context and Motivation

Classical/normative decision theory (expected utility theory, multi-attribute utility theory, Bayesian inference) assumes a decision-maker who enumerates options, assigns probabilities and utilities, and selects the option that maximizes expected value. Gary Klein and colleagues, studying urban fire ground commanders in the 1980s, found that experienced commanders rarely compared multiple options at all. This observation motivated a shift away from normative models toward descriptive models grounded in field observation, structured interviews, and cognitive task analysis.

**Key Points**

- NDM is descriptive, not prescriptive: it documents how skilled humans decide, not how they mathematically should.
- It targets "macrocognition": the messy, high-level cognitive work of real tasks (sensemaking, planning, coordinating) rather than isolated microcognitive processes studied in the lab.
- It is inherently expertise-focused — novices in the same environment often behave very differently, and NDM models generally describe expert behavior.

### The Eight Defining Features of NDM Settings (Orasanu & Connolly)

1. Ill-structured problems
2. Uncertain, dynamic environments
3. Shifting, ill-defined, or competing goals
4. Action/feedback loops (decisions unfold over multiple cycles)
5. Time stress
6. High stakes
7. Multiple players (team coordination)
8. Organizational goals and norms constraining the decision

A domain must exhibit most of these features for NDM methods to be the appropriate lens; a static, low-stakes, single-decision-maker task is better studied with classical decision analysis.

### Recognition-Primed Decision (RPD) Model

The RPD model, developed by Gary Klein, is the most cited NDM model and describes how experienced decision-makers use pattern recognition instead of concurrent option comparison.

**Core mechanism:**

1. The decision-maker perceives the situation as an instance of a **prototype** or **pattern** learned through experience.
2. Recognition brings with it four by-products simultaneously: plausible goals, relevant cues, expectancies about how the situation will unfold, and a typical course of action.
3. The decision-maker evaluates the recognized action through **mental simulation** — imagining running the action forward to check whether it will work — rather than comparing it against alternatives.
4. If the mental simulation reveals problems, the action is modified or rejected in favor of the next most typical action (a serial, "satisficing" evaluation, not a parallel comparison).

This is often summarized as "recognize, then simulate, then act" as opposed to "compare options, then choose."

**RPD has three variations depending on situation clarity:**

- **Simple match**: situation is immediately recognized; a single course of action is generated and taken.
- **Diagnose the situation**: cues are ambiguous or conflicting; the decision-maker must first do feature matching or story-building to classify the situation before a course of action is generated.
- **Evaluate the course of action**: a course of action is generated but requires deliberate mental simulation before commitment, especially when the situation is novel or stakes are high.

```mermaid
flowchart TD
    A[Situation perceived] --> B{Recognized as familiar pattern?}
    B -- Yes, clear --> C[Simple Match: retrieve typical action]
    B -- Cues ambiguous --> D[Diagnose: feature matching / story building]
    D --> C
    B -- Novel or high stakes --> E[Generate candidate action]
    E --> F[Mental simulation of action]
    F -- Works --> G[Execute action]
    F -- Fails or reveals problem --> H[Modify or reject action]
    H --> E
    C --> F
```

### Sensemaking

Sensemaking, associated with Karl Weick and elaborated within NDM by Gary Klein, David Klinger, and others, describes the ongoing process of constructing and revising a plausible understanding ("frame") of an ambiguous or evolving situation, rather than treating perception as a one-time input step preceding decision.

**The Data/Frame model of sensemaking:**

- Data cues activate a **frame** (an explanatory structure, story, or schema) drawn from experience.
- The frame determines which further data are noticed, sought, or ignored — frames actively filter perception, not just passively fit incoming data.
- When data conflict with the active frame, the operator must **reframe**: either question data validity, elaborate the frame, or replace the frame entirely.
- Reframing is effortful and often delayed, which is a major source of real-world error — operators cling to an outdated frame despite disconfirming evidence (a phenomenon closely related to confirmation bias and "cognitive fixation" documented in aviation and control-room incident analyses).

### The Cognitive Task Analysis (CTA) Toolkit

Because NDM is grounded in field study rather than laboratory manipulation, it has produced a distinctive family of qualitative research methods for extracting expert knowledge, collectively called Cognitive Task Analysis:

- **Critical Decision Method (CDM)**: A structured retrospective interview technique in which an expert recounts a specific, memorable, non-routine incident; the interviewer sweeps back through the timeline multiple times, probing at each decision point for cues noticed, information available, expectations held, and why the chosen action was selected over alternatives.
- **PreMortem/Concept mapping**: Used to externalize the tacit knowledge structures experts hold about a domain.
- **Knowledge Audits**: Structured probes targeting specific categories of expertise (e.g., "Can you give an example of noticing something that others miss?").
- **Simulation interviews / Think-aloud protocols**: Experts narrate their reasoning while performing or replaying a task.

**Example: applying CDM to an automation-related incident**

An investigator studying an automation surprise event (e.g., a pilot or plant operator confused by an autopilot/controller mode change) would use CDM to reconstruct:

- The cue that first indicated something was wrong (often subtle, e.g., an unexpected annunciator change).
- The frame the operator held at that moment (e.g., "the system is still in altitude-hold mode").
- The point at which the operator recognized the frame was wrong, and what triggered the reframe.
- What information, if displayed differently, would have triggered correct recognition sooner.

This maps directly onto **mode confusion**, a well-documented class of human-automation interaction failure in which the operator's mental model of the automation's active mode diverges from its actual state.

### NDM and Automation Design: Why This Matters for the Human Side of Automation

Classical automation design philosophy often assumes decision-makers should be handed complete, quantified option sets (decision-support systems built as expected-utility calculators). NDM research shows this frequently mismatches how skilled operators actually think, leading to several well-documented design pathologies:

- **Decision aids that force explicit multi-attribute comparison** can slow experts down and degrade performance relative to unaided recognition-based judgment, because they interrupt pattern-matching with an unfamiliar analytic mode.
- **Automation that removes the operator from the OODA-style perception loop** (see also Situation Awareness, a closely related construct developed by Mica Endsley) degrades the cue exposure needed to build and maintain accurate frames, producing the well-known **out-of-the-loop performance problem**: when automation fails or hands control back, the human's situation model is stale and reframing takes dangerous amounts of time.
- **Support systems designed around RPD** instead aim to (a) accelerate pattern recognition by surfacing the most diagnostic cues prominently, (b) support mental simulation by showing likely trajectories/consequences rather than raw option sets, and (c) preserve the operator's engagement in ongoing sensemaking rather than substituting a black-box recommendation.

**Design implication example**: A civic-sector emergency dispatch or disaster-response system informed by NDM would prioritize a timeline/cue-highlighting interface that helps a dispatcher recognize situation type quickly (consistent with RPD's simple-match and diagnose variations), rather than a decision-tree wizard that forces explicit weighting of response options — the latter fits novices poorly onto expert cognition and adds latency exactly when time stress is highest.

### Relationship to Other NDM Models

NDM is a family of related models, not a single theory. Others frequently taught alongside RPD:

| Model | Focus | Key Contributor |
| --- | --- | --- |
| Recognition-Primed Decision (RPD) | Individual expert decision cycles | Gary Klein |
| Data/Frame Sensemaking | Situation understanding and reframing | Klein, Klinger, Moon |
| Image Theory | How goals/values screen out incompatible options | Lee Roy Beach |
| Explanation-Based Decision Making | Story construction in jury-style reasoning | Pennington & Hastie |
| Argument-Driven Action | Justification-based choice under scrutiny/accountability | Lipshitz |

[Inference] The relative influence of these subordinate models varies by application domain; RPD and Data/Frame Sensemaking are the two most consistently cited in human factors and automation-design literature specifically.

### Critiques and Limitations

- NDM findings are drawn largely from expert populations in specific high-stakes domains (firefighting, military command, critical care nursing); generalization to low-expertise or low-stakes contexts is limited by design.
- The qualitative, interview-based methodology (especially CDM) is difficult to validate against ground truth and is subject to retrospective reporting bias — experts reconstructing a memory of a decision may not accurately report the cognitive process as it occurred in the moment.
- RPD as a descriptive model does not by itself prescribe how to train novices toward expert-like recognition, though it has motivated **Scenario-Based Training** and **Shadow-Box exercises** as derived training methods.

### Related Topics / Next Steps

- Situation Awareness (Endsley's three-level model) and its relationship to sensemaking
- Cognitive Task Analysis methods in depth (Critical Decision Method protocol design)
- Automation surprises and mode confusion in human-automation interaction
- Out-of-the-loop performance problem and vigilance decrement
- Levels of automation and human-centered automation design (Sheridan-Verplank taxonomy)
- Team sensemaking and shared mental models in multi-operator control rooms