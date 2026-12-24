## Team Topologies and Organizational Design


### Overview

**Team Topologies** is an organizational design approach introduced by Matthew Skelton and Manuel Pais (book first published 2019). It treats the **team**, not the individual or the department, as the fundamental unit of delivery. It combines four fundamental team types, three interaction modes, and a set of design principles drawn from Conway's Law, cognitive science, and fast-flow software delivery.

For digital leaders, the approach addresses a recurring problem: digital transformation programs often adopt new technology (cloud, DevOps tooling, AI) while keeping an organization structure that produces slow handoffs, overloaded teams, and fragmented ownership. Team Topologies provides a vocabulary and a set of patterns for **designing the organization as a sociotechnical system** so that structure, architecture, and ways of working reinforce each other.

**Why it matters for digital maturity and sustainability**

| Dimension | Contribution of Team Topologies |
| --- | --- |
| Digital maturity | Enables fast flow of change, reduces dependencies, and clarifies ownership of products, platforms, and specialist capabilities |
| Organizational sustainability | Limits cognitive load, supports stable long-lived teams, and reduces burnout and attrition risk |
| Environmental sustainability | Platform and enabling teams can embed green-software defaults (for example carbon-aware scheduling and efficient infrastructure) so that every stream-aligned team inherits them |
| Governance | Replaces gate-based control with guardrails, self-service capabilities, and explicit team interfaces |

### Foundational Principles

#### Conway's Law and the Inverse Conway Maneuver

**Conway's Law** (Melvin Conway, 1968) states that organizations that design systems produce designs that mirror their own communication structures. Technology architecture and team structure are therefore coupled.

The **Inverse Conway Maneuver** deliberately designs team structures and communication paths to encourage the target architecture. If the desired architecture is a set of loosely coupled services aligned to business capabilities, the organization should be shaped into teams that own those capabilities end to end.

#### Cognitive Load

Team Topologies applies cognitive load theory (John Sweller) to team design. The authors distinguish three types of load:

- **Intrinsic load**: effort inherent to the task or skill (for example language syntax, algorithms, a regulatory rule set).
- **Extraneous load**: effort imposed by the environment or mechanism (for example manual deployment steps, unclear tooling, waiting for approvals).
- **Germane load**: effort spent on learning and understanding the business domain, which is where value is created.

A design goal is to minimize extraneous load, keep intrinsic load within the team's training and capacity, and preserve room for germane load. A conceptual constraint:

$$C_{intrinsic} + C_{extraneous} + C_{germane} \le C_{capacity}$$

where $C_{capacity}$ is the team's working capacity. This is a design heuristic, not a measurable physical equation.

#### Team-First Thinking and Team Size

- A **stable, long-lived team** of roughly 5 to 9 people is treated as the unit of ownership, planning, and accountability.
- The approach draws on Dunbar-style group limits: a trusted group of about 5, a group of about 15 that a person can maintain strong working relationships with, then about 50 and about 150 for larger organizational groupings.
- Software ownership is sized to the **team's cognitive capacity**, not to the number of components or the preferences of a specialist function.

#### Fast Flow and Sociotechnical Alignment

**Fast flow** means a steady, safe, and rapid movement of changes from idea to production and customer value. It requires:

- Minimal handoffs and queues between teams.
- Clear, bounded responsibilities.
- Self-service capabilities that avoid ticket-based dependencies.
- Architecture that allows teams to change and deploy their parts independently.

The approach is **sociotechnical**: team boundaries, software boundaries, and interaction patterns are designed together.

### The Four Fundamental Team Types

| Team type | Purpose | Typical examples | Primary interaction mode |
| --- | --- | --- | --- |
| **Stream-aligned** | Deliver a continuous flow of work aligned to a business domain, product, or user journey | Customer onboarding, billing, mobile app, claims processing | Consumes services from platform; collaborates or is facilitated as needed |
| **Enabling** | Help stream-aligned teams acquire missing capabilities and detect gaps | Security coaching, green-software practices, data science enablement, test automation | Facilitating (time-boxed) |
| **Complicated-subsystem** | Own a component requiring deep specialist knowledge | Pricing optimization engine, video codec, fraud model, geospatial routing | X-as-a-Service (to stream-aligned teams); collaboration during design |
| **Platform** | Provide internal services that reduce the cognitive load of stream-aligned teams | Cloud platform, CI/CD, observability, data platform, identity | X-as-a-Service |

