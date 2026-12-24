## Shared Mental Models and Common Ground in Mixed Teams


### Overview

Shared mental models and common ground represent core theoretical constructs from team cognition research, adapted to describe the coordination challenges that arise in mixed teams composed of both human and AI members. While the human-AI team taxonomies previously discussed introduced shared mental models as one component of effective teaming, this topic examines the construct in greater theoretical depth, alongside the closely related but distinct concept of common ground, drawing on foundational human team cognition theory and its specific complications when one team member is an AI system rather than another human.

### Defining Shared Mental Models

A shared mental model, in classical team cognition theory (developed substantially through the work of researchers including Cannon-Bowers, Salas, and Converse in human team contexts), refers to an organized body of knowledge that is shared among team members, enabling them to form accurate expectations about the task and about each other's actions without requiring constant explicit communication. Shared mental model theory proposes that high-performing teams develop overlapping knowledge structures across several distinct content domains:

- **Task/equipment model**: Shared understanding of task requirements, procedures, and equipment/tool functioning
- **Team interaction model**: Shared understanding of roles, responsibilities, communication patterns, and information flow within the team
- **Team member model**: Shared understanding of each team member's specific knowledge, skills, preferences, and current state (e.g., workload, attention)

```mermaid
graph TD
    A[Shared Mental Model Content Domains] --> B[Task/Equipment Model]
    A --> C[Team Interaction Model]
    A --> D[Team Member Model]
    B --> E[Predicts: what needs<br/>to happen and how]
    C --> F[Predicts: who does what,<br/>how information flows]
    D --> G[Predicts: teammates'<br/>knowledge, state, likely actions]
```

**Key Points**:

- The core functional benefit of shared mental models in human teams is implicit coordination: because team members hold overlapping expectations, they can anticipate each other's needs and actions without the overhead of constant explicit verbal coordination, particularly valuable during high-tempo or high-workload periods
- Shared mental model theory was developed and validated primarily in human-only team contexts (e.g., aviation crews, military teams, surgical teams); its extension to mixed human-AI teams requires careful adaptation rather than direct, unmodified application, since the "team member model" component in particular assumes a kind of mutual, bidirectional understanding not straightforwardly available when one team member is an AI system

### Defining Common Ground

**Common ground**, a related but conceptually distinct construct originating in psycholinguistics (notably through the work of Herbert Clark) and subsequently applied extensively to team and human-computer interaction research, refers to the mutual knowledge, beliefs, and assumptions that communicating parties share and know they share, continuously updated and verified through a process termed **grounding**.

- **Key Points**:
  - Common ground differs from shared mental models in its emphasis on the mutual, verified nature of the shared knowledge: it is not sufficient for two parties to happen to hold the same belief; common ground requires that each party knows the other holds it too, typically established and maintained through explicit or implicit grounding communication (confirmations, acknowledgments, clarifying questions)
  - Grounding is an active, ongoing process rather than a static achieved state; human conversational partners continuously perform small grounding acts (a nod, a brief verbal acknowledgment, a repeated key term) to verify and maintain common ground throughout an interaction, a process largely invisible when it functions smoothly but highly consequential when it breaks down

```mermaid
graph LR
    A[Party 1 Belief] --> C{Grounding Process:<br/>confirmations,<br/>acknowledgments,<br/>clarifications}
    B[Party 2 Belief] --> C
    C --> D[Common Ground:<br/>mutually known<br/>shared understanding]
    D -.continuously updated.-> C
```

### The Grounding Problem in Human-AI Interaction

Establishing and maintaining common ground with an AI system presents challenges substantially different from human-human grounding, because most current AI systems lack the bidirectional, socially-attuned grounding behaviors humans use naturally with each other.

- **Asymmetric grounding capability**: A human can readily signal understanding, confusion, or partial agreement through natural conversational cues; most AI systems, even sophisticated conversational ones, provide limited or unreliable signals of their own genuine "understanding" (to the extent that term meaningfully applies to a statistical model), and may generate fluent, confident-sounding responses regardless of whether an accurate internal representation of the user's intent was actually achieved
- **Illusory common ground**: Because many AI systems, particularly large language model-based conversational systems, produce highly fluent and contextually appropriate-sounding output, users may perceive that common ground has been established (the AI "understood" the request) when the AI's actual internal processing did not achieve anything resembling the mutual, verified understanding that defines common ground in the human sense
- **Key Points**:
  - This illusory common ground risk is a specific, AI-relevant instantiation of the broader trust and mental-model-accuracy concerns discussed throughout this course, and is arguably more acute for AI systems than for traditional automation or robotics, because natural language fluency is a particularly strong (and not always reliable) cue that humans use to infer mutual understanding in human-human communication
  - Mitigating illusory common ground requires the AI-augmented work system to provide genuine grounding signals distinguishable from mere fluency, such as explicit confirmation of key parameters before executing a consequential action, surfacing uncertainty when relevant, or providing an explicit restatement of its interpreted understanding of an ambiguous request for the human to verify

