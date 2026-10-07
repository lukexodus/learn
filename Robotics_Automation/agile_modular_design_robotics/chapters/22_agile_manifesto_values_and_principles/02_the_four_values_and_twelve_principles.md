## The Four Values and Twelve Principles


### Overview

The Agile Manifesto is built on a compact structure: four value statements expressing relative priorities, followed by twelve principles that elaborate on how those values manifest in day-to-day practice. Together they form the complete normative content of the Manifesto itself, distinct from any specific methodology (Scrum, XP, Kanban) built to implement them. This section documents each value and principle individually, along with how each is commonly interpreted, since the two-decade history of Agile practice has produced substantial elaboration beyond the terse original text.

### The Four Core Values

Each value takes the same structural form: a preference for the left-hand item over the right-hand item, without discarding the right-hand item entirely.

$$\text{Individuals and interactions} > \text{processes and tools}$$



$$\text{Working software} > \text{comprehensive documentation}$$



$$\text{Customer collaboration} > \text{contract negotiation}$$



$$\text{Responding to change} > \text{following a plan}$$

#### Value 1: Individuals and Interactions Over Processes and Tools

**Key Points**

- This value asserts that the people doing the work and how they communicate with one another matter more to project success than the specific tools or formal processes used to coordinate that work.
- It does not argue that processes and tools are worthless — a team using well-suited tools and lightweight process still benefits — but that when a rigid process or tool mandate begins to substitute for direct human communication and judgment, project outcomes tend to suffer.
- Practical manifestations include preferring direct conversation over routing all communication through formal tickets/documents, and favoring team members' collective judgment over rigid adherence to a prescribed process when the two conflict.

#### Value 2: Working Software Over Comprehensive Documentation

- This value prioritizes a functioning, demonstrable product as the primary evidence of progress, over extensive written specifications, design documents, or status reports describing intended functionality.
- Documentation is not eliminated — the Manifesto explicitly acknowledges value on the right-hand side — but the emphasis shifts toward documentation that supports building and maintaining working software (such as concise technical notes) rather than documentation produced primarily to satisfy a process checkpoint or provide an illusion of progress in the absence of an actual working artifact.

#### Value 3: Customer Collaboration Over Contract Negotiation

- This value favors an ongoing, collaborative relationship with the customer or end user throughout the development process, over a model where requirements are fixed at the outset via a formal contract and subsequent changes are treated primarily as negotiation points.
- The underlying rationale is that customers often cannot fully specify what they need until they see early, tangible results — closer, continuous collaboration surfaces evolving or previously unstated needs earlier, when they are cheaper to address, rather than only at a formal contract-renegotiation milestone.

#### Value 4: Responding to Change Over Following a Plan

- This value prioritizes the ability to adapt to new information, changing requirements, or shifting priorities over rigid adherence to an original project plan.
- This is often the most quoted and most misunderstood value: it does not mean planning is unnecessary, but that a plan should be treated as a living, revisable tool rather than a fixed commitment that overrides new information that emerges during execution.

### The Twelve Principles

The twelve principles elaborate on how the four values translate into concrete practice. They are grouped below by theme for clarity, though the original document presents them as a single unordered list.

#### Delivery and Feedback Cadence

**Principle 1:** Highest priority is given to satisfying the customer through early and continuous delivery of valuable output.

**Principle 3:** Deliver working output frequently, with a preference for shorter timescales.

**Key Points**

- These two principles jointly establish the core Agile delivery rhythm: rather than a single large delivery at the end of a long development cycle, value is delivered incrementally and frequently, providing earlier opportunities to gather feedback and course-correct.
- **[Inference]** "Shorter timescales" is deliberately left unspecified numerically in the original text, since the appropriate cadence varies by context (a software team might deliver in days or weeks, while a hardware-involving project may have physically-bounded minimum cycle times) — this ambiguity becomes especially relevant when adapting the principle to robotics/hardware contexts, addressed later in this curriculum.

#### Adaptability to Change

**Principle 2:** Welcome changing requirements, even late in development; harness change for the customer's competitive advantage.

- This principle explicitly reframes late-arriving requirement changes as a potential advantage rather than a failure of upfront planning — a direct extension of Value 4's preference for responsiveness over rigid plan adherence.
- **[Inference]** This principle is one of the more context-dependent when applied outside pure software: in domains with high physical rework cost (e.g., a manufactured hardware component already in production), "welcoming" late changes carries a materially different cost-benefit calculation than in software, where a code change is comparatively cheap to make and redeploy.

#### People and Collaboration

**Principle 4:** Businesspeople and developers must work together daily throughout the project.

**Principle 6:** Face-to-face conversation is the most efficient and effective method of conveying information within a development team.

**Principle 11:** The best architectures, requirements, and designs emerge from self-organizing teams.

**Key Points**

- These principles collectively emphasize direct, frequent human interaction and decentralized decision-making authority as drivers of both effective communication and better technical outcomes, extending Value 1's prioritization of individuals and interactions.
- **[Inference]** Principle 6's emphasis on face-to-face conversation as most effective predates the widespread adoption of distributed/remote software teams; many Agile practitioners today interpret this principle's underlying intent (rich, synchronous, low-friction communication) as extending to high-bandwidth video communication when face-to-face is not feasible, though this is an interpretive extension rather than something stated in the original 2001 text.

