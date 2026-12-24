## Human-Centered Design for Change Initiatives

### Overview

Human-Centered Design (HCD), also referred to as Design Thinking in its applied methodological form, is a problem-solving approach that begins with deep empathy for the people affected by a problem before defining solutions. It originated in product and industrial design practice, most notably formalized and popularized by the design consultancy IDEO and later taught through Stanford's Hasso Plattner Institute of Design (the "d.school"). Applied to organizational change, HCD reframes the fundamental starting point: rather than beginning with a predetermined solution (a new system, a new process, a new structure) and then managing employee adoption of it — the implicit starting point of most classical change models — HCD begins by deeply understanding the lived experience, needs, and pain points of the people who will be affected, and lets the change solution emerge from that understanding.

This represents a meaningful philosophical departure from models like ADKAR or Kotter's, which generally assume the future state has already been decided (often by leadership or a project team) and focus on managing the *adoption* of that predetermined state. HCD instead treats the *design of the change itself* as something to be co-created with, rather than delivered to, the people affected.

### The Core HCD Process Stages

While specific formulations vary by practitioner and organization, the most widely referenced version (from the Stanford d.school) breaks HCD into five stages, which — unlike the largely linear classical models — are explicitly non-linear and iterative, with frequent looping back to earlier stages as new understanding emerges.

**Empathize** — Deeply understand the people affected through direct observation, interviews, and immersion in their actual working context, setting aside assumptions about what they need.

**Define** — Synthesize empathy research into a clear, actionable problem statement, often framed as a "How Might We" (HMW) question that reframes the challenge in human terms rather than as a predetermined technical or process specification.

**Ideate** — Generate a wide range of possible solutions through structured brainstorming, deliberately deferring judgment to maximize the breadth of ideas before narrowing.

**Prototype** — Build low-fidelity, inexpensive representations of candidate solutions (paper mockups, role-play walkthroughs, simple process simulations) to make abstract ideas tangible enough to test.

**Test** — Put prototypes in front of the actual affected employees to gather real reactions and behavioral data, feeding learnings back into any earlier stage rather than treating Test as a final validation gate.

```mermaid
flowchart LR
    E["Empathize (svg_diagram)"] --> D["Define"]
    D --> I["Ideate"]
    I --> P["Prototype"]
    P --> T["Test"]
    T -.->|"Re-loop as needed"| E
    T -.->|"Re-loop as needed"| D
    T -.->|"Re-loop as needed"| I

    style E fill:#dbeafe,stroke:#1e3a8a
    style D fill:#fef9c3,stroke:#713f12
    style I fill:#dcfce7,stroke:#14532d
    style P fill:#fce7f3,stroke:#831843
    style T fill:#fee2e2,stroke:#7f1d1d
```

### Key Points

- **Empathy research precedes solution design**, distinguishing HCD from most classical change models, which typically begin *after* a solution (new system, new structure) has already been chosen by leadership or a project sponsor.
- **Co-creation, not just communication**: affected employees participate directly in Ideate and Prototype stages, rather than being informed of a decision and then supported through adoption — this is a structurally different role for the employee than in models like ADKAR, where the individual is primarily the subject of diagnosis and intervention rather than a co-designer.
- **Low-fidelity prototyping reduces the cost of being wrong**: because prototypes are deliberately cheap and rough, testing multiple divergent solution directions with real users is inexpensive relative to fully building and then discovering a change doesn't fit how people actually work.
- **The "How Might We" framing** is a specific, deliberate linguistic technique — it reframes a problem as an open invitation for solutions ("How might we make expense reporting less burdensome for field staff?") rather than a fixed specification ("Implement Tool X for expense reporting"), keeping the solution space open through Ideate.

### HCD Applied to a Change Initiative: A Worked Structure

| Stage | Change Management Activity | Typical Method |
| --- | --- | --- |
| Empathize | Shadow employees performing the current process; conduct open-ended interviews about pain points, workarounds, and frustrations | Contextual inquiry, job shadowing, semi-structured interviews |
| Define | Synthesize findings into a "How Might We" problem statement and a small set of user personas or journey maps | Affinity mapping, journey mapping, persona development |
| Ideate | Generate a wide range of candidate solutions with cross-functional participation, including frontline employees | Structured brainstorming (e.g., "Crazy 8s"), co-design workshops |
| Prototype | Build a low-fidelity version of the top 2–3 candidate solutions | Paper prototypes, clickable mockups, role-play simulations of new workflows |
| Test | Have real affected employees interact with prototypes and observe/interview their reactions | Usability testing sessions, structured feedback interviews |

