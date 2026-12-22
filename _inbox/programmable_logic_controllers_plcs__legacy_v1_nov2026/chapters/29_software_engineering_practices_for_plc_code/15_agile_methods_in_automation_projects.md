## Agile Methods in Automation Projects


### Overview

**Agile methods** are a family of iterative, incremental approaches to delivering work in short cycles, with frequent feedback from stakeholders and a willingness to adapt plans as understanding improves. The common reference point is the Agile Manifesto (2001), which values individuals and interactions, working software, customer collaboration, and responding to change, while still valuing the items on the right-hand side of each statement (processes, documentation, contracts, plans).

Agile originated in pure software development, where the product can be changed, built, and tested cheaply and quickly. Automation projects differ in important ways:

- The deliverable is software **plus** hardware, wiring, instrumentation, networks, and a physical process.
- Errors can cause injury, equipment damage, environmental release, or product loss.
- Hardware has long lead times, and late changes to panels, field devices, and mechanical design are expensive.
- Safety, regulatory, and customer-contract obligations require formal documentation, verification, and sign-off.
- Final validation happens at the site, on real equipment, often within a narrow shutdown window.

Agile in automation is therefore a matter of **adapting** agile principles to a context with physical and regulatory constraints. It means applying short feedback loops where they are cheap (logic design, simulation, HMI, reporting) while retaining disciplined gates where they are essential (safety, commissioning, production release).

**Key Points**

- Agile is a set of principles and practices, not a single process. Scrum, Kanban, XP, SAFe, and others implement it differently.
- Software and logic work in automation benefits most from agile practices when it can be **simulated, tested, and reviewed** without physical equipment.
- Hardware, safety, and regulated activities need **plan-driven elements** (design freeze points, formal verification, approvals). A **hybrid** approach is the usual result.
- Agile does not mean "no documentation" or "no design". It means documentation and design are sized to need and kept current.
- Agile practices depend on technical enablers: version control, modular code, automated tests, simulation, and continuous integration.
- Safety functions should not be developed with an approach that skips or weakens the lifecycle activities required by applicable functional safety standards.
- Claims about productivity or quality gains depend on context, and should be measured locally instead of assumed.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Agile** | A mindset and set of methods emphasizing iterative delivery, collaboration, and adaptation to change. |
| **Waterfall (plan-driven)** | A sequential lifecycle in which phases (requirements, design, build, test, commissioning) complete in order, with limited return to earlier phases. |
| **V-model** | A plan-driven lifecycle pairing each development phase with a corresponding verification phase. It is the basis of many safety and regulated lifecycles. |
| **Hybrid approach** | A combination of plan-driven and agile practices, with each applied where it fits. |
| **Scrum** | An agile framework with fixed-length sprints, defined roles (Product Owner, Scrum Master, Developers), and events (planning, daily scrum, review, retrospective). |
| **Kanban** | A flow-based method that visualizes work, limits work in progress (WIP), and manages flow without fixed iterations. |
| **Extreme Programming (XP)** | An agile methodology with strong technical practices: test-driven development, pair programming, continuous integration, refactoring. |
| **Sprint / Iteration** | A short, fixed-length time box (commonly one to four weeks) that produces a potentially usable increment. |
| **Backlog** | A prioritized, evolving list of work items (features, fixes, tasks). |
| **User story** | A short description of a need from a stakeholder's viewpoint, usually "As a [role], I want [capability], so that [benefit]". |
| **Acceptance criteria** | Specific, testable conditions that determine whether a work item is done. |
| **Definition of Done (DoD)** | A shared checklist of conditions every increment must satisfy. |
| **Increment** | A usable, verified piece of the product produced in an iteration. |
| **Velocity** | A team's observed completed work per iteration, used for forecasting. |
| **Retrospective** | A recurring meeting where the team reflects on how to improve its process. |
| **MVP / Minimum Viable Product** | The smallest version of a product that delivers value and enables learning. |
| **Technical debt** | Accumulated shortcuts in design or code that increase future cost of change. |
| **Digital twin / Virtual commissioning** | A software model of equipment or process used to test control logic before physical deployment. |
| **FAT / SAT** | Factory Acceptance Test (at the vendor or integrator) and Site Acceptance Test (at the installation). |
| **Management of Change (MOC)** | A formal process for assessing and approving modifications, especially in process safety contexts. |

