## Scrum Roles: Product Owner, Scrum Master, Development Team


### Overview

Scrum defines a single, cross-functional Scrum Team responsible for delivering a valuable increment every Sprint, structured around three distinct sets of responsibilities: the Product Owner, the Scrum Master, and the Developers. Note on terminology: the current Scrum Guide describes these as "accountabilities" rather than "roles," emphasizing that Scrum Teams are results-oriented with clear accountabilities among team members rather than organizational job titles. This document uses "roles" as a familiar umbrella term while preserving this important distinction throughout.

### The Terminology Shift: Roles to Accountabilities

**Key Points**

- The purpose of replacing "role" with "accountabilities" was to emphasize that this is not a job description, but the bare minimum set of accountabilities necessary to execute Scrum. [scrum](https://www.scrum.org/node/44015)
- A job title and a Scrum accountability are not the same thing — a Scrum Master does not need "Scrum Master" as a job title, and a project manager can fulfill that accountability as long as they adhere to what the Scrum Guide specifies for it. [mountaingoatsoftware](https://learn.mountaingoatsoftware.com/blog/top-5-changes-in-the-2020-version-of-the-scrum-guide)
- The change also aimed to eliminate the concept of a separate "team within a team," which had previously led to "us versus them" dynamics between the Product Owner and the development side of the team. **[Unverified]** Whether this terminology change has meaningfully reduced such dynamics in practice across organizations is not something that can be verified from the available sources and should be treated as the stated intent rather than a confirmed outcome. [agile-academy](https://www.agile-academy.com/en/scrum-master/scrum-guide-2020/)

### The Scrum Team as a Single Unit

**Key Points**

- The fundamental unit of Scrum is a small team of people, consisting of one Scrum Master, one Product Owner, and Developers, with no sub-teams or hierarchies within it — it is a cohesive unit of professionals focused on one objective at a time, the Product Goal.
- Scrum Teams are cross-functional, meaning members collectively hold all the skills necessary to create value each Sprint, and the entire Scrum Team is accountable for creating a valuable, useful Increment every Sprint.
- There is no longer a formally named "Development Team" as a distinct sub-team within the Scrum Team — this was a deliberate change to remove the "team within a team" structure that previously existed.

```mermaid
flowchart TD
    A[Scrum Team - single cohesive unit] --> B[Product Owner]
    A --> C[Scrum Master]
    A --> D[Developers]
    B -.no hierarchy.- C
    C -.no hierarchy.- D
    B -.no hierarchy.- D
```

### Product Owner

#### Primary Accountability

**Key Points**

- The Product Owner is accountable for the value and success of the product in the market, looking outward at possibilities and opportunities — a scope that extends beyond merely managing the Product Backlog or performing requirements engineering. [scrum](https://www.scrum.org/node/45293)
- This framing positions the Product Owner as accountable for maximizing the value of the work the Scrum Team performs, requiring both an understanding of stakeholder/market needs and the judgment to translate those needs into a prioritized, actionable Product Backlog.

#### Typical Responsibilities

- Maintaining and ordering the Product Backlog so that the highest-value work is clearly visible and prioritized for the team.
- Ensuring the Product Backlog is transparent and understood by the team, so Developers can select items with confidence about what is expected.
- Making decisions about what should and should not be built, balancing stakeholder input, market opportunity, and technical feasibility considerations raised by the Developers.

**[Inference]** Because the Product Owner accountability is defined around outward-facing value and success rather than purely internal backlog administration, effective execution of this accountability generally requires direct access to and understanding of actual customer/market context — a Product Owner isolated entirely from stakeholders and acting only as an internal backlog administrator would not be fully realizing the scope of accountability the current Scrum Guide describes.

### Scrum Master

#### Primary Accountability and Leadership Style

**Key Points**

- The Scrum Guide changed its description of the Scrum Master from a "servant-leader" to a "true leader who serves the Scrum Team," a change intended to remove the misconception associated with the word "servant" while still clearly conveying the Scrum Master's purpose and accountabilities. [doasync](https://doasync.com/blog/12-main-changes-in-scrum-latest-guide-2020/)
- This "true leader" framing should not be confused with formally managing the Scrum Team — the Scrum Master's leadership operates through coaching, facilitation, and removing obstacles rather than through direct authority over what the team builds or how individual Developers perform their work.
- A commonly cited practical description frames the Scrum Master's role as serving as a coach to the team, guiding them through the development process smoothly and without unnecessary distractions. [selleo](https://selleo.com/blog/scrum-guide-2020-update-key-changes-and-their-impact-on-development-teams)

#### Typical Responsibilities

- Facilitating Scrum events (Sprint Planning, Daily Scrum, Sprint Review, Sprint Retrospective) and ensuring they occur, are productive, and stay within their intended timebox.
- Coaching the Scrum Team in self-management and cross-functionality.
- Removing impediments to the team's progress, whether those impediments are process-related, organizational, or technical in nature.
- Helping the broader organization understand and adopt effective interactions with the Scrum Team, including educating stakeholders on Scrum practices where needed.

### Developers

#### Primary Accountability

**Key Points**

- Scrum defines three specific accountabilities within the Scrum Team — the Developers, the Product Owner, and the Scrum Master — with Developers being the people in the Scrum Team committed to creating any aspect of a usable Increment each Sprint.
- Each Developer is accountable for quality, for creating a plan for the Sprint (Sprint Planning), and for holding one another accountable as professionals, reflecting the emphasis on distributed, shared accountability rather than a single quality-owner or planning-owner role within this group.
- Self-management is emphasized: team members can choose who, how, and what to work on, with self-management intended to empower them and encourage doing whatever is required to deliver a valuable Increment.

#### The Term "Developer" Beyond Software

**[Inference]** Although the term "Developers" originates from software Scrum practice, the Scrum Guide's underlying intent is to describe whoever is doing the hands-on work of creating the product Increment, regardless of discipline — this reading becomes directly relevant when Scrum concepts are adapted to hardware/robotics contexts later in this curriculum, where "Developers" in a modular robotics context might include mechanical engineers, electrical engineers, and embedded firmware engineers collectively fulfilling this accountability, rather than only software programmers. This adaptation is not explicitly stated in the Scrum Guide text itself and represents a reasonable extension rather than a documented Scrum Guide provision.

### Relationships Between the Three Accountabilities

| Accountability | Primary Focus | Key Question Answered |
| --- | --- | --- |
| Product Owner | Value and market success of the product | "What should we build, and in what order?" |
| Scrum Master | Effective process, team self-management, removing impediments | "How can the team work most effectively?" |
| Developers | Creating a usable, high-quality Increment each Sprint | "How do we build it, and is it done well?" |

**Key Points**

- There is deliberate emphasis that there are no formal hierarchies within the Scrum Team — only different accountabilities, meaning none of the three accountabilities holds authority over the others in a traditional organizational-chart sense; their relationship is one of distinct, complementary responsibility rather than a reporting structure.
- The three accountabilities are mutually dependent: the Product Owner's prioritization is only actionable if Developers can estimate and build against it; the Scrum Master's facilitation only has value if there is a team and product work to facilitate; and Developers' self-management depends on receiving clear, valuable priorities from the Product Owner and an effective working process supported by the Scrum Master.

### Illustration: Scrum Team Accountability Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Scrum Team: Three Accountabilities, No Hierarchy (svg_diagram)</text>
<circle cx="320" cy="150" r="100" fill="none" stroke="black" stroke-width="2" stroke-dasharray="4,2" />
<text x="320" y="60" text-anchor="middle" font-size="10" font-weight="bold">Scrum Team</text>
<circle cx="320" cy="100" r="45" fill="lightgoldenrodyellow" stroke="black" />
<text x="320" y="95" text-anchor="middle" font-size="9">Product Owner</text>
<text x="320" y="110" text-anchor="middle" font-size="7">Value &amp; priority</text>
<circle cx="240" cy="200" r="45" fill="lightblue" stroke="black" />
<text x="240" y="195" text-anchor="middle" font-size="9">Scrum Master</text>
<text x="240" y="210" text-anchor="middle" font-size="7">Process &amp; coaching</text>
<circle cx="400" cy="200" r="45" fill="lightgreen" stroke="black" />
<text x="400" y="195" text-anchor="middle" font-size="9">Developers</text>
<text x="400" y="210" text-anchor="middle" font-size="7">Build the Increment</text>
</svg>

### Common Pitfalls in Applying These Accountabilities

**Key Points**

- Treating the Product Owner as a purely administrative backlog-writer, disconnected from actual market/stakeholder context, undercuts the outward-facing value-accountability the role is meant to carry.
- Treating the Scrum Master as a project manager with direct authority over task assignment or team member performance conflates the "true leader who serves" framing with traditional command-and-control management, which the terminology change specifically sought to avoid confusion around.
- Reintroducing an informal "team within a team" dynamic — where Developers effectively operate as a separate unit taking direction from the Product Owner rather than collaborating as part of one cohesive Scrum Team — recreates the "us versus them" pattern the 2020 terminology change was intended to dismantle.

**Related Topics**

- Scrum events: Sprint Planning, Daily Scrum, Sprint Review, and Sprint Retrospective in depth
- Scrum artifacts: Product Backlog, Sprint Backlog, and the Increment
- Adapting Scrum accountabilities to cross-disciplinary hardware/robotics development teams
- Self-management principles and their practical implementation within Developer teams
- Product Backlog ordering and prioritization techniques for the Product Owner accountability