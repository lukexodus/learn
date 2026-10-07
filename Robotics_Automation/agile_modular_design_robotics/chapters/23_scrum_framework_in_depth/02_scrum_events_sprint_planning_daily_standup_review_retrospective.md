## Scrum Events: Sprint Planning, Daily Standup, Review, Retrospective


### Overview

Scrum defines five events, all occurring within or bookending a Sprint: the Sprint itself (the overall container), Sprint Planning, the Daily Scrum, the Sprint Review, and the Sprint Retrospective. Each event serves as a formal opportunity for inspection and adaptation, and each has a defined maximum duration (a timebox) that scales with the length of the Sprint. Everything happens within the Sprint — there are no special "testing" or "release" sprints; each Sprint results in a Done, potentially releasable Increment of valuable product.

### The Sprint as Container

**Key Points**

- The Sprint is the heartbeat of Scrum, where ideas are turned into value, and is a fixed-length event of one month or less to create consistency, starting immediately after the conclusion of the previous Sprint.
- All other four events occur within the Sprint or bookend it, and Sprints contain all of the work necessary to achieve the Product Goal, including ongoing Product Backlog refinement.
- Regarding whether the Sprint itself is formally "timeboxed" versus merely "fixed-length," this is a point of some nuanced discussion within the Scrum community: the Scrum Guide's own text describes Sprints as fixed-length events of one month or less, and while the word "timebox" is not always applied identically to the Sprint as it is to the other four events in the text, the practical effect — a maximum duration that must not be exceeded — is consistent. **[Unverified]** Precisely how strictly "timebox" and "fixed length" should be treated as distinct terms is genuinely debated among Scrum practitioners and trainers, so this distinction should be treated as an area of some interpretive nuance rather than a settled point.

```mermaid
flowchart TD
    A[Sprint begins] --> B[Sprint Planning]
    B --> C[Daily Scrum - repeated each day]
    C --> D[Sprint work: build the Increment]
    D --> C
    D --> E[Sprint Review]
    E --> F[Sprint Retrospective]
    F --> G[Sprint ends / next Sprint begins immediately]
```

### Sprint Planning

#### Purpose

**Key Points**

- The purpose of Sprint Planning is to plan the work for the upcoming Sprint, addressing three core topics: why this Sprint is valuable (defining a Sprint Goal), what can be done this Sprint (selecting items from the Product Backlog), and how the chosen work will get done (the plan for delivering the selected items).
- Sprint Planning is not merely about selecting Product Backlog items; it is about planning the actual work of the Sprint — meaning the event should produce both a selected scope and a working plan for accomplishing that scope, not simply a list of chosen backlog items.

#### Participants and Timebox

- Sprint Planning involves the entire Scrum Team.
- The event is timeboxed to a maximum of eight hours for a one-month Sprint, with a shorter timebox for shorter Sprints.

**[Inference]** A commonly cited proportional guideline suggests roughly 2 hours of Sprint Planning per week of Sprint length (e.g., approximately 6 hours for a three-week Sprint, 4 hours for a two-week Sprint) — though it should be noted that the Scrum Guide's own current wording no longer explicitly states events must be "proportionately shorter" for shorter Sprints (this specific phrasing was present in earlier guide versions but has since been removed), so this proportional relationship is a commonly used heuristic rather than an explicit current-guide mandate, and the term "timebox" strictly means a maximum rather than a prescribed or required duration.

### Daily Scrum

#### Purpose

**Key Points**

- The purpose of the Daily Scrum is to inspect progress toward the Sprint Goal and adapt the Sprint Backlog as necessary, adjusting the upcoming planned work.
- It is intended to improve communications, identify impediments, promote quick decision-making, and eliminate the need for other meetings — positioning it as a lightweight, frequent synchronization point rather than a status-reporting session for management.
- Earlier versions of the Scrum Guide specified three sample questions to structure the Daily Scrum (what did I do yesterday, what will I do today, what impediments do I have); these specific sample questions were removed in more recent guide revisions, since they were considered potentially limiting, with the understanding that more relevant questions may be more valuable to discuss depending on context.

#### Participants and Timebox

- The Daily Scrum is a 15-minute event for the Developers of the Scrum Team specifically — the Product Owner and Scrum Master participate only if they are actively working on items in the Sprint Backlog, in which case they participate as Developers rather than in their other accountability.
- The 15-minute maximum timebox does not scale down with shorter Sprint lengths the way Sprint Planning, Sprint Review, and Sprint Retrospective do, remaining fixed at 15 minutes regardless of overall Sprint duration.

### Sprint Review

#### Purpose

**Key Points**

- The purpose of the Sprint Review is to inspect the outcome of the Sprint with stakeholders and determine future adaptations — reviewing the outcome of the Sprint and determining what should happen next, rather than serving merely as a demonstration or status update.
- The Scrum Team presents the results of their work to key stakeholders, and the attendees collaborate on what to do next, meaning the event is intended to be a working, collaborative session rather than a one-way presentation.
- Sprint Backlog items delivered during the Sprint are demonstrated and inspected during this event, and it also serves as a time to adapt the Product Backlog based on the feedback received.

#### Participants and Timebox

- Sprint Review involves the entire Scrum Team, with stakeholders invited to attend and provide feedback on the Increment.
- The event is timeboxed to a maximum of four hours for a one-month Sprint, with a shorter timebox for shorter Sprints.

### Sprint Retrospective

#### Purpose

**Key Points**