---

### The Agile Principles Applied to Automation

The principles behind the Agile Manifesto translate to automation as follows. The translation is an interpretation, and teams should adapt it.

| Agile principle | Meaning in an automation project |
| --- | --- |
| **Satisfy the customer through early, continuous delivery** | Deliver working simulations, HMI prototypes, and verified logic modules early so operators and process engineers can react before hardware is installed. |
| **Welcome changing requirements** | Make logic modular and parameterized so that process changes are cheap. Control the *cost* of late changes in hardware by freezing hardware design earlier. |
| **Deliver working software frequently** | Produce tested, integrated increments of logic on a simulator or bench every iteration. |
| **Business and developers work together daily** | Involve operations, maintenance, process, and safety personnel in reviews and demos. |
| **Build around motivated individuals** | Cross-functional teams with controls, electrical, mechanical, and process expertise. |
| **Face-to-face conversation** | Co-located or frequent joint sessions, including walkdowns and joint test sessions. |
| **Working software is the primary measure of progress** | Verified behavior in simulation or on a bench, not percentage of drawings or code lines complete. |
| **Sustainable pace** | Avoid commissioning crunch by testing earlier, which reduces late-stage overload. |
| **Technical excellence and good design** | Modular, testable code, coding standards, and reviews. |
| **Simplicity** | Do the simplest control strategy that meets the requirement. |
| **Self-organizing teams** | Teams decide how to implement, within safety, quality, and standards constraints. |
| **Regular reflection and adjustment** | Retrospectives after sprints, FAT, SAT, and incidents. |

---

### Agile vs. Plan-Driven in Automation

| Dimension | Plan-driven (V-model / waterfall) | Agile | Typical hybrid choice |
| --- | --- | --- | --- |
| **Requirements** | Fixed early, formal change control | Evolve, prioritized backlog | Baseline core requirements, refine detail iteratively |
| **Hardware design** | Frozen before procurement | Hard to iterate | Freeze hardware and I/O early, leave logic detail flexible |
| **Logic development** | Written after design approval | Incremental, frequent feedback | Incremental logic delivery in sprints against frozen interfaces |
| **Testing** | Concentrated at FAT and SAT | Continuous | Continuous simulation tests plus formal FAT and SAT |
| **Documentation** | Comprehensive up front | Just enough, kept current | Generated documentation plus controlled formal deliverables |
| **Customer involvement** | At milestones | Continuous | Regular demos, plus contractual milestones |
| **Contract** | Fixed scope and price | Fixed time or capacity, flexible scope | Fixed price for baseline, managed change process for evolving scope |
| **Risk handling** | Up-front analysis | Early feedback surfaces risk | Early risk analysis plus early prototyping of high-risk items |
| **Safety lifecycle** | Prescribed phases and verification | Not inherently covered | Safety functions follow the prescribed lifecycle, others iterate |

```mermaid
flowchart LR
    A["Contract and Baseline Requirements"] --> B["Hardware and I/O Design Freeze"]
    B --> C["Iterative Logic Development (Sprints)"]
    C --> D["Continuous Simulation Testing"]
    D --> E{"Increment Accepted?"}
    E -- "No" --> C
    E -- "Yes" --> F["Integrated Release Candidate"]
    F --> G["Formal FAT"]
    G --> H["Installation and Commissioning"]
    H --> I["Formal SAT"]
    I --> J["Handover and Operation"]
    J --> K["Backlog: Improvements and Changes"]
    K --> C
```

---

### Where Agile Fits and Where It Does Not

