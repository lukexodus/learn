## Scaled Agile Framework (SAFe) Overview


### Definition and Purpose

The Scaled Agile Framework (SAFe) is a knowledge base of organizational and workflow patterns for implementing agile and lean practices at enterprise scale, extending team-level agility (Scrum, Kanban, XP) to coordinate the work of multiple teams — often dozens to hundreds — toward shared business objectives. It addresses a problem team-level frameworks do not: when many teams contribute to one product or system, their individually well-run sprints and boards must still be synchronized, sequenced, and aligned to a common strategic direction, which requires coordination mechanisms beyond what any single team's process provides.

**Key Points**

- SAFe was created by Dean Leffingwell; the current major version, SAFe 6.0, was released in March 2023, and remains the current framework version as of this writing. [scaledagileframework](https://www.scaledagileframework.com/about)
- SAFe 6.0 is built around Seven Core Competencies of Business Agility, described as critical to achieving and sustaining competitive advantage in an increasingly digital age. [scaledagileframework](https://www.scaledagileframework.com/about)
- SAFe is described by its proponents as the world's most widely adopted framework for scaling agile across large enterprises, though this is a claim made by parties promoting the framework rather than an independently verified market statistic. [Unverified] [businesstechnavigator](https://businesstechnavigator.com/blog/safe-6-0-complete-guide)

### The Seven Core Competencies

SAFe 6.0 is organized around Seven Core Competencies: Lean-Agile Leadership (advancing and applying leadership skills that drive and sustain organizational change by empowering individuals and teams) and Team and Technical Agility (creating high-performing agile teams with sound technical practices, including built-in quality and measuring flow). The full set of seven competencies is: Lean-Agile Leadership, Team and Technical Agility, Agile Product Delivery, Enterprise Solution Delivery, Lean Portfolio Management, Organizational Agility, and Continuous Learning Culture. [scaledagileframework](https://www.scaledagileframework.com/about)[asana](https://asana.com/es/resources/safe-agile-at-scale)

```mermaid
mindmap
  root((Seven Core Competencies))
    Lean-Agile Leadership
    Team and Technical Agility
    Agile Product Delivery
    Enterprise Solution Delivery
    Lean Portfolio Management
    Organizational Agility
    Continuous Learning Culture
```

**Key Points**

- **Team and Technical Agility** is the layer where XP's engineering practices (TDD, pairing, refactoring, CI) and Kanban's flow practices directly plug in — SAFe does not replace team-level practices, it coordinates teams that are already using them.
- **Agile Product Delivery** and **Enterprise Solution Delivery** address coordinating multiple teams toward a shared product or, at larger scale, a shared complex solution (relevant to a robotics program spanning mechanical, electrical, firmware, and software teams building one integrated system).
- **Lean Portfolio Management** connects strategic funding and prioritization decisions to the execution layer, intended to prevent the "see the whole" failure mode (local team optimization at the expense of overall program outcomes) discussed under Lean principles.

### The Agile Release Train (ART)

An Agile Release Train is SAFe's core team-of-teams construct: it consists of five to twelve agile teams working together in a shared value stream, planning in eight-to-twelve-week cycles through PI Planning, and delivering increments of value in a synchronized manner. The ART is the central mechanism that enables scaling agility beyond a single team. [asana](https://asana.com/es/resources/safe-agile-at-scale)

```mermaid
flowchart TD
    subgraph ART["Agile Release Train (5-12 teams)"]
        T1[Firmware Team]
        T2[Control Software Team]
        T3[Mechanical/Electrical Team]
        T4[Test Infrastructure Team]
    end
    PI[PI Planning: 8-12 week cadence] --> ART
    ART --> PI2[Synchronized Increment Delivery]
```

**Key Points**

- All teams on an ART share the same iteration cadence and the same longer planning cycle (a Program Increment, or PI), which is the primary mechanism SAFe uses to keep otherwise-independent teams synchronized without requiring them to merge into one team.
- For a multi-discipline robotics program, an ART structure would typically group teams whose work must stay tightly coordinated (e.g., firmware and control software teams sharing frequent hardware-interface dependencies) while a Solution Train (the next scaling layer up) coordinates multiple ARTs when a system is too large for a single ART's five-to-twelve-team range.

### PI Planning

Program Increment (PI) Planning is SAFe's signature synchronization event: all teams on an ART convene (in person or virtually) at the start of each Program Increment to plan the upcoming cycle jointly, surfacing cross-team dependencies and risks before individual sprints begin rather than discovering them mid-cycle.

**Key Points**

- The output of PI Planning is a set of team-level objectives for the upcoming PI, plus an explicit, visualized map of cross-team dependencies — directly analogous in purpose to value stream mapping's goal of surfacing handoff and delay waste before it accumulates silently.
- For robotics programs, PI Planning is where cross-discipline interface commitments (e.g., "mechanical will finalize the sensor mounting interface by sprint 2 of this PI, firmware depends on it starting sprint 3") are made explicit and tracked, addressing the cross-discipline handoff risk that undermines less formal coordination approaches.
- [Inference: PI Planning's value is proportional to how much genuine cross-team dependency exists; for a program with largely independent workstreams, the coordination overhead of full-ART synchronized planning may exceed its benefit, which is part of why SAFe is generally positioned for large-scale, highly interdependent programs rather than applied uniformly regardless of team count.]

### The Four SAFe Configurations

SAFe is explicitly modular, offering four configurations scaled to organizational size and complexity rather than a single fixed structure:

| Configuration | Scale | Adds |
| --- | --- | --- |
| Essential SAFe | Single ART | Core team-of-teams practices: ART, PI Planning, Iterations |
| Large Solution SAFe | Multiple ARTs building one large, complex solution | Solution Train coordination layer, for systems too large for one ART (e.g., a large integrated hardware/software platform) |
| Portfolio SAFe | Organization-wide, multiple value streams | Lean Portfolio Management: strategic funding, epic prioritization across the whole portfolio |
| Full SAFe | Largest enterprises | All of the above combined |

**Key Points**

- Essential SAFe alone is the recommended starting configuration for most adoptions, with additional configurations layered on only as actual organizational scale demands them — mirroring Lean's "empower the team" and "eliminate waste" principles by avoiding unnecessary process overhead for organizations that don't yet need it.
- A single robotics program (one integrated product, several coordinated teams) would typically fit Essential SAFe or, if the system's complexity spans multiple ARTs, Large Solution SAFe; Portfolio SAFe becomes relevant only once an organization is managing multiple, largely independent product lines under shared strategic funding decisions.

### What Changed in SAFe 6.0

SAFe 6.0 represents a substantial change from version 5.1, with increased emphasis on achieving a more continuous and faster flow of value delivery to customers, organized around six major themes: strengthening the foundation for Business Agility, empowering teams and clarifying responsibilities, accelerating value flow, enhancing business agility across the business, building the future with AI, Big Data, and Cloud, and delivering better outcomes with measure-and-grow and OKRs. [scaledagileframework](https://www.scaledagileframework.com/about)

**Key Points**

- The Lean-Agile Mindset in 6.0 is now represented by the five principles of Lean Thinking together with the Agile Manifesto, with the previous "House of Lean" model retired. [xebia](https://academy.xebia.com/?p=1683)
- A new competency area was introduced addressing AI, Big Data, and Cloud technologies, reflecting their growing importance to how organizations develop and leverage these capabilities. [xebia](https://academy.xebia.com/?p=1683)
- SAFe 6.0 is backward compatible: the fundamental constructs from earlier versions that support delivery remain relevant, so an organization already running SAFe 5.x is not required to restructure to adopt 6.0. [izenbridge](https://www.izenbridge.com/safe)
- The explicit "accelerating value flow" theme directly parallels the flow-metrics and small-batch-delivery principles already covered under Kanban and Lean — SAFe 6.0's direction is consistent with, rather than divergent from, Lean's core waste-elimination and fast-delivery principles, applied at a larger organizational scale.

### Relationship to Team-Level Practices Covered Elsewhere

```mermaid
flowchart TD
    A[Lean Principles] --> B[Team Level: XP + Kanban/Scrumban]
    B --> C[SAFe: Agile Release Train coordinates multiple teams]
    C --> D[SAFe: Solution Train coordinates multiple ARTs]
    D --> E[SAFe: Portfolio-level Lean Portfolio Management]
```

**Key Points**

- SAFe does not replace TDD, pair programming, refactoring, or CI — Team and Technical Agility, one of its Seven Core Competencies, is explicitly about creating high-performing agile teams with sound technical practices including built-in quality and measuring flow, meaning SAFe presumes and builds on top of these practices rather than substituting for them. [scaledagileframework](https://www.scaledagileframework.com/about)
- Flow metrics (cycle time, throughput, cumulative flow diagrams) and Lean waste-elimination principles apply at the ART and Solution Train level in SAFe the same way they apply at a single team's Kanban board — SAFe primarily adds the multi-team synchronization layer (ARTs, PI Planning) rather than a different underlying measurement philosophy.
- For a robotics organization scaling beyond one small team, SAFe's relevance is primarily about coordinating cross-discipline dependencies (mechanical, firmware, software, test) at the ART level, while the team-level engineering and flow practices already covered continue to operate largely unchanged within each team.

**Next Steps**

- Agile Release Train structure, roles (Release Train Engineer, Product Management), and PI Planning mechanics in detail
- Solution Train coordination for multi-ART, complex hardware/software systems
- Lean Portfolio Management and epic-level funding/prioritization
- SAFe's built-in quality practices and their relationship to XP's engineering practices
- Comparing SAFe against other scaling frameworks (LeSS, Nexus, Scrum@Scale)