#### Stream-aligned Team

- Aligned to a **single stream of work** such as a business domain, a user persona, or a product line.
- Has end-to-end responsibility to build, run, and evolve the software ("you build it, you run it").
- The default team type; most teams in a healthy organization are stream-aligned, with the other types existing to support them. [Inference] A commonly cited rule of thumb is that stream-aligned teams make up the large majority of teams, but there is no universal ratio.

#### Enabling Team

- Composed of specialists who **coach** rather than build for others.
- Research, learn, and share good practice; detect capability gaps across teams.
- Work in **time-boxed engagements** and leave the stream-aligned team more capable.
- Anti-goal: becoming a permanent ticket queue or a team that does the work for others.

#### Complicated-subsystem Team

- Exists only where **specialist knowledge** (mathematics, signal processing, regulated algorithms, and similar) would overload stream-aligned teams.
- Exposes the subsystem through a clear interface or API.
- Should be used sparingly. If the justification is only "it is hard," it may be a platform or enabling concern instead.

#### Platform Team

- Provides **internal products** (APIs, tools, documentation, services) consumed by stream-aligned teams.
- Operates with a **product mindset**: treats stream-aligned teams as customers and measures adoption and satisfaction.
- Targets the **Thinnest Viable Platform (TVP)**: the smallest set of services needed to accelerate delivery, which may start as a well-curated wiki and grow only when justified.
- Compatible with a "platform as a product" strategy that includes roadmaps, user research, and service levels.

### The Three Interaction Modes

| Mode | Description | Typical duration | Success signal |
| --- | --- | --- | --- |
| **Collaboration** | Two teams work closely together to discover new capabilities, techniques, or interfaces | Time-boxed (days to a few months) | A stable interface or shared understanding emerges and collaboration can end |
| **X-as-a-Service** | One team consumes a capability provided by another with minimal collaboration, through a clear interface | Long-term default | Consumers self-serve; support requests decline |
| **Facilitating** | One team helps another overcome obstacles, learn, or adopt a practice | Time-boxed | The supported team acts independently without ongoing help |

**Guidelines for choosing a mode**

- Prefer **X-as-a-Service** once an interface is stable, because it minimizes coordination cost.
- Use **Collaboration** when exploring something unknown (new technology, unclear interface), accepting that it is high-bandwidth and costly in attention.
- Use **Facilitating** when the need is capability transfer, not delivery.
- Make interaction modes **explicit and time-bound** so that long-term collaboration does not silently become permanent coupling.

### Team APIs and the Thinnest Viable Platform

A **Team API** is a team's public description of how to work with it. It typically covers:

- Team name, type, and mission.
- Software owned and the services provided.
- Versioning and roadmap.
- Documentation, wiki, and communication channels.
- Working agreements and preferred interaction modes.
- Availability and how to request help.

**Example**

```yaml
team:
  name: Cloud and Data Platform
  type: platform
  mission: Provide self-service infrastructure and data services so product teams ship safely without managing infrastructure.
owns:
  - ci-cd-pipelines
  - kubernetes-runtime
  - observability-stack
  - carbon-aware-scheduler
interaction:
  default_mode: x-as-a-service
  collaboration: available by request, time-boxed to 6 weeks, requires a discovery goal
  facilitating: onboarding clinics every second week
service_levels:
  platform_availability: 99.9%
  support_response: next business day
communication:
  channel: "#platform-help"
  roadmap: published quarterly
documentation: https://wiki.example.org/platform
```

The `99.9%` and the response time above are illustrative values, not recommended targets.

### Organizational Design Methods

#### Identifying Value Streams and Domains

- **Value stream mapping** reveals the flow from customer request to delivered value and exposes queues, handoffs, and bottlenecks.
- **Domain-Driven Design (DDD)** identifies **bounded contexts**, areas of the business with consistent language and models, which are strong candidates for team ownership.
- **Wardley Mapping** helps judge the evolution of components (genesis, custom-built, product, commodity). Commodity capabilities often belong to platform teams, while genesis-stage capabilities may need collaboration or complicated-subsystem teams.