| Activity | Agile suitability | Reasoning |
| --- | --- | --- |
| Control logic and sequences | High | Cheap to change, testable in simulation |
| HMI / SCADA screens | High | Visual, benefits from rapid operator feedback |
| Reports, dashboards, data integration | High | Close to conventional software work |
| Library and function block development | High | Reusable, unit-testable |
| Alarm configuration and tuning | Medium | Benefits from iteration, but needs rationalization discipline |
| Simulation and digital twin models | High | Software artifacts with fast feedback |
| Process control tuning | Medium | Iterative by nature, but limited by plant availability |
| Network architecture | Medium | Design decisions have wide impact. Iterate in planning, then freeze |
| Electrical and panel design | Low | Procurement and fabrication lead times |
| Mechanical and field installation | Low | Physical and costly to change |
| Safety instrumented functions | Low to Medium | Governed by a prescribed lifecycle with formal verification |
| Regulated or validated systems | Medium | Agile possible within a validation framework, with documented evidence |
| Site commissioning | Low | Constrained by plant schedule, but benefits from prior virtual commissioning |

---

### Agile Frameworks Adapted to Automation

#### Scrum

Scrum's roles, events, and artifacts can be adapted:

| Scrum element | Automation adaptation |
| --- | --- |
| **Product Owner** | A process or operations representative who owns the backlog and priorities. May need support from a project engineer for contractual scope. |
| **Scrum Master** | Facilitates the process, removes impediments such as simulator access or licensing. |
| **Developers** | Cross-functional team: controls engineers, HMI developers, test engineers, and where available electrical and process specialists. |
| **Sprint (2 to 4 weeks)** | Produces a tested logic increment, demonstrated on a simulator or bench. |
| **Sprint planning** | Selects backlog items consistent with the hardware baseline and interface definitions. |
| **Daily scrum** | Short synchronization that includes dependencies on hardware delivery, panel build, and vendor information. |
| **Sprint review** | Demonstration to operations, process, maintenance, and quality stakeholders. |
| **Retrospective** | Improves the team's process, including test and tool problems. |
| **Definition of Done** | Includes peer review, passing tests, documentation updated, and no regression, plus safety review where applicable. |

Two-week and four-week sprints are common in practice, but the right length depends on the team's ability to produce a verified increment. Sprints shorter than the time needed to run the test suite are not workable.

#### Kanban

Kanban suits **maintenance and support** work, where requests arrive unpredictably: fault fixes, small enhancements, and operator requests.



```
| Backlog | Analysis | Develop | Review | Test (Sim) | Approved for Deploy | Done |
|---------|----------|---------|--------|------------|---------------------|------|
| WIP: -  | WIP: 2   | WIP: 3  | WIP: 2 | WIP: 2     | WIP: 3              |  -   |
```

Features that fit automation:

- **WIP limits** prevent half-finished changes from accumulating on live systems.
- **Explicit policies** per column, such as "Approved for Deploy" meaning an approved change request exists.
- **Classes of service**, such as an expedite lane for emergency changes with their own rules.
- **Flow metrics** (lead time, throughput) that reveal bottlenecks such as review or test bench availability.

#### Extreme Programming Practices

| XP practice | PLC adaptation |
| --- | --- |
| **Test-driven development (TDD)** | Write a unit test for a function block before implementing it, using a PLC test framework or simulator. |
| **Pair programming** | Two engineers on complex sequences, safety-adjacent logic, or unfamiliar platforms. |
| **Continuous integration** | Automated lint, compile, unit, and simulation tests on every merge. |
| **Refactoring** | Improve structure while tests protect behavior. |
| **Collective code ownership** | Shared standards and reviews so any engineer can modify a module. |
| **Coding standards** | Enforced naming, structure, and prohibited constructs. |
| **Small releases** | Frequent integration and bench deployment of small increments. |
| **Simple design** | Avoid speculative generality in logic. |

#### Scaled and Hybrid Frameworks

Large projects with multiple disciplines sometimes use scaled approaches (for example SAFe or LeSS) or stage-gate hybrids. Stage-gate hybrid models place agile iterations **inside** stages whose boundaries are formal gates (such as design freeze, FAT readiness, and SAT readiness). Their suitability depends on organization size and contractual structure.