- The purpose of the Sprint Retrospective is to plan ways to increase quality and effectiveness, by inspecting how the last Sprint went with regard to individuals, interactions, processes, tools, and the team's Definition of Done.
- The team identifies the most helpful changes to improve their effectiveness — the Retrospective's output should be concrete, actionable process improvements to carry into the next Sprint, not merely a discussion without resulting changes.
- This event is the primary formal mechanism corresponding to the Agile Manifesto's Principle 12 (regular team reflection and behavioral adjustment), discussed separately under the Manifesto's twelve principles.

#### Participants and Timebox

- Sprint Retrospective involves the entire Scrum Team.
- The event is timeboxed to a maximum of three hours for a one-month Sprint, with a shorter timebox for shorter Sprints.
- The Sprint Retrospective concludes the Sprint, and the next Sprint's Sprint Planning begins immediately afterward, maintaining the continuous cadence of the overall Scrum cycle.

### Summary Table: Events, Purpose, Participants, and Timeboxes

| Event | Core Purpose | Participants | Max Timebox (1-Month Sprint) |
| --- | --- | --- | --- |
| Sprint | Container for all Sprint work; deliver a Done Increment | Entire Scrum Team | 1 month (fixed length) |
| Sprint Planning | Define Sprint Goal, select backlog items, plan the work | Entire Scrum Team | 8 hours |
| Daily Scrum | Inspect progress toward Sprint Goal, adapt Sprint Backlog | Developers (PO/SM only if acting as Developers) | 15 minutes |
| Sprint Review | Inspect the Sprint's outcome with stakeholders, adapt future plans | Entire Scrum Team + stakeholders | 4 hours |
| Sprint Retrospective | Inspect team effectiveness, plan process improvements | Entire Scrum Team | 3 hours |

### Timeboxing as a Deliberate Waste-Reduction Mechanism

**Key Points**

- Each Scrum event has a maximum — but not a minimum — amount of time allotted per Sprint; by limiting time spent in each event, the framework pushes Scrum Teams to maximize the quality of their time together rather than allowing meetings to expand indefinitely.
- Timeboxing is explicitly connected to lean thinking within Scrum's foundations: minimizing waste while maximizing value delivery is a stated rationale for capping event durations rather than leaving them open-ended.
- Most events may conclude when their objectives have been completed — the timebox sets an upper bound, not a required duration, meaning a team achieving Sprint Planning's goals in three hours rather than the full eight-hour allowance is not violating the framework by ending early.

### Illustration: Timebox Scaling with Sprint Length (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Event Timeboxes vs Sprint Length (svg_diagram)</text>
<line x1="80" y1="220" x2="620" y2="220" stroke="black" stroke-width="2" />
<line x1="80" y1="220" x2="80" y2="40" stroke="black" stroke-width="2" />
<text x="350" y="245" text-anchor="middle" font-size="10">Sprint Length (weeks)</text>
<text x="30" y="130" text-anchor="middle" font-size="10" transform="rotate(-90 30 130)">Max Timebox (hours)</text>
<rect x="120" y="200" width="30" height="20" fill="steelblue" />
<text x="135" y="215" text-anchor="middle" font-size="7" fill="white">2wk</text>
<rect x="180" y="180" width="30" height="40" fill="steelblue" />
<text x="195" y="215" text-anchor="middle" font-size="7" fill="white">3wk</text>
<rect x="240" y="150" width="30" height="70" fill="steelblue" />
<text x="255" y="215" text-anchor="middle" font-size="7" fill="white">4wk</text>
<text x="255" y="130" text-anchor="middle" font-size="8">Sprint Planning (max 8h @ 1mo)</text>
<rect x="330" y="205" width="30" height="15" fill="darkorange" />
<rect x="390" y="200" width="30" height="20" fill="darkorange" />
<rect x="450" y="190" width="30" height="30" fill="darkorange" />
<text x="450" y="130" text-anchor="middle" font-size="8">Sprint Review (max 4h @ 1mo)</text>
<text x="580" y="215" text-anchor="middle" font-size="7">Daily Scrum: fixed 15 min</text>
</svg>

### Relationship Between the Events and Scrum's Empirical Foundation

**Key Points**

- All four Sprint-internal events (Planning, Daily Scrum, Review, Retrospective) function as formal inspect-and-adapt checkpoints, reflecting Scrum's grounding in empirical process control — inspection and adaptation only function well when performed regularly, transparently, and with a clear purpose, which the events' distinct purposes and cadences are designed to provide.
- The events operate at different scopes and frequencies by design: Sprint Planning and Retrospective bookend the Sprint at a strategic/process level, the Daily Scrum operates at a daily tactical level within the Sprint, and the Sprint Review connects the team's work back to external stakeholder feedback — together covering inspection and adaptation at multiple distinct time horizons and audiences.

### Considerations When Adapting to Hardware/Robotics Contexts

**[Inference]** Because these specific timeboxes and cadences were designed around software's comparatively low-cost, rapid iteration cycle, direct adaptation to hardware or robotics development contexts should be approached carefully: a Sprint Review demonstrating a physical hardware Increment may require additional lead time relative to a software demo (e.g., waiting for a physical build or test setup), and Daily Scrum's assumption of daily meaningful progress may not map identically onto a hardware task with a multi-day fabrication or procurement lead time embedded within it. This adaptation challenge is addressed more directly in this curriculum's dedicated material on adapting Agile principles to hardware and robotic development contexts specifically, rather than assuming a verbatim transplant of these timeboxes into a hardware-development Scrum implementation.

**Next Steps**

- Scrum roles (accountabilities): Product Owner, Scrum Master, and Developers in depth
- Scrum artifacts: Product Backlog, Sprint Backlog, and the Increment
- Adapting Scrum event cadence to hardware development lead times and fabrication cycles
- Definition of Done and its role in the Sprint Review and Sprint Retrospective
- Product Backlog refinement as an ongoing activity distinct from the five formal Scrum events