#### Fracture Planes

**Fracture planes** are natural seams in a system where a split into separate teams or services is likely to reduce coupling. Commonly cited planes:

1. Business domain (bounded context).
2. Regulatory compliance.
3. Change cadence.
4. Team location.
5. Risk.
6. Performance isolation.
7. Technology.
8. User personas.

Choose the plane that produces the lowest cognitive load and the least cross-team dependency. Two planes can reinforce each other (for example a regulatory plane that coincides with a domain boundary).

#### Evolving Teams Over Time

- **Sensing**: continuously monitor signals that the current design is failing (repeated blocking dependencies, constant escalations, rising change failure rate, chronic overload).
- **Dynamic reteaming**: adjust team boundaries and interaction modes as the product, architecture, and market change, without constant disruptive reorganizations.
- Team boundaries should evolve **deliberately** and with data, with the architecture adapting in step.

### Reference Scenario: Regional Energy Retailer

Consider a retailer pursuing digital maturity and decarbonization goals. The organization designs these teams:

- **Stream-aligned**: Customer Onboarding, Smart Billing, Energy Insights App.
- **Enabling**: Green Software and Data Practices.
- **Complicated-subsystem**: Tariff Optimization Engine.
- **Platform**: Cloud, Data and Delivery Platform.

```mermaid
flowchart LR
    SA1["Stream-aligned: Customer Onboarding"]
    SA2["Stream-aligned: Smart Billing"]
    SA3["Stream-aligned: Energy Insights App"]
    EN["Enabling: Green Software and Data Practices"]
    CS["Complicated-subsystem: Tariff Optimization Engine"]
    PL["Platform: Cloud, Data and Delivery Platform"]
    PL -->|"X-as-a-Service"| SA1
    PL -->|"X-as-a-Service"| SA2
    PL -->|"X-as-a-Service"| SA3
    CS -->|"X-as-a-Service"| SA2
    EN -.->|"Facilitating"| SA1
    EN -.->|"Facilitating"| SA3
    SA3 <-->|"Collaboration, time-boxed"| CS
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Team Topologies Reference Map (svg_diagram)</title>
<rect width="800" height="440" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Team Topologies Reference Map (svg_diagram)</text>
<rect x="150" y="70" width="140" height="60" rx="8" fill="#cfe8ff" stroke="#2a6fb0" />
<text x="220" y="97" text-anchor="middle" fill="#111111">Stream-aligned</text>
<text x="220" y="115" text-anchor="middle" fill="#111111">Team A</text>
<rect x="330" y="70" width="140" height="60" rx="8" fill="#cfe8ff" stroke="#2a6fb0" />
<text x="400" y="97" text-anchor="middle" fill="#111111">Stream-aligned</text>
<text x="400" y="115" text-anchor="middle" fill="#111111">Team B</text>
<rect x="510" y="70" width="140" height="60" rx="8" fill="#cfe8ff" stroke="#2a6fb0" />
<text x="580" y="97" text-anchor="middle" fill="#111111">Stream-aligned</text>
<text x="580" y="115" text-anchor="middle" fill="#111111">Team C</text>
<rect x="10" y="180" width="120" height="60" rx="8" fill="#d8f5d0" stroke="#3b8a2e" />
<text x="70" y="207" text-anchor="middle" fill="#111111">Enabling</text>
<text x="70" y="225" text-anchor="middle" fill="#111111">Team</text>
<rect x="670" y="180" width="120" height="60" rx="8" fill="#ffe3c2" stroke="#c9741a" />
<text x="730" y="203" text-anchor="middle" fill="#111111">Complicated-</text>
<text x="730" y="221" text-anchor="middle" fill="#111111">subsystem</text>
<rect x="150" y="330" width="500" height="60" rx="8" fill="#e6dcf7" stroke="#6a45a8" />
<text x="400" y="357" text-anchor="middle" fill="#111111">Platform Team</text>
<text x="400" y="375" text-anchor="middle" fill="#111111">(Thinnest Viable Platform)</text>
<line x1="220" y1="330" x2="220" y2="132" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="400" y1="330" x2="400" y2="132" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="580" y1="330" x2="580" y2="132" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="408" y="240" fill="#222222" font-size="12">X-as-a-Service</text>
<line x1="130" y1="195" x2="172" y2="132" stroke="#3b8a2e" stroke-width="2" stroke-dasharray="2,3" marker-end="url(#arr)" />
<text x="30" y="160" fill="#222222" font-size="12">Facilitating</text>
<line x1="700" y1="180" x2="632" y2="132" stroke="#c9741a" stroke-width="2" marker-end="url(#arr)" />
<text x="690" y="152" fill="#222222" font-size="12">X-as-a-Service</text>
<line x1="292" y1="100" x2="328" y2="100" stroke="#2a6fb0" stroke-width="2" stroke-dasharray="6,3" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="310" y="62" text-anchor="middle" fill="#222222" font-size="12">Collaboration (time-boxed)</text>
<text x="400" y="425" text-anchor="middle" fill="#444444" font-size="11">Solid = X-as-a-Service | Dotted = Facilitating | Dashed, double-headed = Collaboration</text>
</svg>

### Decision Guide for Choosing a Team Type

```mermaid
flowchart TD
    Q1{"Does the work map to a continuous flow of customer or business value?"}
    Q1 -->|"Yes"| SA["Stream-aligned team"]
    Q1 -->|"No"| Q2{"Is it a capability many teams need as a service?"}
    Q2 -->|"Yes"| PL["Platform team"]
    Q2 -->|"No"| Q3{"Does it need deep specialist expertise that would overload other teams?"}
    Q3 -->|"Yes"| CS["Complicated-subsystem team"]
    Q3 -->|"No"| Q4{"Is the need to transfer capability or coach other teams?"}
    Q4 -->|"Yes"| EN["Enabling team"]
    Q4 -->|"No"| RE["Reconsider scope, or fold into an existing team"]
