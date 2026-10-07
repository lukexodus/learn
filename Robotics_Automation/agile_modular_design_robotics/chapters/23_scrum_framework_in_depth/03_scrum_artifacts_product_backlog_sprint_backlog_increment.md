## Scrum Artifacts: Product Backlog, Sprint Backlog, Increment


### Overview

Scrum's artifacts represent work or value and are designed to maximize transparency of key information, so that everyone inspecting them has the same basis for adaptation. The Scrum Guide defines three artifacts: the Product Backlog, the Sprint Backlog, and the Increment. Each of these three artifacts is not merely a list or a deliverable in isolation — each carries an associated **commitment**, a structural element introduced to ensure the artifact provides information that enhances transparency and focus against which progress can be measured.

### The Three Artifacts and Their Commitments

**Key Points**

- For the Product Backlog, the commitment is the **Product Goal**.
- For the Sprint Backlog, the commitment is the **Sprint Goal**.
- For the Increment, the commitment is the **Definition of Done**.
- These commitments are not optional decoration: if a team is using Scrum, a commitment must be provided for each artifact, though precisely how that commitment is made transparent will vary depending on context.

```mermaid
flowchart TD
    A[Product Backlog] -->|commitment| B[Product Goal]
    C[Sprint Backlog] -->|commitment| D[Sprint Goal]
    E[Increment] -->|commitment| F[Definition of Done]
```

**[Inference]** The underlying rationale connecting artifacts and commitments follows a consistent chain: artifacts with low transparency can lead to decisions that diminish value and increase risk, since inspection without genuine transparency is misleading and wasteful; commitments improve each artifact's transparency, which in turn supports meaningful inspection, which supports adaptation, which supports the empirical process control (deciding what to do next based on what is actually learned) that Scrum is built on.

### Product Backlog

#### Definition and Purpose

**Key Points**

- The Product Backlog is an ordered, evolving list of what is needed to improve the product, and is the single source of work undertaken by the Scrum Team.
- The Product Backlog is not a fixed specification finalized upfront; it is explicitly emergent, meaning it is expected to change and be refined continuously as more is learned about the product and its market.
- Product Backlog refinement — the ongoing activity of breaking down and further defining Product Backlog items into smaller, more precise items — adds details such as description, order, and size, and occurs continuously throughout the Sprint rather than as a separate, formally scheduled Scrum event.

#### The Product Goal Commitment

- The Product Goal is the long-term objective for the Scrum Team, and the Scrum Team can be engaged to deliver only one Product Goal at a time — an objective must be fulfilled or abandoned before the next is taken on.
- Importantly, the Product Goal is described as more than a Product Vision — a vision may remain relatively vague, while the Product Goal must be specific enough to function as an actual commitment, giving the Scrum Team clear direction and helping them navigate their prioritization decisions.
- The Product Owner ensures the Scrum Team has a Product Goal, positioning this as a specific element of the Product Owner's accountability for the product's overall value and direction.

### Sprint Backlog

#### Definition and Purpose

**Key Points**

- The Sprint Backlog narrows the focus from everything the product may need down to the specific work selected for the current Sprint, and is described as a plan created by and for the Developers.
- The Sprint Backlog contains three distinct components: the Sprint Goal (why the Sprint is valuable), the set of selected Product Backlog items (what the team plans to accomplish), and an actionable plan for delivering the Increment (how the work will be done).
- The Sprint Backlog is not a fixed contract — Developers can and do adapt the plan throughout the Sprint as more is learned, while keeping the Sprint Goal itself in focus and unchanged.

**Example**

If a Product Backlog contains fifty items, a team might select five items for an upcoming Sprint specifically because they support a stated Sprint Goal such as "make checkout faster and more reliable for mobile customers" — the Developers then determine how to turn those selected items into a usable Increment, with the Sprint Goal providing the coherence that explains why this particular subset of items was chosen together rather than some other combination.

#### The Sprint Goal Commitment

