## Risk Identification for Hardware-Software Co-Development

### Overview

Risk identification for hardware-software co-development addresses the distinct failure modes that arise when mechanical, electrical, firmware, and software subsystems are developed in parallel under agile iteration. Unlike pure software risk (largely confined to logical/functional defects), co-development risk includes physical fabrication risk, timing/integration risk across disparate development cadences, and compounding risk where a defect in one domain masks or amplifies a defect in another. Systematic risk identification surfaces these before they manifest as late-stage integration failures.

### Why Co-Development Risk Differs from Pure Software Risk

**Key Points**

- Software risk is typically discovered and resolved within a single fast iteration loop (write code, run tests, observe failure); hardware risk often is not discoverable until a physical artifact exists, meaning the feedback loop for a subset of risks is measured in days-to-weeks rather than minutes
- Cross-domain risks are frequently invisible to single-discipline review: a mechanical design reviewed only by mechanical engineers may pass review while containing an assumption about electrical clearance or thermal dissipation that only an electrical engineer would flag
- Compounding risk is common: a firmware timing assumption combined with a mechanical tolerance stack-up can produce a failure mode neither discipline would predict examining their own domain in isolation

### Risk Categories in Hardware-Software Co-Development

| Category | Description | Example |
| --- | --- | --- |
| Physical fabrication risk | Risk that a designed part cannot be manufactured as specified, or is manufactured out of tolerance | Machined part tolerance stack-up exceeds acceptable clearance |
| Interface/integration risk | Risk that two independently developed modules fail to interoperate correctly when combined | Firmware assumes 5V logic; delivered board uses 3.3V |
| Timing/synchronization risk | Risk arising from mismatched development or execution cadences across domains | Control loop timing assumption invalid once real actuator latency is measured |
| Supply chain/procurement risk | Risk that a required component becomes unavailable, delayed, or substituted | Long-lead sensor component backordered past planned integration date |
| Environmental/operational risk | Risk that real-world operating conditions differ from design assumptions | Sensor calibration invalid outside a narrower-than-assumed temperature range |
| Safety risk | Risk of harm to personnel or equipment from system behavior | Uncontrolled actuator motion during a fault condition |
| Compounding/emergent risk | Risk arising from interaction between two individually acceptable design choices | Combined mechanical tolerance and firmware timing margin insufficient together |

```mermaid
flowchart TD
    A[Mechanical Risk] --> E[Compounding Risk]
    B[Electrical Risk] --> E
    C[Firmware/Timing Risk] --> E
    D[Software/Perception Risk] --> E
    E --> F[Emergent System-Level Failure]
```

### Risk Identification Techniques

#### 1. Cross-Disciplinary Risk Reviews

**Key Points**

- Risk identification sessions should include representatives from every discipline touching a given subsystem, since single-discipline risk reviews systematically miss cross-boundary risks by construction
- A useful facilitation technique is asking each discipline to identify assumptions their design makes *about another discipline's deliverable*, since unstated cross-discipline assumptions are a primary source of integration risk

#### 2. Failure Mode and Effects Analysis (FMEA)

**Key Points**

- FMEA systematically enumerates potential failure modes for each component/module, their potential effects, likelihood, severity, and detectability, producing a prioritized risk register rather than an unranked list of concerns
- FMEA is most valuable when applied across the mechanical-electrical-software boundary explicitly, not run as three separate single-discipline exercises, since interface failure modes are otherwise systematically excluded from all three
- A Risk Priority Number (commonly severity × occurrence × detectability) provides a lightweight quantitative ranking to focus mitigation effort on the highest-priority failure modes first [Inference — the specific weighting/scoring scale used varies by organization and there is no single universally mandated numeric standard]

#### 3. Pre-Mortem Exercises

Before a sprint or milestone begins, the team explicitly imagines that the milestone has failed and works backward to identify plausible causes, surfacing risks that forward-looking planning discussions tend to omit due to optimism bias.

#### 4. Tolerance Stack-Up Analysis

**Key Points**