```

### Cognitive Load Assessment

A cognitive load review compares a team's responsibilities against its capacity. The following script shows a simple scoring model. The capacity and threshold values are illustrative, are not part of the published framework, and should be calibrated with each team.

**Example**

```python
from dataclasses import dataclass

@dataclass
class Responsibility:
    name: str
    kind: str   # "intrinsic" | "extraneous" | "germane"
    load: int   # 1 (trivial) .. 5 (very demanding)

CAPACITY = 15          # illustrative team capacity
MAX_EXTRANEOUS = 0.40  # illustrative threshold

teams = {
    "Payments Journey": [
        Responsibility("Payment-flow domain logic", "germane", 5),
        Responsibility("Language/framework mastery", "intrinsic", 3),
        Responsibility("Kubernetes cluster tuning", "extraneous", 4),
        Responsibility("Manual release approvals", "extraneous", 3),
        Responsibility("Carbon reporting scripts", "extraneous", 2),
    ],
    "Fraud Scoring": [
        Responsibility("Fraud model mathematics", "intrinsic", 5),
        Responsibility("Feature pipeline", "intrinsic", 3),
        Responsibility("Model deployment", "extraneous", 1),
        Responsibility("Domain learning", "germane", 2),
    ],
}

for team, items in teams.items():
    total = sum(r.load for r in items)
    extraneous = sum(r.load for r in items if r.kind == "extraneous")
    share = extraneous / total
    status = "OVERLOADED" if total > CAPACITY or share > MAX_EXTRANEOUS else "OK"
    print(f"{team}: load={total}/{CAPACITY} ({status}), extraneous={share:.1%}")
