## Case Patterns of Hybrid Model Adoption in Robotics Companies

### Overview

This item grounds the hybrid Agile-Stage-Gate patterns developed throughout this chapter in documented empirical research on real organizations. Two studies anchor this content: a comparative case study of six mechatronics companies conducted by Eklund and Berger through Sweden's Software Center collaboration, and a multiple case study of four companies examining how hardware/software product development combines Stage-Gate and Agile methods. Robert G. Cooper, the creator of the Stage-Gate process itself, has separately documented early adopters of the hybrid approach.

```mermaid
flowchart TD
    A[Mechatronics Case Study<br/>6 companies, 2-year longitudinal study] --> B[108 goals/practices identified]
    B --> C[26 unique to mechatronics domain]
    C --> D[16 confirmed as key enablers]
    E[4-Company Hardware/Software Study] --> F[Two Hybrid Model Patterns Identified]
    G[Cooper's Stage-Gate Origin Research] --> H[Early Adopters: Honeywell, LEGO,<br/>Tetra Pak, Procter & Gamble]
```

### Pattern 1: Two Documented Hybrid Model Variants

A qualitative multiple case study examining how hardware/software product development is managed found that development of hardware is characterized by the use of a Stage-Gate model while Agile methods, such as Scrum, are the most common ways of managing software development, and identified two distinct hybrid models across the four case companies studied, both using a Stage-Gate at a strategic level but differing at the operational level.

**Key Points**

- **Hybrid 1**: hardware development uses the Stage-Gate model while software development uses Agile methods — this is the pattern most directly matching the nested-cadence approach established under synchronizing sprint cadences across disciplines, where software/firmware retain fast Sprint cadence while mechanical/electrical work follows the slower, staged Stage-Gate structure.
- **Hybrid 2**: Agile methods are used for both hardware and software development, with Stage-Gate retained only as the strategic-level structure (governing overall project phases and funding gates) rather than governing operational-level execution in either discipline — this is a more ambitious pattern, extending agile execution mechanics into hardware work itself, constrained by whatever physical fabrication and verification limits still apply per the fundamental challenges of agile in physical product development.
- Both patterns confirm the core structural principle already established under integrating agile sprints within stage-gate milestones: Stage-Gate governs strategic go/kill commitment, while the operational execution layer beneath it is where the agile/waterfall split (or, in Hybrid 2, agile-throughout) actually occurs.

### Pattern 2: Three Parallel Feedback Loops at Different Cadences

The mechatronics case study's most structurally significant finding is that these organizations exhibit three feedback loops running in parallel, each with a different cycle time: the local loop (single-team Sprint-equivalent work, module or component development and testing every Sprint), the integration loop (software integrated with hardware and mechanics, plus associated verification and validation), and the customer feedback loop.

```mermaid
flowchart TD
    A[Local Loop:<br/>Single-team Sprint cadence<br/>weeks] --> B[Integration Loop:<br/>Full SW/HW/mechanics integration<br/>~4 weeks]
    B --> C[Customer Feedback Loop:<br/>Longest cycle time]
```

**Key Points**

- This three-loop structure is an empirically-derived confirmation of the nested-cadence pattern already developed under synchronizing sprint cadences across disciplines and decoupling software iteration speed — the local loop corresponds directly to standard team Sprints, and the integration loop corresponds to the PI-equivalent or stage-level synchronization boundary.
- The study explicitly frames this as a key performance indicator worth tracking: how many cycles of every loop fit within a project — for the companies studied, five cycles was cited as a typical number for the middle (integration) loop within their present projects, giving a concrete empirical benchmark for how frequently full-system integration realistically occurs in mature mechatronics organizations, as opposed to a theoretical ideal.

### Pattern 3: The Four-Week Integration Cadence Finding

The single most load-bearing empirical result from the mechatronics study directly answers a question left open under synchronizing sprint cadences across disciplines — what integration cadence should the "outer boundary" actually use: the most beneficial integration cycle for deliveries was found to be every four weeks, while continuous integration on a daily basis would favor software teams, other disciplines do not appear to benefit from faster integration cycles.