**Key Points**

- The Sprint Goal is the single objective for the Sprint; although it represents a commitment by the Developers, it provides flexibility in terms of the exact work needed to achieve it, creating coherence and focus that encourages the team to work together rather than pursuing separate, disconnected initiatives.
- Without a clear Sprint Goal, it is easy for a Sprint Backlog to become a fairly random assortment of Product Backlog items that everyone knows need to get done, but without any shared sense of why that particular grouping was chosen or what it collectively adds up to.
- The Sprint Goal should not change during the Sprint — this stability is precisely why a Sprint might instead be cancelled entirely (an authority held only by the Product Owner) if the Sprint Goal becomes obsolete, rather than the Goal itself being revised mid-Sprint.

### Increment

#### Definition and Purpose

**Key Points**

- The Increment is where planned work becomes usable product — the moment a Product Backlog item meets the Definition of Done, an Increment is born.
- Each Increment is additive to all prior Increments and is thoroughly verified, ensuring that all Increments work together — a completed Increment does not exist in isolation from previously delivered work but integrates with it.
- Multiple Increments may be created within a single Sprint, and the sum of all Increments is presented at the Sprint Review, supporting empiricism by making the actual state of the product transparent to stakeholders.

#### The Definition of Done Commitment

- The Definition of Done is a formal description of the state of the Increment when it meets the quality measures required for the product — it represents the Team's commitment to quality and value, not merely a checklist of tasks completed.
- If a piece of work does not meet the Definition of Done, it cannot be released and should never be demonstrated at the Sprint Review — such work is instead returned to the Product Backlog, to be considered alongside the rest of the backlog in future Sprints.
- A frequently cited framing attributes to Taiichi Ohno (creator of the Toyota Production System) the view that the worst form of waste is undone work: energy has been expended, hours have been invested, resources have been spent, but nothing of actual value has been created — this framing underlies why the Definition of Done functions as a hard quality gate rather than an aspirational guideline.

### Comparative Summary

| Artifact | Scope | Owner/Creator | Commitment | What the Commitment Provides |
| --- | --- | --- | --- | --- |
| Product Backlog | Everything the product may need, long-term | Ordered by Product Owner | Product Goal | Long-term direction; specific enough to commit to, not just a vague vision |
| Sprint Backlog | Work selected for the current Sprint only | Created by and for the Developers | Sprint Goal | Coherence and focus for why this Sprint's selected items belong together |
| Increment | Actually completed, usable product work | Produced by the Scrum Team collectively | Definition of Done | A formal quality bar distinguishing genuinely finished work from unfinished work |

### How the Artifacts Relate to Each Other

```mermaid
flowchart LR
    A[Product Backlog<br/>ordered, evolving, all potential work] -->|Sprint Planning: select items| B[Sprint Backlog<br/>Sprint Goal + selected items + delivery plan]
    B -->|Developers build during the Sprint| C[Increment<br/>usable, Done-meeting product work]
    C -->|Sprint Review: inspect with stakeholders| A
    C -->|Undone work returns| A
```

**Key Points**

- The three artifacts represent successively narrowing and maturing views of the same underlying product effort: the Product Backlog holds everything potentially needed, the Sprint Backlog narrows this to one Sprint's committed scope and plan, and the Increment represents the actual, quality-verified output of executing that plan.
- This is explicitly not three separate or duplicated lists — each artifact serves a distinct purpose and provides a different view of product development, and conflating them (for example, treating the Sprint Backlog as merely a smaller copy of the Product Backlog rather than including its own goal and delivery plan) undermines the transparency each is designed to provide.

### Practical Risks of Neglecting the Commitments

**Key Points**