#### Motivation and Sustainable Work

**Principle 5:** Build projects around motivated individuals; give them the environment and support they need, and trust them to get the job done.

**Principle 8:** Agile processes promote sustainable development; sponsors, developers, and users should be able to maintain a constant pace indefinitely.

- Principle 5 emphasizes trust-based delegation to capable, motivated team members over close managerial oversight or rigid task prescription.
- Principle 8's emphasis on sustainable pace is a direct rejection of unsustainable overtime-driven delivery patterns (sometimes associated with pre-Agile "crunch" periods common in software development at the time) in favor of a pace the team can maintain indefinitely without burnout or declining quality.

#### Technical Quality and Simplicity

**Principle 9:** Continuous attention to technical excellence and good design enhances agility.

**Principle 10:** Simplicity — the art of maximizing the amount of work not done — is essential.

**Key Points**

- Principle 9 makes an important connective claim: technical quality is not in tension with agility (a common misconception that "moving fast" means sacrificing quality) but is instead a prerequisite for sustaining it — poor technical quality accumulates friction that slows future iteration.
- Principle 10's definition of simplicity as "maximizing the amount of work not done" is a deliberately counterintuitive framing: rather than praising the volume of features or effort produced, it explicitly values identifying and avoiding unnecessary work as a core practice, aligning with Value 2's preference for working results over comprehensive (and sometimes unnecessary) output.

#### Progress Measurement and Reflection

**Principle 7:** Working software is the primary measure of progress.

**Principle 12:** At regular intervals, the team reflects on how to become more effective, then tunes and adjusts its behavior accordingly.

- Principle 7 operationalizes Value 2 into a concrete measurement criterion: progress is judged by demonstrable, functioning output rather than by proxy metrics like documentation completeness, hours logged, or percentage of a plan nominally completed.
- Principle 12 establishes a formal expectation of periodic process reflection and adaptation (commonly implemented as retrospectives in specific methodologies like Scrum), embedding continuous improvement of the team's own working process as an ongoing practice rather than a one-time setup decision.

### Mapping Principles to Values

```mermaid
flowchart TD
    V1[Value: Individuals and Interactions] --> P4[Principle 4: Daily collaboration]
    V1 --> P5[Principle 5: Motivated individuals, trust]
    V1 --> P6[Principle 6: Face-to-face conversation]
    V1 --> P11[Principle 11: Self-organizing teams]
    V2[Value: Working Software] --> P1[Principle 1: Early, continuous delivery]
    V2 --> P3[Principle 3: Frequent delivery]
    V2 --> P7[Principle 7: Working software as progress measure]
    V2 --> P10[Principle 10: Simplicity]
    V3[Value: Customer Collaboration] --> P1
    V3 --> P4
    V4[Value: Responding to Change] --> P2[Principle 2: Welcome changing requirements]
    V4 --> P12[Principle 12: Regular reflection and adjustment]
    Sustain[Cross-cutting: Sustainability and Quality] --> P8[Principle 8: Sustainable pace]
    Sustain --> P9[Principle 9: Technical excellence]
```

**[Inference]** This mapping reflects a common interpretive grouping used in Agile training and literature; the original Manifesto text does not itself formally assign each principle to a specific value, and some principles (such as Principle 1 and Principle 4, mapped to multiple values above) plausibly support more than one value simultaneously, so alternate groupings are reasonable and exist elsewhere in secondary literature.

### Summary Table: Values and Their Supporting Principles

| Value | Core Idea | Primary Supporting Principles |
| --- | --- | --- |
| Individuals and interactions over processes and tools | People and communication drive outcomes more than formal process | 4, 5, 6, 11 |
| Working software over comprehensive documentation | Functioning output is the real evidence of progress | 1, 3, 7, 10 |
| Customer collaboration over contract negotiation | Ongoing engagement surfaces true needs better than fixed contracts | 1, 4 |
| Responding to change over following a plan | Adaptability outweighs rigid plan adherence | 2, 12 |
| (Cross-cutting) | Quality and pace must be sustained to preserve agility itself | 8, 9 |

### Interpretive Caution When Applying to Non-Software Contexts

**Key Points**

- Several principles use explicitly software-specific language ("working software," "developers") that requires deliberate reinterpretation, not verbatim application, when extending these values to hardware, robotics, or other physical-product development contexts — a theme this curriculum addresses in dedicated later material on adapting Agile to robotics.
- The four values and twelve principles were never intended as a rigid checklist to be mechanically applied; they articulate an underlying philosophy from which specific practices (sprints, retrospectives, continuous integration, and their hardware-domain analogs) have subsequently been derived by various methodology communities and practitioners.

**Next Steps**

- Origins and history of the Agile Manifesto and the Snowbird meeting
- Adapting Agile values and principles to hardware and robotic development cycles
- Scrum, Kanban, and XP as concrete methodological implementations of these principles
- Retrospective (Principle 12) facilitation techniques and continuous improvement practices
- Balancing sustainable pace (Principle 8) with delivery cadence expectations (Principles 1, 3)