---

### Writing Requirements as Stories for Automation

Standard user stories can be extended for control systems by including **the operating conditions, failure behavior, and safe state**.

**Example**



```
Story ID: US-042
As an operator, I want the transfer pump to stop automatically when the
destination tank reaches the high level, so that the tank does not overflow.

Acceptance criteria (testable):
  AC1: With the pump running, when TankLevel >= HighOffLevel, PumpCmd becomes FALSE
       within one scan.
  AC2: The pump cannot restart until TankLevel <= LowOnLevel.
  AC3: If the level sensor is faulted (bad quality), PumpCmd is FALSE and a
       sensor fault alarm is raised.
  AC4: The high-level stop event is logged with timestamp and tag values.
  AC5: The behavior is verified in simulation scenarios SIM-042-A to SIM-042-C.

Constraints:
  - Independent high-high level trip (hardwired) is out of scope and unchanged.
  - Safety classification: none (non-safety function).
Traceability: REQ-014, CR-2026-0142
```

Recommended additions for automation stories:

- **Safe state** and behavior on loss of power, communication, or sensor.
- **Modes** in which the behavior applies (manual, automatic, maintenance).
- **Interfaces** to other systems (HMI, SCADA, MES, historian).
- **Safety classification** and whether a prescribed safety process applies.
- **Verification method**: unit test, simulation, FAT, SAT, or inspection.

Stories describing safety functions should reference the formal safety requirement specification and should not replace it.

---

### Definition of Done for PLC Work

A shared Definition of Done converts quality expectations into a checklist. An example (adapt to your organization):

| Category | Criteria |
| --- | --- |
| **Code quality** | Follows coding standard, no new lint violations, peer reviewed |
| **Build** | Compiles cleanly for all target controllers |
| **Tests** | New and existing unit tests pass, simulation scenarios for the story pass, fault cases covered |
| **Integration** | Merged to the mainline, pipeline green |
| **Documentation** | Generated documents updated, block descriptions present, change reference included |
| **Traceability** | Story linked to requirement, commit, and test evidence |
| **Safety review** | If the story touches or neighbors a safety function, the required review is complete |
| **Operations review** | Demonstrated to the product owner or process representative |
| **Backup / baseline** | Release candidate tagged and archived |

A **Definition of Ready** for backlog items can complement it: requirements understood, acceptance criteria defined, I/O and interfaces known, and dependencies (hardware, vendor data) available.

---

### Technical Enablers

Agile iteration in automation is only sustainable with supporting engineering practices.

#### Version Control and Branching

A shared repository with small, frequent merges prevents divergent project copies. Short-lived feature branches tied to backlog items, with reviews before merge, support collaborative work. Binary project formats complicate this, so teams often use text-based sources or exports, modular libraries, and file locking where merging is impractical. Capabilities vary by vendor and version.

#### Modular, Reusable Design

Small function blocks with clean interfaces permit parallel work, unit testing, and reuse across sprints. Standardized equipment modules, control modules, and state models (for example, patterns aligned with ISA-88 for batch or PackML for packaging) reduce effort and uncertainty.

#### Continuous Integration

Every merge triggers compile, static analysis, unit tests, and simulation tests. The pipeline provides the evidence that each increment is safe to keep. Deployment to a test bench can be automatic. Deployment to a production controller remains a controlled, approved activity.

#### Simulation and Virtual Commissioning

Simulation is the main way to obtain physical-world feedback early:

| Level | Description | Use |
| --- | --- | --- |
| **Model-in-the-loop** | Logic and plant model in a modeling environment | Early concept validation |
| **Software-in-the-loop (SIL)** | Compiled PLC program on a soft or emulated controller with a plant model | Sprint-level integration tests |
| **Hardware-in-the-loop (HIL)** | Real controller with simulated field I/O | Timing, fieldbus, and firmware behavior |
| **Virtual commissioning** | PLC logic tested against a 3D or physics-based machine model | Sequence validation, collision and interlock checks before installation |