**Key Points**

- This finding is presented as a specific, actionable transformation target: organizations should aim for a cycle time for full integrations between software, hardware, and mechanics of no longer than four weeks, with a suggested KPI of tracking how many full integrations are completed in a project of a given length — one company's cited example moved from six integrations in a three-year project (twice per year) to thirty-six integrations in the same period (once per month).
- This four-week figure empirically validates, with a specific number, the general architectural pattern proposed under synchronizing sprint cadences — Pattern 1's nested cadences and Pattern 3's decoupled Sprint reviews from physical integration demos — while showing that the useful integration frequency plateaus well short of software's native daily-or-faster cadence, confirming that pushing physical integration frequency beyond roughly monthly yields only marginal benefit for hardware and mechanical disciplines specifically.
- The study's second core practitioner objective, alongside the four-week integration target, is ensuring the right feedback based on that integration reaches the concerned stakeholders promptly — with a companion KPI measuring the time between a team's delivery and that team receiving integration test results involving their part, directly operationalizing the flow-metrics discipline established under Kanban flow metrics at the specific point where cross-discipline integration is the process step being measured.

### Pattern 4: The Single Most-Supported Practice — Not Using the Same Gates for Hardware and Software

Among the 26 practices identified as unique to the mechatronics domain, one directly confirms the central thesis of integrating agile sprints within stage-gate milestones: not using the same planning/project gates for hardware and software, since the typical failure mode when this is violated is slowing down software development to fit the pace of hardware and mechanics.

**Key Points**

- This is presented as an explicit anti-pattern to avoid: the study found that a common but counterproductive practice is forcing software into hardware's cadence by applying identical gates to both, rather than nesting software's faster cadence within hardware's slower gate structure as this chapter has developed throughout.
- A related, more advanced practice identified at the same maturity level is avoiding front-loading of the development process for the sake of streamlining industrialization — directly paralleling the risk-based gating principle established earlier in this chapter, where uniform upfront rigor applied regardless of actual risk profile is treated as a waste pattern to avoid rather than a safety measure to preserve.
- Other confirmed practices at this level include allowing integration of an incomplete product (for example, via simulation) rather than requiring full-product-scope integration before any integration can occur — a direct empirical validation of the decoupling mechanisms (HAL fakes, simulation-driven development) established under decoupling software iteration speed from hardware iteration speed.

### Pattern 5: Multidisciplinary Teams and Cross-Discipline Testing Artifacts

At the foundational "Collaborative" maturity level, the study confirms that truly agile teams should consist of people from multiple different disciplines — software, hardware, and mechanical engineering — not merely cross-functional in the narrower sense of handling different task types within one discipline, alongside the practice of having quick and dirty hardware available to test software functionality as soon as software is available, and correspondingly, relevant software available when testing hardware.

**Key Points**

- This directly empirically confirms the feature-team-versus-component-team tension discussed under coordinating multiple agile teams on complex robotic systems: genuine multidisciplinary team composition, not just cross-functional task flexibility within a discipline, was identified as foundational to successful agile scaling in mechatronics organizations.
- The "quick and dirty hardware" and reciprocal "software available for hardware testing" practices are the empirical, field-validated versions of the HAL-fake and simulation-driven development mechanisms established under decoupling software iteration speed — confirming that organizations independently arrived at essentially the same mitigation pattern this curriculum developed from first principles.
- A related practice — having an agile process to adjust technical interfaces, where technical interfaces defined by system architecture can only be changed through a process involving all concerned stakeholders, which must itself be as agile as the individual teams — is the empirical confirmation of the interface-contract coordination mechanism established under coordinating multiple agile teams, including its emphasis that the contract-change process itself, not just the contract's content, needs deliberate agility.

### Pattern 6: Moving Complexity From Hardware to Software

A practice identified as new to this specific study — move complexity from hardware to software if possible by careful system design — leverages the fact that software development has shorter lead-times than hardware and mechanical development.

**Key Points**

