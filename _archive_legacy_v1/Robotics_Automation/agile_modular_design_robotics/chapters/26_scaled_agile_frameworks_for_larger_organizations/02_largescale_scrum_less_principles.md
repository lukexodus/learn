## Large-Scale Scrum (LeSS) Principles


### Definition and Origin

Large-Scale Scrum (LeSS) is a lightweight framework for scaling Scrum to more than one team, extracted from the experiences of Bas Vodde and Craig Larman while scaling agile development across many different types of companies, products, and industries. Its foundational premise, distinct from SAFe's approach, is that scaling should minimize added structure rather than layer new roles, artifacts, and processes on top of team-level Scrum. [agilealliance](https://www.agilealliance.org/?p=8009687)

**Key Points**

- LeSS consists of the LeSS Principles, the Framework, the Guides, and a set of experiments, divided into two configurations: basic LeSS for 2-8 teams and LeSS Huge for 8+ teams. [agilealliance](https://www.agilealliance.org/?p=8009687)
- LeSS provides a minimalistic framework that enables empiricism at large scale, allowing teams and organizations to inspect and adapt their implementation based on their own experience and context, based on the view that providing too many rules, roles, and artifacts upfront and asking organizations to tailor them down is a fundamentally flawed approach. [agilealliance](https://www.agilealliance.org/?p=8009687)
- LeSS builds on Scrum's core mechanisms — empiricism, cross-functional self-managing teams — and provides a framework for applying that at scale, using only conventional Scrum roles (Product Owner, Scrum Master, Team) rather than introducing a large set of new scaling-specific roles. [delibr](https://delibr.com/glossary/less-framework)

```mermaid
flowchart TD
    A[LeSS] --> B[Principles: 10 guiding ideas]
    A --> C[Framework: Rules for Basic LeSS / LeSS Huge]
    A --> D[Guides: Adoption guidance]
    A --> E[Experiments: Situational practices]
    B -->|Inform| C
    C -->|Applied via| D
    D -->|Refined via| E
```

### The Ten LeSS Principles

Large-Scale Scrum is Scrum; Empirical process control; Transparency; More with less; Whole-product focus; Customer-centric; Continuous improvement towards perfection; Systems thinking; Lean thinking; Queuing theory. [wrike](https://wrike.com/scrum-guide/faq/what-is-large-scale-scrum)

#### 1. Large-Scale Scrum Is Scrum

LeSS is about applying the principles, elements, and purpose of Scrum in a large-scale context for multiple-team Scrum, not multiple Scrum teams — LeSS is explicitly not framed as "new and improved Scrum." [visual-paradigm](https://visual-paradigm.com/scrum/10-principles-of-less-framework)

**Key Points**

- This principle draws a deliberate distinction between "one product, many teams sharing a single Scrum process" (LeSS's model) and "many independent Scrum teams that happen to work near each other" — the former requires genuine coordination mechanisms (a single backlog, a single Sprint), the latter does not scale Scrum's empirical process at all.
- Practically, this means a team already fluent in single-team Scrum should be able to understand LeSS by examining how each familiar Scrum element (Sprint, backlog, review, retrospective) extends to a multi-team context, rather than learning a substantially new vocabulary.

#### 2. Empirical Process Control

Inspection and adaptation of the product, processes, organizational design, and practices to craft a situationally appropriate organization based on Scrum, rather than following a detailed prescriptive formula — empirical process control requires and creates transparency. [visual-paradigm](https://visual-paradigm.com/scrum/10-principles-of-less-framework)

**Key Points**

- This is the same empiricism (inspect-adapt cycles via Sprint reviews and retrospectives) that underlies single-team Scrum, applied here to the *scaling structure itself* — an organization is expected to inspect and adapt its own multi-team coordination mechanisms over time, not just its product.

#### 3. Transparency

Grounded in tangible 'done' items, short cycles, working together, common definitions, and driving out fear in the workplace. [visual-paradigm](https://visual-paradigm.com/scrum/10-principles-of-less-framework)

**Key Points**

- A shared, unambiguous Definition of Done across all teams working on the same product is a prerequisite for transparency at scale — without it, "done" reported by one team may not be comparable to "done" reported by another, undermining the single potentially-shippable-increment goal described under the next principle.

#### 4. More with Less

More with less: (1) in empirical process control, more learning with less defined processes; (2) in lean thinking, more value with less waste and overhead; (3) in scaling, more ownership, purpose, and joy with less roles, artifacts, and special groups. [wrike](https://wrike.com/scrum-guide/faq/what-is-large-scale-scrum)

**Key Points**

- This principle is LeSS's most direct point of contrast with heavier scaling frameworks: rather than adding a proportional amount of new coordination structure as team count grows, LeSS explicitly aims to keep structure minimal even as scale increases, on the premise that added roles and artifacts themselves become a waste category (echoing Lean's handoff and extra-processing waste categories).

#### 5. Whole-Product Focus

One Product Backlog, one Product Owner, one potentially shippable product increment, one Sprint — regardless of whether there are 3 or 33 teams — because customers want the product, not a part of it. [visual-paradigm](https://visual-paradigm.com/scrum/10-principles-of-less-framework)

```mermaid
flowchart TD
    PB[Single Product Backlog] --> T1[Team 1: Firmware]
    PB --> T2[Team 2: Control Software]
    PB --> T3[Team 3: Mechanical Integration]
    T1 --> INC[One Potentially Shippable Increment]
    T2 --> INC
    T3 --> INC
    S[Single Sprint, shared across all teams] -.-> T1
    S -.-> T2
    S -.-> T3
```

**Key Points**

- This is LeSS's most structurally significant rule: unlike frameworks that permit each team its own backlog synchronized at a higher level, LeSS requires literally one shared Product Backlog and one Product Owner across all teams on the product, forcing prioritization decisions to be made once, at the whole-product level, rather than independently per team.
- For a multi-discipline robotics product (mechanical, firmware, software integrated into one system), this principle would require a single backlog spanning all disciplines rather than separate discipline-specific backlogs — a significant organizational commitment, since it means firmware and mechanical work compete for the same prioritized ranking rather than being planned in isolation.

#### 6. Customer-Centric

Identify value and waste from the paying customer's perspective. Reduce cycle time from their perspective. Increase feedback loops with real customers, so everyone understands how their work today directly relates to paying customers. [visual-paradigm](https://visual-paradigm.com/scrum/10-principles-of-less-framework)

**Key Points**

- This principle directly extends Lean's waste-elimination framework (value defined from the customer's perspective, not the producer's) to the multi-team scaling context — the same customer-value lens used to classify Lean's seven wastes is applied here as an organizing principle for the whole product organization.

#### 7. Continuous Improvement Towards Perfection

Create and deliver a product continuously, without defects, that delights customers, improves the environment, and makes lives better — doing humble, radical improvement experiments each Sprint toward that end. [visual-paradigm](https://visual-paradigm.com/scrum/10-principles-of-less-framework)

**Key Points**

- "Radical improvement experiments" signals LeSS's preference for trying substantive structural changes (not only incremental process tweaks) during retrospectives, consistent with its broader philosophy of continuous, empirically-driven adaptation of the scaling structure itself, not just the product.

#### 8. Systems Thinking

See, understand, and optimize the whole system, not its parts, exploring system dynamics rather than pursuing the local and sub-optimizations of focusing on the efficiency or productivity of individual teams. [visual-paradigm](https://visual-paradigm.com/scrum/10-principles-of-less-framework)

**Key Points**

- Directly parallel to Lean's "see the whole" principle — a subsystem team (e.g., firmware) optimizing its own local throughput can still harm overall product delivery if its output doesn't integrate cleanly with other teams' work; LeSS's response, structurally, is the single shared backlog and single Sprint (principle 5), which mechanically forces whole-system visibility rather than relying on culture alone.

#### 9. Lean Thinking

While the search results confirm Lean Thinking as one of the ten principles by name, its content in the LeSS framework applies the same waste-elimination and flow-optimization ideas already covered under Lean software development principles — value stream focus, eliminating non-value-added overhead, and respecting people through decentralized decision-making — specifically to the organizational design of a multi-team product group. [Inference: the detailed articulation of this principle in LeSS's own materials closely mirrors the seven-waste, customer-value framework already established by Lean software development more broadly, since LeSS explicitly positions itself as a Lean-grounded framework.]

#### 10. Queuing Theory

The tenth principle applies queuing theory — the mathematical study of waiting lines — to explain why smaller batch sizes, limited work-in-progress, and fewer concurrent items in flight reduce cycle time and improve predictability at the multi-team level, providing the theoretical underpinning for why LeSS favors a single, small, well-prioritized backlog over many parallel work streams. [Inference: while queuing theory is confirmed as one of the ten named principles, the specific mathematical treatment LeSS's own materials give it was not directly available in these search results; the general application — WIP and batch size directly affecting wait time and cycle time — is consistent with the same queuing-theoretic reasoning underlying Little's Law, already covered under Kanban flow metrics.]

### Basic LeSS vs. LeSS Huge

LeSS offers two configurations: Basic LeSS for two to eight teams (10-50 people), and LeSS Huge for more than eight teams (50-6,000+ people). Basic LeSS is also the starting point for LeSS Huge — the recommended path is to experiment, get processes running smoothly, and earn management buy-in before scaling further, with LeSS Huge introducing a key additional role: the Area Product Owner (APO). [delibr](https://delibr.com/glossary/less-framework)[wrike](https://wrike.com/scrum-guide/faq/what-is-large-scale-scrum)

| Dimension | Basic LeSS | LeSS Huge |
| --- | --- | --- |
| Team count | 2-8 teams | 8+ teams (up to thousands of people) |
| Product Backlog | One, single Product Owner | One overall, split into Requirement Areas, each with an Area Product Owner |
| Sprint | One shared Sprint across all teams | One shared Sprint across all teams |
| New roles introduced | None beyond standard Scrum roles | Area Product Owner (APO) per Requirement Area |

**Key Points**

- LeSS keeps Scrum simple while scaling to multiple teams: one product owner and shared backlog for two to eight teams under basic LeSS, or requirement areas added for larger organizations under LeSS Huge. [monday](https://monday.com/blog/project-management/large-scale-scrum/)
- The Requirement Area concept in LeSS Huge is a deliberate compromise: it partitions the otherwise-unified backlog to keep any single Product Owner's scope manageable at very large scale, while still preserving one overall product-level backlog and Sprint cadence — the whole-product-focus principle is relaxed only as far as team count genuinely requires, not by default.

### Feature Teams vs. Component Teams

Feature teams deliver faster than component teams: cross-functional teams that can complete entire customer features without handoffs between specialized groups are a core organizational pattern LeSS favors. [monday](https://monday.com/blog/project-management/large-scale-scrum/)

**Key Points**

- A component team is organized around a technical layer or subsystem (e.g., a dedicated firmware team, a dedicated mechanical team) and typically cannot deliver a complete customer-facing feature without handing work to other component teams — reintroducing the handoff waste category discussed under Lean waste elimination.
- A feature team is cross-functional and organized around delivering complete, end-to-end customer value, which for a robotics product could mean a team capable of touching firmware, control software, and integration testing together for one feature, rather than each discipline routing through a separate specialized team.
- [Inference: pure feature teams are difficult to realize fully in hardware-inclusive contexts, since deep specialization (mechanical CAD expertise, firmware timing expertise) is not fully interchangeable the way cross-training within pure software teams often is; LeSS's own guidance acknowledges this tension generally by treating the feature-team ideal as a direction to move toward via experiments, not a rule requiring immediate, complete cross-functional uniformity.]

### Comparison to SAFe

| Dimension | LeSS | SAFe |
| --- | --- | --- |
| Structural philosophy | More with less — minimal added roles, artifacts, and process | Comprehensive knowledge base with defined competencies, roles, and configurations |
| Backlog structure | One Product Backlog, one Product Owner, regardless of team count | Team backlogs feed into ART-level and portfolio-level backlogs across multiple layers |
| New roles introduced | Conventional Scrum roles only, plus Area Product Owner at LeSS Huge scale | Release Train Engineer, Solution Train Engineer, and multiple other scaling-specific roles |
| Best fit | Organizations building one product where minimizing structural overhead is prioritized | Larger enterprises needing an extensive, prescriptive coordination model across many products/value streams |

**Key Points**

- LeSS's fundamental focus is not to create a new framework, but to apply Scrum's existing principles to many teams, in contrast to frameworks that define substantially new structures for the scaled context. [echometerapp](https://echometerapp.com/en/?p=12303)
- The choice between LeSS and SAFe for a robotics organization would generally hinge on whether the goal is coordinating a single integrated product with minimal added structure (favoring LeSS) versus managing multiple products/value streams under shared portfolio-level governance (favoring SAFe's broader configuration options) — the two frameworks reflect different philosophies about how much explicit structure large-scale coordination requires, rather than one being a strict subset of the other.

**Next Steps**

- Basic LeSS event structure: Sprint Planning, Product Backlog Refinement, Sprint Review, and Retrospective at multi-team scale
- Area Product Owner responsibilities and Requirement Area design in LeSS Huge
- Feature team formation strategies for organizations with entrenched component-team structures
- Comparing LeSS, SAFe, Scrum@Scale, and Nexus for a specific organizational context
- Applying queuing theory to backlog batch-size decisions in a multi-team Sprint