Simulation provides evidence of consistency with the model. It does not prove behavior on the real plant, so model fidelity should be stated and commissioning tests retained.

#### Automated Documentation

Generating tag lists, I/O lists, block references, and release notes from sources keeps documentation current with each increment and reduces documentation overhead, which is a common objection to agile in regulated settings.

#### Change Management Integration

Agile does not remove change control. Backlog items that alter production systems should map to change requests, and approved items are implemented, verified, and recorded in an audit trail. A lightweight classification (standard, normal, emergency) lets low-risk changes flow quickly while preserving rigor for high-risk ones.

---

### Test-Driven Development for PLC Logic

TDD follows a red-green-refactor cycle:

1. **Red**: write a failing test that expresses a requirement.
2. **Green**: write the simplest logic that makes the test pass.
3. **Refactor**: clean up the code while keeping tests green.

**Example**

Step 1, the test (written first):

```iecst
PROGRAM PRG_Test_Debounce
VAR
    sut   : FB_Debounce;
    ok    : BOOL;
END_VAR

// T01: output stays FALSE until the input is stable for 3 scans
sut(In := TRUE, StableScans := 3);  ok := F_Assert(sut.Out = FALSE, 'T01 scan 1 no output');
sut(In := TRUE, StableScans := 3);  ok := F_Assert(sut.Out = FALSE, 'T02 scan 2 no output');
sut(In := TRUE, StableScans := 3);  ok := F_Assert(sut.Out = TRUE,  'T03 scan 3 output');

// T04: a single glitch resets the counter
sut(In := FALSE, StableScans := 3); ok := F_Assert(sut.Out = FALSE, 'T04 glitch clears output');
```

Step 2, the implementation (written to make tests pass):

```iecst
FUNCTION_BLOCK FB_Debounce
VAR_INPUT
    In          : BOOL;
    StableScans : INT := 3;
END_VAR
VAR_OUTPUT
    Out : BOOL;
END_VAR
VAR
    count : INT := 0;
END_VAR

IF In THEN
    IF count < StableScans THEN
        count := count + 1;
    END_IF
ELSE
    count := 0;
END_IF

Out := (count >= StableScans);
```

Here `F_Assert` stands for a framework or helper assertion function. Concrete test frameworks (for example TcUnit for TwinCAT or CODESYS Test Manager) use different syntax, so adapt to your platform.

**Output**



```
tests=4 failed=0 errors=0 skipped=0
GATE PASSED
```

TDD works best for **logic with clear input-to-output behavior**. It is harder for logic tightly coupled to physical I/O, timing, and process dynamics, which is why designing for testability (separating I/O mapping from logic and injecting time) matters.

---

### Iteration Planning Example

A hypothetical packaging line project with fixed hardware and a six-sprint logic schedule. All values are illustrative.

| Sprint | Goal | Deliverable (verified in simulation) |
| --- | --- | --- |
| 0 | Foundations | Repository, CI pipeline, coding standard, equipment module template, I/O list baseline |
| 1 | Infeed and conveyors | Conveyor control modules, start/stop sequences, jam detection |
| 2 | Filling station | Fill sequence, recipe handling, weight check logic |
| 3 | Capping and labeling | Station sequences, reject logic |
| 4 | Line coordination | Line modes, start-up and shut-down sequences, fault propagation |
| 5 | HMI and alarms | Operator screens, alarm set, reporting |
| 6 | Hardening | Regression, fault injection, FAT preparation |
| FAT | Formal verification | Formal FAT with customer using the release candidate |
| SAT | Site verification | Commissioning and site acceptance |