```

**Output**



```
Payments Journey: load=17/15 (OVERLOADED), extraneous=52.9%
Fraud Scoring: load=11/15 (OK), extraneous=9.1%
```

**Interpretation**: the Payments Journey team carries too much extraneous load (cluster tuning, manual approvals, carbon reporting). The remedy is a platform capability (managed runtime, automated release pipeline, built-in carbon reporting), not more headcount.

### Governance and Leadership

Digital leaders shape the conditions in which team design succeeds.

- **Funding**: fund persistent teams or value streams instead of temporary projects, so that ownership, knowledge, and accountability persist.
- **Decision rights**: push decisions to teams that own the context, using guardrails (policies, standards, architectural principles) instead of central approval gates.
- **Policy as code and golden paths**: platform teams encode security, compliance, and sustainability policies into pipelines and templates, so the compliant path is also the easiest path.
- **Architecture governance**: enabling teams and communities of practice spread good practice. Lightweight advice-based decision processes can complement this. [Inference] Whether they suit a given organization depends on its regulatory context and culture.
- **Leadership responsibilities**:
  - Protect team stability and limit multi-team assignments.
  - Treat cognitive load as a first-class management concern.
  - Make interaction modes and expected durations explicit.
  - Fund the platform as a product with a dedicated product owner.
  - Review team boundaries on a regular cadence using sensing signals.

**Contrast with other approaches** (high-level; implementations vary):

- *Matrix organizations* tend to create dual reporting and unclear ownership. Team Topologies favors single-team ownership with explicit interfaces.
- The *"Spotify model"* (squads, tribes, chapters, guilds) is a descriptive snapshot of one company's structure at one point in time. Team Topologies is a more general set of patterns with defined team types and interaction modes.
- Scaling frameworks such as SAFe or LeSS can coexist with Team Topologies ideas, but how well they align depends on how each framework is implemented.

### Metrics and Feedback Loops

**Delivery performance (DORA)**: deployment frequency, lead time for changes, change failure rate, and time to restore service (later DORA publications use the term "failed deployment recovery time"). These indicate whether the structure supports fast, safe flow.

**Flow metrics**: flow time and flow efficiency, where

$$\text{Flow efficiency} = \frac{\text{active work time}}{\text{total flow time}} \times 100\%$$

Low flow efficiency often signals queues and handoffs that team boundaries or platform gaps could remove.

**Team health and structure indicators**:

- Cognitive load survey results (for example a periodic team self-assessment).
- Number of dependencies and the percentage of work blocked by other teams.
- Platform adoption rate and developer satisfaction with platform services.
- Duration of collaboration engagements compared with plan.
- Team stability: proportion of members who remain on the team over time.

Behavior and results vary with organization size, domain, and regulatory environment, so treat these as signals for inquiry rather than universal targets.

### Sustainability Dimension

Team design affects sustainability on three levels.

| Level | How team design contributes | Example |
| --- | --- | --- |
| **Environmental** | Platform and enabling teams embed green-software practices once, so every team benefits | Platform offers carbon-aware job scheduling, efficient default instance sizes, and automatic shutdown of idle environments |
| **Social** | Bounded cognitive load, stable teams, and clear interfaces support sustainable pace and well-being | Limiting teams to one primary stream; reducing on-call burden through platform automation |
| **Organizational and economic** | Fewer handoffs and less rework reduce waste in effort, time, and compute | Self-service environments replace ticket queues and long-lived idle test stacks |

**Measuring software carbon intensity**: the Green Software Foundation's Software Carbon Intensity (SCI) specification (published as ISO/IEC 21031:2024) defines a rate of emissions per functional unit:

$$SCI = \left( (E \times I) + M \right) \; \text{per} \; R$$

where $E$ is energy consumed by the software, $I$ is the carbon intensity of that energy, $M$ is embodied emissions of the hardware, and $R$ is the functional unit (for example per API call or per user). A platform team can expose SCI-related telemetry as a service, and an enabling team can coach stream-aligned teams on reducing $E$, $I$, and $M$. [Inference] The extent to which a platform-default approach reduces emissions in practice depends on workload characteristics and has not been quantified here.

### Adoption Roadmap

| Phase | Activities | Outputs |
| --- | --- | --- |
| 1. Discover | Map value streams, domains, current teams, dependencies, and pain points | Value stream map, dependency map, baseline metrics |
| 2. Assess | Measure team cognitive load; identify overloaded teams and bottleneck teams | Load assessment, list of friction points |
| 3. Design | Choose fracture planes; define target team types and boundaries; define Team APIs | Target topology, draft Team APIs |
| 4. Define interactions | Assign interaction modes with time boundaries and success criteria | Interaction matrix |
| 5. Pilot | Start with one value stream and one platform capability (TVP) | Pilot results, adjusted design |
| 6. Scale | Roll out to additional streams; invest in platform product management | Wider adoption, updated governance |
| 7. Sense and evolve | Review signals regularly; adjust boundaries and modes | Ongoing evolution log |

**Illustrative maturity ladder** (not an official standard):

| Level | Characteristics |
| --- | --- |
| 1. Functional silos | Handoffs between analysis, development, test, and operations; ticket-driven work |
| 2. Project teams | Temporary teams per project; ownership ends at delivery |
| 3. Product-aligned teams | Stable teams own products end to end, but infrastructure and specialist support remain ad hoc |
| 4. Topology-based design | Four team types and interaction modes defined; platform treated as a product |
| 5. Adaptive organization | Continuous sensing and deliberate reteaming; sustainability and compliance embedded as platform defaults |

### Common Anti-Patterns

| Anti-pattern | Description | Remedy |
| --- | --- | --- |
| **Relabeling** | Teams renamed to topology types with no change in ownership or interaction | Change boundaries, responsibilities, and funding, not only names |
| **Ticket-queue platform** | Platform team handles requests manually, becoming a bottleneck | Provide self-service; track adoption; apply product management |
| **Mandatory, bloated platform** | Platform imposes unwanted services and grows beyond need | Apply the Thinnest Viable Platform; make adoption attractive, not forced |
| **Permanent collaboration** | Two teams collaborate indefinitely, creating coupling | Time-box and set an exit criterion |
| **Enabling team does the work** | Specialists deliver for others instead of coaching | Define goals as capability transfer; rotate engagements |
| **Component teams** | Teams own technical layers (UI, API, database), forcing cross-team changes for each feature | Realign to value streams or bounded contexts |
| **Overuse of complicated-subsystem teams** | Hard but non-specialist work is carved out | Reserve for genuine specialist knowledge |
| **Too many responsibilities per team** | Team owns more than its cognitive capacity allows | Reduce scope; shift generic concerns to platform |
| **Static design** | Topology fixed despite changing architecture or market | Review with sensing signals and adapt |
| **Multi-team assignment** | People split across several teams | Prefer stable single-team membership |

### Practical Checklist

- [ ] Each stream-aligned team has a clear mission and owns its software end to end.
- [ ] Team size is within a range that supports trust and shared understanding.
- [ ] A cognitive load assessment has been done and acted on.
- [ ] Every team has a published Team API.
- [ ] Interaction modes between teams are explicit and time-bound where appropriate.
- [ ] The platform has a product owner, a roadmap, and user feedback loops.
- [ ] Enabling teams have success criteria based on capability transfer.
- [ ] Sustainability and compliance defaults are built into platform "golden paths".
- [ ] Sensing signals are reviewed on a regular cadence.

**Key Points**

- The team is the unit of design; structure, architecture, and interactions must be designed together (Conway's Law and the Inverse Conway Maneuver).
- Cognitive load is the limiting resource: minimize extraneous load, bound intrinsic load, and protect germane load.
- Four team types (stream-aligned, enabling, complicated-subsystem, platform) and three interaction modes (collaboration, X-as-a-Service, facilitating) form a compact vocabulary for organizational design.
- Platforms should be the thinnest viable offering, managed as products, and adopted voluntarily where possible.
- Governance shifts from approval gates to guardrails, self-service, and policy as code.
- Team design influences environmental, social, and organizational sustainability; platform and enabling teams are the leverage points for embedding sustainable practices at scale.
- Topologies must evolve: use sensing and metrics to adjust boundaries and interactions over time.

**Conclusion**

Team Topologies gives digital leaders a practical, evidence-informed method for aligning organizational structure with the flow of value, the limits of human cognition, and the architecture they want to build. Applied well, it reduces handoffs and overload, lets platform and enabling teams embed security and sustainability practices as defaults, and supports a more adaptive organization. Results depend on context, leadership commitment, and continuous adjustment.

**Related Topics**

- Conway's Law and sociotechnical systems
- Domain-Driven Design and bounded contexts
- Value stream mapping and flow metrics
- Wardley Mapping for strategy and evolution
- Platform engineering and internal developer platforms
- Product operating models and funding models
- DORA metrics and engineering effectiveness
- Cognitive load theory in organizations
- Green software engineering and the Software Carbon Intensity specification
- Policy as code and continuous compliance
- Organizational change management and dynamic reteaming