- This is a deliberate architectural strategy distinct from the decoupling mechanisms already covered: rather than only insulating software's iteration cadence from hardware's cadence via interfaces and simulation, this practice actively shifts functional complexity into software specifically because software's iteration cost profile is more favorable — a direct architectural response to the iteration cost asymmetry established under the fundamental challenges of agile in physical product development.
- A related, adjacent practice is moving toward common platforms to develop multiple products in a product family, which speeds up development and facilitates adding and modifying features — architecturally reducing the frequency with which the harder-to-iterate hardware layer needs to change at all, rather than only making each hardware change cheaper to coordinate.

### Pattern 7: The Primary Challenge — Flexibility in Testing Facilities

Among foreseeable challenges when scaling agile beyond software teams, the primary challenge identified was lack of flexibility in testing facilities, and most issues were expected specifically in the integration and testing phases, when deliverables from different disciplines are combined for the first time — a finding the researchers noted was not commonly seen in comparable literature on pure software agile transformations, making it a genuinely mechatronics-specific challenge rather than a general scaling-agile challenge.

**Key Points**

- This directly and empirically confirms the hardware-in-the-loop scheduling constraint raised under decoupling software iteration speed: physical test rigs and facilities are identified, in this specific empirical study, as the single most distinctive bottleneck mechatronics organizations face when scaling agile — validating that the physical-resource-scarcity challenge identified earlier in this chapter is not a hypothetical concern but the empirically dominant one.
- Virtual test environments were separately documented as one response to this challenge in at least one of the companies studied — directly corresponding to the simulation-as-hardware-proxy mechanism established under decoupling software iteration speed, now confirmed as a practice actual organizations adopted specifically to address the testing-facility flexibility constraint.

### Cooper's Documented Early Adopters

Robert G. Cooper, the creator of the Stage-Gate process itself, has documented that a handful of leading and early adopters — including Honeywell, LEGO, Tetra Pak, and Procter & Gamble — experimented with an Agile-Stage-Gate approach and achieved positive results, with Cooper characterizing this hybrid as a significant change in thinking about new product development relative to the gating systems that had been dominant for the preceding decades.

**Key Points**

- Tetra Pak also appears as a named participant company in the mechatronics case study's Software Center collaboration, providing some convergent evidence between Cooper's separately-documented early-adopter observations and the empirical mechatronics research already discussed above.
- [Unverified: the specific quantitative results these named companies achieved are not detailed in the available search results beyond Cooper's general characterization of them as "very positive"; more granular outcome data was not available to verify independently.]

### Synthesis: What the Evidence Confirms and What Remains Open

**Key Points**

- The empirical evidence strongly confirms several structural patterns this chapter developed analytically: nested/nesting cadences rather than forced uniformity (Pattern 4), the value of a specific integration cadence around four weeks rather than either software-speed daily integration or Stage-Gate's traditional multi-month gate spacing (Pattern 3), decoupling mechanisms via simulation and mocked hardware (Pattern 5), and genuine multidisciplinary team composition (Pattern 5).
- The mechatronics study's own conclusion is notable: only a quarter of the 108 identified goals and practices were unique to the mechatronics domain, suggesting that most large-scale agile scaling challenges are shared with pure software contexts, and that mechatronics-specific adaptation, while real and necessary, is a targeted addition to established scaling practice rather than a wholesale different discipline.
- [Inference: given that this empirical base comes primarily from large, established mechatronics organizations (2,100 to 93,000 employees in the primary study) with long manufacturing histories, its direct applicability to smaller or newer robotics organizations — which may have different cultural starting points and less entrenched process infrastructure to transform — is not fully confirmed by this specific evidence; the researchers themselves note they did not study younger companies with an "agile from day one" culture as a limitation of their own study.]

**Next Steps**

- Detailed KPI design for tracking integration cycle frequency and cross-team feedback latency
- Virtual test environment and simulation infrastructure investment as a testing-facility-flexibility mitigation
- Applying the "move complexity from hardware to software" architectural strategy to a specific robotics program
- Comparative evaluation of Hybrid 1 versus Hybrid 2 model selection for a given organization's maturity and risk profile
- Longitudinal tracking of hybrid model adoption outcomes specific to earlier-stage or smaller robotics organizations