```mermaid
gantt
    title Hybrid Automation Project (illustrative)
    dateFormat  YYYY-MM-DD
    axisFormat  %b %d
    section Plan-driven
    Requirements baseline and HW freeze :a1, 2026-01-05, 21d
    Panel build and procurement         :a2, after a1, 56d
    section Agile logic work
    Sprint 0 Foundations                :b0, 2026-01-26, 14d
    Sprint 1 Infeed                     :b1, after b0, 14d
    Sprint 2 Filling                    :b2, after b1, 14d
    Sprint 3 Capping and labeling       :b3, after b2, 14d
    Sprint 4 Line coordination          :b4, after b3, 14d
    Sprint 5 HMI and alarms             :b5, after b4, 14d
    Sprint 6 Hardening                  :b6, after b5, 14d
    section Verification
    Formal FAT                          :c1, after b6, 10d
    Site installation and SAT           :c2, after c1, 21d
```

---

### Handling Safety and Regulated Work

#### Functional Safety

Safety instrumented functions and safety-related control are governed by standards such as IEC 61508 and IEC 61511 (process industry) and machinery standards such as ISO 13849 and IEC 62061. These prescribe lifecycle phases, verification and validation, independence, and documentation. Agile practices can support such work (for example, early reviews and automated checks) but **cannot replace** required lifecycle activities.

Practical guidance:

- Keep safety logic in clearly separated, protected code with mandatory independent review.
- Define the safety requirement specification before implementing safety logic, and treat it as a controlled baseline.
- Use agile iteration for the surrounding non-safety logic, not for relaxing safety verification.
- Treat any change to safety logic as requiring impact analysis, re-verification, and approvals according to your functional safety procedures.
- Retain evidence (reviews, tests, signatures) as part of the safety lifecycle record.

Some functional safety standards describe iterative development in principle, and how much iteration is acceptable is a matter for your functional safety assessor and applicable procedures.

#### GxP and Other Regulated Environments

In validated systems (for example FDA-regulated manufacturing), agile can operate within a validation framework. Frameworks such as GAMP 5 (including its second edition, which discusses iterative approaches) describe risk-based lifecycle models. Common practices:

- Formal user requirements and a validation plan define scope and approach.
- Iterations produce verified increments with retained evidence.
- Formal change control governs anything that affects the validated state.
- Final validation or qualification steps remain controlled and approved.
- Electronic records and signatures follow your quality system (for example 21 CFR Part 11 or EU Annex 11 expectations).

Consult your quality unit on what evidence regulators and customers will accept from iterative work.

---

### Contracts and Commercial Models

Automation projects are frequently delivered under fixed-price, fixed-scope contracts, which conflicts with fully flexible agile scope.

| Contract model | Description | Fit with agile |
| --- | --- | --- |
| **Fixed price, fixed scope** | Defined deliverables and price | Difficult. Requires a disciplined change request process and stable requirements. |
| **Fixed price with managed change** | Baseline price with agreed process for adding or swapping scope | Workable hybrid |
| **Time and materials** | Pay for effort | Good fit, but customers may want cost limits |
| **Capped T&M / target cost** | Effort-based with ceiling or shared gain and pain | Good fit with transparency |
| **Phased contracts** | Separate contracts per phase (design, build, commission) | Good fit, allows learning between phases |
| **Prioritized scope** | Must-have, should-have, could-have items with flexible lower tiers | Good fit, protects essentials |

An effective approach is to **fix what is expensive to change** (hardware, interfaces, safety scope, milestones) and keep detail of logic behavior and HMI flexible within defined boundaries.

---

### Team Structure and Roles

| Role | Responsibility |
| --- | --- |
| **Product owner / process representative** | Defines priorities and accepts increments. Understands the process. |
| **Controls engineers** | Develop and test logic, libraries, and sequences. |
| **HMI / SCADA developer** | Builds screens, alarms, and data integration. |
| **Test engineer** | Builds simulation models, test scenarios, and test automation. |
| **Electrical / hardware engineer** | Owns panel and field design, I/O definition, and hardware baselines. |
| **Functional safety engineer** | Owns the safety lifecycle and reviews safety-related changes. |
| **Operations / maintenance representatives** | Provide feedback in reviews and define operational needs. |
| **Quality / validation (where applicable)** | Ensures evidence and records meet regulatory expectations. |
| **Process / project manager** | Handles contract, schedule, risk, and cross-discipline coordination. |