- Mechanical tolerance stack-up analysis calculates the cumulative effect of individual component tolerances on an assembly's overall fit, surfacing risk that individually-acceptable part tolerances combine into an unacceptable overall clearance or interference
- This analysis should be cross-checked against electrical and firmware assumptions that depend on the mechanical fit (e.g., a connector mating assumption, a sensor alignment tolerance affecting calibration accuracy)

#### 5. Long-Lead Item and Supply Chain Risk Mapping

**Key Points**

- Every component with a lead time longer than a sprint cycle should be flagged explicitly and tracked against the schedule risk it introduces, since a single long-lead component can become the critical-path risk for an entire integration milestone
- Supply chain risk identification benefits from tracking not just the primary vendor's lead time but the existence (or absence) of a qualified second source, since single-source dependencies carry materially higher supply risk

### A Practical Risk Identification Workflow

```mermaid
flowchart LR
    A[Cross-Disciplinary Risk Workshop] --> B[FMEA per Subsystem/Interface]
    B --> C[Tolerance Stack-Up + Timing Analysis]
    C --> D[Supply Chain/Long-Lead Mapping]
    D --> E[Prioritized Risk Register]
    E --> F[Mitigation Assigned per Risk]
    F --> G[Tracked at Sprint/Integration Sync Cadence]
```

**Key Points**

- The output of risk identification should be a living risk register, not a one-time document, reviewed and updated at a regular cadence (commonly aligned with sprint planning or the integration sync ritual)
- Each risk register entry should specify: description, category, likelihood, impact, an assigned owner, and a mitigation or contingency plan — an unowned risk tends to receive no mitigation action regardless of how well it was identified

### Risk Register Example

| Risk | Category | Likelihood | Impact | Owner | Mitigation |
| --- | --- | --- | --- | --- | --- |
| Gripper mount tolerance stack-up may exceed clearance | Physical fabrication | Medium | High | Mechanical lead | Perform tolerance analysis before fabrication release |
| IMU driver assumes 400Hz output; vendor datasheet ambiguous on sustained rate | Interface/integration | Medium | Medium | Firmware lead | Bench-test sustained output rate before software integration |
| Custom PCB has 8-week lead time, no second source | Supply chain | Low | High | Program/technical lead | Order early in sprint runway; evaluate alternate qualified part |
| Control loop timing margin assumes negligible mechanical backlash | Compounding/emergent | Medium | High | Controls + mechanical leads | Joint review of backlash spec against controller timing budget |

### Integrating Risk Identification into Agile Ritual Cadence

**Key Points**

- Risk items identified during a cross-disciplinary risk review should feed directly into sprint planning's dependency mapping, since a risk with high likelihood and high impact often corresponds to a critical-path dependency requiring earlier attention or a contingency plan
- The cross-disciplinary retrospective ritual is a natural venue for reviewing whether previously identified risks materialized, refining the team's calibration of likelihood/impact estimates for future risk identification cycles
- New risks are frequently identified during hardware-software integration demos when real hardware behavior diverges from simulated or assumed behavior; these should be captured into the risk register immediately rather than treated only as one-off bugs

### Common Anti-Patterns

**Key Points**

- **Single-discipline risk reviews**: mechanical, electrical, and software teams each independently assessing "their" risks systematically misses interface and compounding risks that only appear when disciplines are considered jointly
- **Risk registers that are created once and never revisited**: risk profiles change as design matures; a stale risk register provides false confidence
- **No assigned owner per risk**: an identified but unowned risk typically receives no mitigation action, making identification without ownership assignment largely ineffective
- **Ignoring supply chain risk until a shortage actually occurs**: proactive long-lead and second-source risk mapping is significantly cheaper than reactive scrambling once a critical component becomes unavailable
- **Treating hardware integration demo failures as isolated bugs rather than risk register inputs**: a hardware-reality-vs-assumption mismatch discovered once is likely to recur in adjacent subsystems built on the same assumption, and should be tracked as a systemic risk, not just patched locally

**Related Topics**

- Requirements elicitation and management in agile robotics
- Managing dependencies between disciplines within a sprint
- Failure Mode and Effects Analysis (FMEA) methodology in depth
- Functional safety standards and hazard analysis for robotics
- Metrics and velocity tracking in hardware-inclusive agile teams
- Communication rituals for interdisciplinary agile teams