### Adapting Shared Mental Model Theory for Mixed Teams

Given the asymmetries in AI grounding capability, researchers and practitioners have proposed adaptations to the classical shared mental model framework for mixed human-AI team contexts:

**Human-Held Model of the AI (Unidirectional)**

Because AI systems generally cannot construct a genuine "team member model" of the human in the way a human teammate would (understanding the human's evolving knowledge, fatigue state, or intent through social inference), much of the practical burden of mixed-team shared mental models falls on the human constructing an accurate model of the AI's capabilities and limitations, rather than a genuinely bidirectional shared understanding.

- **Key Points**:
  - This connects directly to the human-AI team taxonomy discussion of the AI's inability to reliably self-report its own limitations: since the AI cannot readily contribute its "half" of a mutual team-member model, the human-held model of the AI must be constructed largely through external means (training, documentation, accumulated experience, explicit system-provided uncertainty indicators) rather than through the kind of reciprocal social inference humans use with each other
  - Some AI system designs attempt to partially close this asymmetry through explicit uncertainty quantification, confidence scores, or "I don't know" response calibration, providing the human at least a partial, if imperfect, analog to the team-member-model information a human teammate would provide about their own limitations

**AI-Held Model of the Human (Limited and System-Specific)**

Some AI systems, particularly those incorporating user modeling, personalization, or context-tracking features, maintain a limited representation of the human user's preferences, prior interactions, or inferred intent, functioning as a partial, system-specific analog to a team-member model directed at the human.

- **Key Points**:
  - This AI-held model of the human is typically narrower, more brittle, and less adaptable than a human teammate's understanding of another human, and can be a source of miscoordination if the human is unaware of what the AI system does or does not "know" or "remember" about them, a distinct grounding problem in its own right (the human's mental model of what the AI's model of them contains may itself be inaccurate)

### Grounding Breakdown Patterns Specific to AI Interaction

Several recurring grounding-failure patterns have been documented or theorized in human-AI interaction research, extending general grounding theory into the AI-specific context:

- **Silent misinterpretation**: The AI system misinterprets an ambiguous instruction but produces a fluent, plausible-seeming output rather than surfacing the ambiguity, leaving the human unaware that grounding was never actually achieved (a direct instance of illusory common ground)
- **Context loss/reset**: In systems with limited or session-bounded memory, the AI's model of the ongoing interaction context can be silently lost or reset, producing responses that appear to disregard previously established common ground, without any explicit signal to the human that this loss occurred
- **Over-literal or under-literal interpretation**: The AI system fails to correctly infer implicit, unstated context that a human conversational partner would typically infer through shared background knowledge or situational awareness, a common ground failure rooted in the AI's more limited access to the kind of broad situational and cultural context humans draw upon automatically

```mermaid
graph TD
    A[Grounding Breakdown Patterns] --> B[Silent Misinterpretation]
    A --> C[Context Loss/Reset]
    A --> D[Over/Under-Literal<br/>Interpretation]
    B --> E[Fluent but incorrect<br/>output masks the failure]
    C --> F[Apparent disregard for<br/>prior established context]
    D --> G[Missing implicit/<br/>unstated shared knowledge]
```

### Design Mitigations for Common Ground and Shared Mental Model Support

- **Explicit confirmation for consequential actions**: Before executing an action with meaningful consequences, the AI system restates its interpreted understanding of the request, allowing the human an opportunity to correct a misinterpretation before it propagates into an action, directly countering the silent misinterpretation pattern
- **Persistent, visible context indicators**: Interfaces that clearly display what context or history the AI system currently retains, mitigating the context loss/reset pattern by making the AI's actual retained context state visible rather than assumed
- **Calibrated uncertainty signaling**: AI systems that surface genuine uncertainty (e.g., "I'm not confident about this because...") rather than uniformly fluent, confident-sounding output for both high- and low-reliability responses, providing the human a more accurate basis for trust calibration and reducing illusory common ground
- **Structured onboarding of the human-held AI model**: Deliberate training or documentation that helps human users build an accurate model of the specific AI system's actual capabilities, known limitation categories, and typical failure patterns, compensating for the AI's inability to communicate this about itself

### Comparative Table: Human-Human vs. Human-AI Shared Mental Models and Common Ground

| Dimension | Human-Human Teams | Human-AI Mixed Teams |
| --- | --- | --- |
| Grounding signal reliability | Rich, socially-attuned cues (tone, hesitation, body language) | Often absent or unreliable; fluency can mask lack of understanding |
| Team-member model directionality | Genuinely bidirectional | Largely unidirectional (human models the AI); AI's model of human is narrow/system-specific |
| Self-report of limitations | Humans can articulate their own uncertainty/knowledge gaps | AI systems often cannot reliably self-report limitations, especially out-of-distribution |
| Context persistence | Human memory, generally continuous within an interaction | Can be silently bounded/reset depending on system architecture |
| Risk of illusory common ground | Lower (richer mutual verification cues available) | Higher (fluency can be mistaken for genuine understanding) |

### Application to Automation and the Human Side of Automation

Shared mental models and common ground extend team cognition theory into the AI-specific context while directly connecting to recurring themes across this course:

- The illusory common ground risk is a linguistically and cognitively specific instance of the broader automation transparency and trust-calibration problem traced throughout this course, from Rasmussen's SRK framework through automation surprises in supervisory control and now into natural-language AI interaction; fluent AI output functions analogously to a confidently displayed but potentially incorrect automated system status indicator, both risking a human's premature confidence in system correctness
- The asymmetric, largely unidirectional nature of human-AI shared mental models reinforces this chapter's broader argument that AI teaming, despite superficial similarities to human-robot or human-automation interaction, introduces genuinely distinct human factors challenges rooted in AI's probabilistic, often self-opaque decision architecture, requiring adaptation rather than direct application of team cognition frameworks developed for human-only or deterministic-automation contexts
- Grounding breakdown patterns such as silent misinterpretation directly parallel the automation surprise phenomenon documented in aviation and process control automation, where a system's actions diverge from the human's expectation without a clear triggering signal, reinforcing that the underlying human factors mechanism, a gap between actual and assumed system state, recurs across the full span of automation, robotics, and AI covered in this course
- Design mitigations such as explicit confirmation and calibrated uncertainty signaling directly extend the graceful extensibility principle from resilience engineering: rather than allowing a grounding failure to propagate silently into an incorrect consequential action, these designs create an explicit checkpoint where the joint human-AI system can gracefully surface and correct a misunderstanding before it causes harm

### Worked Example: Common Ground Failure in an AI Scheduling Assistant

An AI-based scheduling assistant is tasked by a human user with rescheduling a recurring meeting.

- **Ambiguous instruction**: The user requests, "move my Tuesday meeting to next week," without specifying which of several Tuesday meetings on their calendar is intended
- **Silent misinterpretation occurs**: Rather than surfacing this ambiguity, the AI system selects the most recently created Tuesday meeting (an internal disambiguation heuristic not visible to the user) and reschedules it, producing a fluent confirmation message ("Done! I've moved your Tuesday meeting to next week") that gives no indication that ambiguity existed or that a potentially incorrect meeting was selected
- **Illusory common ground**: The user, seeing a fluent, confident confirmation, assumes correct mutual understanding was achieved and does not verify which meeting was actually moved, only discovering the error when they miss the meeting that was not, in fact, rescheduled
- **Design mitigation applied retrospectively**: The system is redesigned to explicitly restate its interpreted understanding before executing an ambiguous, consequential request ("I found two Tuesday meetings: 'Team Standup' and 'Client Review.' Which would you like to move?"), converting a silent misinterpretation risk into an explicit grounding checkpoint that surfaces the ambiguity for human resolution before any action is taken
- **Context indicator addition**: The interface is further enhanced to display a persistent summary of "what I currently understand about this request" during any multi-step scheduling interaction, directly addressing the context loss/reset risk for longer, more complex scheduling conversations

### Related Topics

- Human-AI team taxonomies and interaction models (HITL/HOTL and shared mental model foundations)
- Foundations of AI-augmented work systems (automation bias and explainability concepts underlying grounding design)
- Trust, acceptance, and anthropomorphism of robotic coworkers (team cognition concepts extended from human-robot teams)
- Crew resource management and error management training (human team communication and grounding practices as a comparison baseline)
- Explainable AI and model interpretability techniques
- Automation surprises and mode confusion in human-automation interaction
- Calibrated uncertainty quantification in AI system design