Cross-functional collaboration is especially important because many automation defects originate at **interfaces** between disciplines (for example mismatched I/O assignments between electrical drawings and PLC code).

---

### Agile Practices Across the Project Lifecycle

| Phase | Agile-compatible practices |
| --- | --- |
| **Concept and requirements** | Story mapping with operations, early prototypes (HMI mock-ups), risk-driven spikes for uncertain technologies |
| **Design** | Interface-first design, modular architecture, early definition of equipment modules, design reviews |
| **Development** | Sprints or Kanban flow, pair work, CI, TDD, regular demos |
| **Integration and test** | Continuous simulation, bench integration, regression suites, fault-injection scenarios |
| **FAT** | Formal acceptance from a release candidate, with issues entering the backlog |
| **Installation and commissioning** | Short feedback loops on site, daily planning meetings, issue triage with prioritized backlog |
| **SAT and handover** | Formal verification, baseline archival, documentation handover |
| **Operation and maintenance** | Kanban for support and improvements, continuous improvement with operator feedback |

#### Commissioning with Agile Techniques

On site, time and access are scarce. Useful techniques:

- Pre-test as much as possible with virtual commissioning to reduce on-site debugging.
- Hold short daily coordination meetings covering permits, shutdown windows, and priorities.
- Maintain a **visible issue board** with severity and ownership.
- Keep a disciplined configuration process for online changes, with uploads and commits immediately afterward so the repository matches the controller.
- Hold a brief retrospective after commissioning phases to capture lessons.

---

### Metrics

Use metrics to learn and adjust, not to rank individuals. Metrics can be gamed, so combine several and interpret with context.

| Metric | Definition | Use |
| --- | --- | --- |
| **Sprint goal achievement** | Fraction of sprints meeting their goal | Planning realism |
| **Velocity** | Completed story points (or items) per sprint | Forecasting, not performance comparison |
| **Cycle time / lead time** | Time from starting or requesting work to completion | Flow efficiency |
| **Throughput** | Items completed per period | Capacity |
| **Defect escape rate** | Defects found after a stage / total defects | Test effectiveness |
| **FAT / SAT punch list size** | Open issues at acceptance | Quality of integrated delivery |
| **Change failure rate** | Deployed changes requiring rollback or hotfix / total deployed | Verification quality |
| **Test coverage (POU or requirement level)** | Share of units or requirements with automated tests | Test gaps |
| **Technical debt indicators** | Lint violations, code duplication, undocumented elements | Maintainability |

$$\text{Velocity} = \frac{\sum \text{story points completed in sprint}}{1\ \text{sprint}}$$



$$\text{Average velocity}=\frac{1}{n}\sum_{i=1}^{n} v_i$$



$$\text{Forecast sprints remaining}\approx\frac{\text{Remaining backlog points}}{\text{Average velocity}}$$

Story points are relative estimates, so velocity is meaningful only within one team over time. The forecast is a rough planning aid whose reliability depends on stable team composition and consistent estimation.

---

### Risks and Mitigations

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Hardware dependency** | Logic cannot be tested without devices | Simulation, HIL benches, early procurement of critical devices, stub interfaces |
| **Late hardware changes** | Mechanical or electrical changes invalidate logic | Early design freeze, interface agreements, change control |
| **Scope creep** | Flexibility becomes unbounded additions | Prioritized backlog, contract change process, product owner discipline |
| **Insufficient documentation** | "Working software over documentation" misread | Generated documentation, Definition of Done includes documentation |
| **Safety erosion** | Iterative speed reduces rigor on safety functions | Separate safety lifecycle, mandatory reviews, protected code paths |
| **Unrealistic simulation** | Model hides real-plant problems | State model limits, validate models against plant data, retain commissioning tests |
| **Shared resource contention** | Few benches, licenses, or simulators | Scheduling, bench locking, additional virtual instances |
| **Cultural resistance** | Teams or customers accustomed to waterfall | Pilot on a low-risk project, early demos, executive support, training |
| **Customer unavailability** | Product owner cannot attend reviews | Delegate authority, schedule demos in advance, record decisions |
| **Integration surprises** | Late discovery of interface mismatches | Continuous integration, interface-first design, early end-to-end slices |
| **Technical debt** | Speed produces tangled logic | Refactoring time in each sprint, standards, reviews |

