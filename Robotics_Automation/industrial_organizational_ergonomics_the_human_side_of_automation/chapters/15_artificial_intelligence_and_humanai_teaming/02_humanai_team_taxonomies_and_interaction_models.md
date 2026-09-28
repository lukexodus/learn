## Human-AI Team Taxonomies and Interaction Models


### Overview

Human-AI team taxonomies and interaction models provide structured frameworks for classifying the distinct configurations by which humans and AI systems combine their capabilities to accomplish work. Building on the foundations of AI-augmented work systems established previously, this topic examines the specific structural patterns of human-AI teaming in greater depth: how roles are distributed, how initiative is exchanged, and how these configurations map onto established human-automation and human-robot interaction frameworks while introducing AI-specific structural variants.

### Foundational Taxonomy: Human-AI Interaction Roles

A widely used organizing framework classifies human-AI interaction according to which party initiates action and which party holds final decision authority, producing four canonical role configurations:

- **Human-in-the-loop (HITL)**: The AI system cannot complete a consequential action without explicit human authorization at a defined decision point; the human is a required, active participant in the loop
- **Human-on-the-loop (HOTL)**: The AI system acts autonomously by default, with the human positioned as a supervisory monitor who can intervene or override, but whose active participation is not required for the system to complete its action
- **Human-out-of-the-loop**: The AI system operates with no human review or override capability in the standard operational path, corresponding to full autonomy on the task-allocation spectrum introduced under AI-augmented work system foundations
- **Human-in-command**: A broader governance-level framing (distinct from the moment-to-moment HITL/HOTL distinction) describing an overall system design principle in which humans retain ultimate authority over the AI system's goals, operational boundaries, and deployment, even if individual task-level decisions occur at the HOTL or human-out-of-the-loop level

```mermaid
graph TD
    A[Human-AI Role Taxonomy] --> B[Human-in-the-Loop<br/>HITL]
    A --> C[Human-on-the-Loop<br/>HOTL]
    A --> D[Human-out-of-the-Loop]
    A --> E[Human-in-Command<br/>governance-level]
    B --> F[Required human<br/>authorization per action]
    C --> G[Default autonomous action,<br/>human can override]
    D --> H[No human review<br/>in standard path]
    E --> I[Humans retain authority over<br/>goals/boundaries, regardless<br/>of task-level configuration]
```

**Key Points**:

- HITL and HOTL are not mutually exclusive across an entire system; a single AI-augmented work system commonly operates HITL for high-consequence decisions and HOTL for lower-consequence, higher-volume decisions, reflecting a risk-proportionate design approach consistent with the general principle that oversight requirements should scale with potential consequence severity
- Human-in-command is a distinct, higher-level concept from HITL/HOTL; a system can be human-out-of-the-loop at the individual task level while still satisfying human-in-command principles at the governance level, provided humans retain meaningful authority over the system's overall goals, operational scope, and the decision to deploy or withdraw it

### Interaction Model: Sequential vs. Concurrent Human-AI Work

Extending the interaction-mode spectrum concepts introduced under human-robot interaction (coexistence, cooperation, collaboration), human-AI teaming can be classified by the temporal structure of the human-AI interaction:

- **Sequential/pipeline interaction**: The human and AI system act at distinct, non-overlapping stages of a task (e.g., the AI generates a draft output, the human subsequently reviews and edits it, with no further AI involvement during the human's editing phase)
- **Concurrent/collaborative interaction**: The human and AI system act on the shared task simultaneously or in tight, rapid iterative exchange, more closely resembling the "collaboration" end of the human-robot interaction spectrum (e.g., a conversational AI assistant providing real-time suggestions as a human writes, with the human able to accept, reject, or modify each suggestion in an ongoing exchange)

```mermaid
graph LR
    A[Sequential/Pipeline] --> B[AI generates output]
    B --> C[Human reviews/edits<br/>independently]
    D[Concurrent/Collaborative] --> E[Human acts]
    E --> F[AI responds/suggests]
    F --> E
```

**Key Points**:

- Sequential interaction more closely parallels supervisory teleoperation or sequential cooperation in robotics, with clearly delineated handoff points; concurrent interaction more closely parallels shared autonomy, with continuous, tightly coupled exchange between human and AI contributions
- The transparency and mode-awareness challenges documented for shared autonomy in robotics apply directly to concurrent human-AI interaction: when AI suggestions are woven continuously into an ongoing human task, the human may have difficulty attributing the final output cleanly to "my own work" versus "AI-influenced work," a distinct but related manifestation of the intent-inference attribution challenge discussed under shared autonomy

### Complementary vs. Substitutive Team Configurations

A further foundational distinction in human-AI teaming research separates configurations by whether the AI is intended to substitute for human capability or to complement it by addressing a genuinely distinct capability gap:

- **Substitutive configuration**: The AI performs a task that a human could otherwise perform, primarily to increase throughput, reduce cost, or reduce human workload, with the AI's output being largely interchangeable with equivalent human-generated output
- **Complementary configuration**: The AI addresses a capability gap the human does not independently possess (e.g., processing volumes of data no human could review in the available time, detecting subtle statistical patterns beyond human perceptual capability), such that the human-AI combination achieves an outcome neither could achieve alone

**Key Points**:

- Complementary configurations are generally associated with stronger overall joint-system performance gains, since the AI's contribution is additive to distinct human capability rather than merely redundant with it; substitutive configurations, while still valuable for efficiency, do not inherently improve joint decision quality and may introduce automation bias risk without a corresponding capability gain to justify it
- Many real-world AI-augmented work systems combine both elements: an AI system may substitute for some routine human sub-tasks while simultaneously complementing human capability on others (e.g., an AI drafting routine correspondence, substitutive, while also flagging statistically unusual patterns in a dataset the human would not have independently detected, complementary)

### The Fitts List Revisited for AI Teaming

The classical Fitts List tradition of function allocation (assigning tasks to "what machines do best" vs. "what humans do best"), previously referenced in the context of cobot workstation task allocation, requires meaningful adaptation for AI teaming contexts, since AI systems' comparative strengths and weaknesses differ substantially from both traditional automation and physical robotics.

| Traditional Fitts List Machine Strengths | AI-Specific Considerations |
| --- | --- |
| Speed, precision, tirelessness for repetitive tasks | Speed and scale for pattern-matching across large data volumes |
| Consistent performance under identical conditions | Performance consistency NOT guaranteed across the full input distribution (uneven reliability) |
| Reliable execution of explicitly programmed rules | Learned, often non-explicit "rules"; capable of tasks with no explicit rule set (e.g., natural language generation) |
| Traditional Fitts List Human Strengths | AI-Specific Considerations |
| Judgment under novel or ambiguous conditions | Remains a genuine human strength; AI performance on out-of-distribution or genuinely novel conditions is often poor |
| Contextual and common-sense reasoning | Remains a genuine human strength, though large language model-based AI systems increasingly exhibit partial contextual reasoning capability, an active area of ongoing capability development |
| Ethical and value-laden judgment | Remains a human strength/responsibility; AI systems lack genuine accountability and, per human-in-command principles, should not hold final authority over value-laden decisions |

**Key Points**:

- The traditional Fitts List assumption of stable, well-characterized machine capability and limitation does not transfer cleanly to AI systems, whose capability boundaries are less predictable, can shift with retraining, and are often poorly characterized even by the system's own developers, particularly for large, complex models
- This uncertainty argues for more conservative, risk-proportionate task allocation decisions (favoring HITL over HOTL, and complementary over substitutive configurations for high-consequence tasks) until an AI system's specific capability boundary has been empirically well characterized for the task in question, rather than assuming Fitts-List-style capability characterizations developed for traditional automation transfer directly

### Team Cognition and Shared Mental Models in Human-AI Teams

Drawing on team cognition research originally developed for human-only teams (and extended to human-robot teams under the trust/acceptance material earlier in this chapter), effective human-AI teaming requires the human to maintain an accurate **shared mental model** of the AI system's capabilities, limitations, current task state, and (to the extent inferable) its "reasoning."

```mermaid
graph TD
    A[Shared Mental Model Components] --> B[Task Model:<br/>what is the current<br/>task state?]
    A --> C[Capability Model:<br/>what can the AI<br/>reliably do?]
    A --> D[Limitation Model:<br/>where does AI<br/>reliability degrade?]
    A --> E[Process Model:<br/>how did the AI<br/>arrive at this output?]
    B --> F[Effective Human-AI<br/>Team Performance]
    C --> F
    D --> F
    E --> F
```

**Key Points**:

- Unlike human team members, who can communicate their own uncertainty, reasoning, and limitations through natural language and social cues, AI systems often cannot reliably self-report their own limitations, particularly regarding cases outside their training distribution, since a model has no inherent mechanism for recognizing that a given input falls outside its zone of reliable competence
- This asymmetry represents a structural challenge distinguishing human-AI team cognition from human-only team cognition: the human team member must construct and maintain the AI's "limitation model" largely through external means (documentation, experience, explicit uncertainty quantification tools) rather than through the AI voluntarily communicating it, a distinct challenge from typical human team communication dynamics

### Comparative Table: Human-AI Team Configuration Summary

| Dimension | Configuration Options | Key Design Consideration |
| --- | --- | --- |
| Decision authority | HITL / HOTL / human-out-of-the-loop | Scale oversight to consequence severity |
| Governance level | Human-in-command maintained regardless of task-level configuration | Retain authority over goals/boundaries even under high task-level autonomy |
| Temporal structure | Sequential/pipeline / concurrent/collaborative | Concurrent interaction requires stronger transparency support |
| Capability relationship | Substitutive / complementary | Complementary configurations generally yield stronger joint performance |
| Mental model support | AI cannot reliably self-report limitations | Must be externally constructed via documentation, training, uncertainty tools |

### Application to Automation and the Human Side of Automation

Human-AI team taxonomies synthesize and extend the automation and robotics interaction frameworks developed throughout this course:

- The HITL/HOTL distinction is a direct conceptual extension of the levels-of-autonomy and shared-control frameworks introduced under human-robot interaction, demonstrating that the underlying human factors question, how much decision authority the human retains and how attentively they must supervise, recurs consistently whether the automated agent is a physical robot or a cognitive AI system
- The complementary vs. substitutive distinction offers a sharper analytical lens than the general Fitts List tradition for evaluating whether an AI-augmented work system genuinely improves joint decision quality or merely reallocates existing human work, directly relevant to evaluating claimed productivity or quality benefits of proposed AI deployments
- The shared mental model challenge, and specifically the AI system's inability to reliably self-report its own limitations, extends the automation transparency and trust-calibration themes recurring throughout this course (from Rasmussen's SRK framework through HRI trust models) into a domain where the traditional mitigation, better system transparency design, faces a genuinely harder technical problem than in deterministic automation or robotics, since the underlying capability boundary is itself often poorly characterized
- The human-in-command principle directly echoes this course's broader treatment of accountability and human-centered design: regardless of how much task-level autonomy an AI system is granted, the governance-level retention of human authority over goals and deployment decisions reflects the same underlying value, emphasized from CRM through resilience engineering, that humans must remain the accountable party for consequential outcomes