- A Scrum Team can maintain a well-organized backlog and still struggle to deliver value if the team does not understand what each artifact and its associated commitment is actually meant to accomplish — the artifacts alone, without their commitments, do not automatically produce focus or transparency.
- **[Inference]** A Sprint Backlog with a vague or absent Sprint Goal risks becoming what practitioners describe as a "random assortment" of tasks, since the coherence-providing function of the Sprint Goal is precisely what prevents this — teams adopting Scrum's artifacts without genuinely committing to defining and using the Product Goal, Sprint Goal, and Definition of Done as intended risk having the artifacts devolve into process theater rather than functioning as the transparency and focus mechanisms they are designed to be.
- Stale or poorly maintained Sprint Backlog statuses can create misleading feedback loops for a team relying on Sprint metrics, since the Sprint Backlog is meant to evolve as a living plan throughout the Sprint rather than remain a static artifact set once at Sprint Planning and left unexamined until the Sprint Review.

### Illustration: The Three Artifacts and Their Commitments (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">Scrum Artifacts and Their Commitments (svg_diagram)</text>
<rect x="30" y="60" width="190" height="90" fill="lightyellow" stroke="black" stroke-width="2" />
<text x="125" y="80" text-anchor="middle" font-size="10" font-weight="bold">Product Backlog</text>
<text x="125" y="100" text-anchor="middle" font-size="8">Everything the product</text>
<text x="125" y="112" text-anchor="middle" font-size="8">may need, ordered</text>
<rect x="60" y="125" width="130" height="20" fill="gold" stroke="black" />
<text x="125" y="139" text-anchor="middle" font-size="8">Commitment: Product Goal</text>
<rect x="255" y="60" width="190" height="90" fill="lightblue" stroke="black" stroke-width="2" />
<text x="350" y="80" text-anchor="middle" font-size="10" font-weight="bold">Sprint Backlog</text>
<text x="350" y="100" text-anchor="middle" font-size="8">Selected items +</text>
<text x="350" y="112" text-anchor="middle" font-size="8">plan for the Sprint</text>
<rect x="285" y="125" width="130" height="20" fill="deepskyblue" stroke="black" />
<text x="350" y="139" text-anchor="middle" font-size="8">Commitment: Sprint Goal</text>
<rect x="480" y="60" width="190" height="90" fill="lightgreen" stroke="black" stroke-width="2" />
<text x="575" y="80" text-anchor="middle" font-size="10" font-weight="bold">Increment</text>
<text x="575" y="100" text-anchor="middle" font-size="8">Usable, Done-meeting</text>
<text x="575" y="112" text-anchor="middle" font-size="8">product work</text>
<rect x="510" y="125" width="130" height="20" fill="mediumseagreen" stroke="black" />
<text x="575" y="139" text-anchor="middle" font-size="7">Commitment: Definition of Done</text>
<line x1="220" y1="105" x2="255" y2="105" stroke="black" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="445" y1="105" x2="480" y2="105" stroke="black" stroke-width="2" marker-end="url(#arrow2)" />
</svg>

### Considerations for Adapting to Modular Hardware/Robotics Contexts

**[Inference]** When these artifacts are adapted to hardware or robotics development (a subject addressed elsewhere in this curriculum), the Definition of Done commitment likely warrants particular attention, since "usable, working" hardware typically requires satisfying additional verification criteria beyond software (physical assembly, environmental testing, calibration) — a hardware-context Definition of Done would need to explicitly define what quality bar a physical module or subsystem must clear before being considered a genuine Increment, analogous to but likely more elaborate than a software Definition of Done. Similarly, a Product Backlog for a modular robotic system would need to hold not only feature-level backlog items but potentially module-interface and integration-related items, given the added architectural planning modular hardware systems require relative to typical software backlogs.

**Related Topics**

- Scrum events: Sprint Planning, Daily Scrum, Sprint Review, and Sprint Retrospective in depth
- Scrum roles/accountabilities: Product Owner, Scrum Master, and Developers
- Defining a hardware-appropriate Definition of Done for modular robotic Increments
- Product Backlog refinement techniques and estimation practices
- Adapting Sprint Goals and Product Goals to physical, modular robotic development contexts