---

### Adoption Roadmap

| Level | Characteristics | Typical Actions |
| --- | --- | --- |
| **0: Ad hoc** | Individual practices, no shared process | Establish version control and naming conventions |
| **1: Visible work** | Backlog and board in use, regular reviews | Introduce a Kanban board, WIP limits, and review sessions |
| **2: Iterative delivery** | Sprints or cycles with demos | Adopt iterations, Definition of Done, retrospectives |
| **3: Engineering discipline** | CI, automated tests, simulation | Build pipelines, test frameworks, plant models |
| **4: Integrated hybrid** | Agile logic work inside stage gates with formal FAT and SAT | Align contracts, safety lifecycle, and change management |
| **5: Continuous improvement** | Metrics-driven tuning, reusable libraries, virtual commissioning at scale | Invest in digital twins, library governance, and coaching |

Start with a **pilot**: a bounded subsystem or a small project, a cross-functional team, and a clear retrospective at the end. Expand once the team has data on what worked.

---

### Common Pitfalls

- **Treating agile as an excuse for no design or documentation.** Interfaces, architecture, and safety requirements still need deliberate definition.
- **Applying sprint cycles to work that cannot be verified within a sprint**, such as hardware fabrication, producing incomplete "increments".
- **Using agile ceremonies without technical practices**, so iterations produce unverified code and late surprises.
- **Letting safety functions follow the same lightweight process as convenience logic.**
- **Underestimating integration across disciplines**, where electrical, mechanical, and controls work diverge.
- **Over-trusting simulation results** and skipping thorough FAT and SAT.
- **No product owner**, or one without authority, causing stalled decisions.
- **Changing requirements without change control** on live or validated systems.
- **Pressure to deploy every iteration to production**, when production deployment must follow approval and operational windows.
- **Neglecting technical debt**, which makes late-stage changes expensive.
- **Using velocity as a performance target**, which encourages inflated estimates.
- **Ignoring the customer's contract and procurement realities**, leading to conflict between flexible scope and fixed-price obligations.
- **Skipping retrospectives**, so the same problems recur sprint after sprint.
- **Assuming one framework fits every project.** Choose and tailor practices to project risk, size, and constraints.

---

**Conclusion**

Agile methods in automation projects deliver the most value when applied selectively: short feedback loops, modular design, continuous integration, simulation, and automated testing for logic, HMI, and data work, combined with plan-driven discipline for hardware, safety functions, regulated validation, and formal acceptance. The workable model is a hybrid in which baseline requirements, interfaces, and safety scope are fixed early, logic is developed and verified in increments, and formal FAT and SAT confirm the whole system. Success depends on technical enablers (version control, testable architecture, simulation), a clear Definition of Done, cross-discipline collaboration, and integration with change management. Productivity and quality benefits depend on the organization, the contract model, and the process under control, so pilot the approach, measure the results locally, and confirm safety and regulatory obligations with your functional safety and quality functions.

**Related Topics**

- Continuous integration for PLC projects
- Automated documentation generation
- Change management and audit trails
- Backup and archive strategies
- Unit testing and test-driven development for IEC 61131-3
- Virtual commissioning and digital twins
- Hardware-in-the-loop test bench design
- Functional safety lifecycle (IEC 61508, IEC 61511, ISO 13849)
- Computerized system validation and GAMP 5 iterative approaches
- Modular design with ISA-88, PackML, and equipment module templates
- Requirements engineering and traceability for control systems
- Commercial and contract models for iterative automation delivery
- Library management and reusable function block governance