### Example

A hospital system wants to redesign its patient discharge process, which currently causes delays and staff frustration.

- **Empathize**: Rather than immediately proposing a new discharge software system, the change team shadows nurses, discharge coordinators, and patients across several shifts, observing that much of the delay stems not from missing technology, but from unclear ownership of who initiates specific discharge steps.
- **Define**: The team frames the problem as "How might we make discharge step ownership clear and visible in real time?" — a framing that does not presuppose a software solution.
- **Ideate**: A cross-functional workshop including nurses, coordinators, and IT generates over 40 candidate ideas, ranging from a simple physical whiteboard status system to a full digital dashboard, deliberately including low-tech options rather than defaulting to a technology-first solution.
- **Prototype**: The team builds two low-fidelity prototypes — a paper-based magnetic whiteboard status tracker and a simple shared spreadsheet-based dashboard — both buildable and testable within days rather than months.
- **Test**: Both prototypes are piloted on a single unit for one week; nurses report the whiteboard is faster to update during busy periods but harder to access remotely, while the spreadsheet is more accessible but adds friction during time-pressured moments — this specific finding then loops back into a refined Ideate/Prototype cycle that combines a physical visual cue with lightweight digital logging, rather than defaulting to either original prototype unchanged.

This iterative refinement — where testing a rough prototype changes the solution rather than simply validating or rejecting a single predetermined design — is a defining feature distinguishing HCD from adoption-focused classical models.

### Comparison with Classical and Other Contemporary Models

| Dimension | Human-Centered Design | ADKAR | Agile Change Management |
| --- | --- | --- | --- |
| When applied relative to solution design | Before and during solution design | After the solution is already defined | After a rough solution direction exists, refined through delivery iterations |
| Employee role | Co-designer, active participant in Ideate/Prototype | Subject of diagnosis and targeted intervention | Feedback provider during iteration reviews |
| Primary artifact | Personas, journey maps, prototypes | ADKAR barrier scores | Backlog items, MVCs |
| Core question | "What do people actually need, and does this solution fit their real experience?" | "What is blocking this specific individual from adopting a predetermined change?" | "What is the smallest testable increment of this change, and how do we refine it?" |

[Inference] Because HCD front-loads user understanding into the solution design itself, it can reduce certain categories of resistance that arise specifically from a poorly fitting solution — as distinct from resistance arising from emotional or psychological factors, which models like Bridges' Transition Model or the Kübler-Ross Change Curve are better equipped to address; HCD is not a substitute for managing the emotional experience of change, since even a well-designed solution can still require individuals to let go of familiar routines and identities.

### Common Pitfalls

- **Skipping genuine empathy research**: Conducting a brief survey or a handful of leadership interviews and calling it "Empathize" without direct observation of actual frontline work risks missing the tacit knowledge and workarounds that only surface through direct contextual inquiry.
- **Treating Ideate as a one-time brainstorm rather than genuinely divergent**: Anchoring too quickly on a leadership-preferred solution during Ideate undermines the core value of the method, which depends on generating and seriously considering a wide range of options before narrowing.
- **High-fidelity prototyping too early**: Building a fully functional system before testing basic concept fit wastes resources if the underlying direction is wrong, and can also create organizational momentum/sunk-cost pressure that makes it harder to pivot based on Test-stage feedback.
- **Using HCD language without structural change**: Labeling a traditionally top-down change process "human-centered" without genuinely incorporating employee co-design in Ideate and Prototype produces the appearance of participation without its substance, which can increase cynicism if noticed by affected employees.

**Related Topics**

- Agile Change Management and Iterative Transformation
- Nudge Theory and Behavioral Change Design
- Bridges' Transition Model and the Neutral Zone
- Journey mapping and persona development for internal stakeholders
- Co-design workshops and participatory change methods
- Usability testing methods for internal process design