### Worked Example: Configuring a Human-AI Team for Contract Review

An organization deploys an AI system to assist legal staff in reviewing commercial contracts for risk flags.

- **Role configuration selected**: HITL is applied to high-value contracts (above a defined dollar threshold) and to any contract flagged with a "high risk" indicator, requiring mandatory attorney sign-off before any AI-suggested clause change is implemented; HOTL is applied to routine, low-value, standard-template contracts, where the AI's suggested edits are applied by default with attorneys reviewing a weekly summary log rather than approving each instance individually
- **Governance framing**: Human-in-command is maintained at the organizational level: legal leadership retains authority over which contract categories are eligible for HOTL treatment, and can revoke that eligibility for any category if audit results reveal declining AI performance, regardless of how well the AI performs at the individual task level
- **Capability relationship assessed**: The deployment is evaluated as substantively complementary for one function (flagging unusual clause language patterns across thousands of historical contracts, a volume no attorney could manually cross-reference) and substitutive for another (drafting standard boilerplate language), with the complementary function judged to provide the stronger joint-performance justification for the investment
- **Shared mental model support**: Because the AI cannot reliably self-report when a contract falls outside its training distribution (e.g., an unusual international jurisdiction clause type rarely seen in training data), the organization implements an explicit uncertainty flag based on the system's confidence score, and separately trains attorneys on the specific contract categories empirically observed to produce lower AI accuracy, externally constructing the limitation model the AI cannot provide on its own

### Related Topics

- Foundations of AI-augmented work systems (task allocation spectrum and joint cognitive systems framing underlying this taxonomy)
- Trust, acceptance, and anthropomorphism of robotic coworkers (team cognition and shared mental model concepts extended from robotics)
- Shared autonomy and teleoperation (concurrent interaction and transparency parallels)
- Fitts List and function allocation theory in human-automation task design
- Explainable AI and model interpretability techniques
- Human-in-command governance principles in AI system design
- Automation bias and calibrated reliance in decision-support systems