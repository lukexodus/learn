## ISO 13482 Personal Care Robot Safety


### Definition and Purpose

ISO 13482 ("Robots and robotic devices — Safety requirements for personal care robots") is the type C safety standard specifying design and risk-reduction requirements for robots intended to perform tasks contributing to the physical wellbeing of humans in non-medical, non-industrial personal-use contexts — homes, care facilities, and public/semi-public spaces occupied by non-expert users, including elderly individuals, people with disabilities, and members of the general public who have no operator training. Where ISO 10218 and ISO/TS 15066 address industrial and collaborative robots operating in workplace settings typically involving trained personnel, ISO 13482 addresses the substantially different hazard and user-population context of robots that physically interact with, carry, support, or operate in close and often unsupervised proximity to untrained members of the public.

Within a broader V&V program, ISO 13482's requirements drive the safety-related requirements and acceptance criteria for HIL fault injection, RIL-style testing with representative user interaction scenarios, and the field trial and ethical protocol considerations relevant to a system whose test population may include vulnerable users.

### Position in the Standards Hierarchy

$$\text{ISO 12100 (general risk assessment)} \rightarrow \text{ISO 13482 (Type C: personal care robots)}$$

ISO 13482 applies the same ISO 12100 risk assessment and three-step risk reduction methodology used across the machinery safety standards family, but is developed as an independent type C standard from ISO 10218, reflecting the fact that personal care robots' operating context, user population, and hazard profile differ sufficiently from industrial robotics that a separate, purpose-built standard was warranted rather than extending ISO 10218's industrial-workplace framework to cover them.

### Scope: Three Personal Care Robot Categories

ISO 13482 defines three categories of personal care robot, each with somewhat distinct hazard profiles and requirements:

```mermaid
flowchart TD
    PCR["Personal Care Robots (svg_diagram)"] --> MOB["Mobile Servant Robots<br/>(navigate and perform tasks<br/>autonomously in human environments)"]
    PCR --> PHY["Physical Assistant Robots<br/>(provide physical support,<br/>e.g., exoskeletons, mobility aids)"]
    PCR --> CARR["Person Carrier Robots<br/>(transport a human occupant,<br/>e.g., robotic wheelchairs, mobility scooters)"]
```

- **Mobile servant robots:** Robots that autonomously navigate and perform service tasks (delivery, cleaning, monitoring) within human-occupied environments, without physically supporting or carrying a person, but sharing space with untrained bystanders.
- **Physical assistant robots:** Robots that provide direct physical support to a user's body — including restraint-type assistants (supporting or restraining part of the body, e.g., rehabilitation devices) and exoskeleton-type assistants (worn devices augmenting or assisting human movement).
- **Person carrier robots:** Robots that physically transport a human occupant, such as robotic wheelchairs or automated mobility devices, where the "cargo" being moved is itself a human being — a hazard profile distinct from either of the other two categories since a malfunction directly and immediately threatens the occupant.

### Distinguishing Hazard Context from Industrial Robotics

| Factor | Industrial Robots (ISO 10218) | Personal Care Robots (ISO 13482) |
| --- | --- | --- |
| Typical user population | Trained operators, integrators, maintenance personnel | Untrained members of the public, including elderly, disabled, or vulnerable individuals |
| Operating environment | Controlled industrial workspace | Homes, care facilities, public spaces — highly variable and uncontrolled |
| Supervision | Often supervised or perimeter-safeguarded | Frequently unsupervised, unattended operation |
| Physical interaction intent | Often minimized or tightly controlled (collaborative exceptions per ISO/TS 15066) | Often the entire purpose of the robot (support, carrying, close proximity) |
| User ability to recognize/avoid hazards | Generally assumed higher, given training | Cannot be assumed; may be significantly reduced (elderly, cognitively impaired, or physically limited users) |

[Inference] This shift in assumed user capability and environmental control is generally understood as the central reason ISO 13482 could not simply extend the industrial robot safety framework: risk reduction measures that rely on a trained operator's judgment or a controlled workspace's perimeter safeguarding are far less dependable when the actual user population and environment cannot be assumed to share those characteristics.

### Key Risk Assessment Considerations Specific to ISO 13482

#### Reasonably Foreseeable Misuse by Vulnerable Users

Personal care robots must be assessed against a broader and more permissive definition of reasonably foreseeable misuse than industrial equipment, since the intended user population may include individuals with reduced cognitive capacity, limited mobility, sensory impairment, or unfamiliarity with the technology — meaning hazard identification must anticipate a wider range of unexpected user behavior than would be assumed for a trained industrial operator.

#### Unsupervised and Unattended Operation

Unlike a perimeter-safeguarded industrial cell, many personal care robot applications involve genuinely unsupervised operation with no safety personnel or trained supervisor present to intervene, placing greater reliance on inherent design safety and robust, self-contained protective functions (per the ISO 12100 three-step hierarchy's emphasis on inherently safe design) rather than on procedural or human-supervisory risk reduction measures.

#### Physical Contact as Intended Function, Not Exception

Where industrial and collaborative robot standards generally treat human contact as a hazard to be minimized or tightly controlled (as in ISO/TS 15066's power and force limiting), physical assistant and person carrier robots are specifically designed for sustained, intentional physical contact and support — requiring risk assessment approaches and mitigations oriented around safely enabling that contact rather than avoiding it, including consideration of prolonged contact pressure, restraint force limits, and fail-safe behavior if support is unexpectedly lost.

#### Environmental Variability

Homes and public spaces present far greater variability in flooring, obstacles, lighting, and layout than a controlled industrial cell, requiring personal care robot risk assessments to account for a substantially broader and less predictable range of operating conditions.

### Illustrative Hazard Categories by Robot Type

| Robot Type | Representative Hazards |
| --- | --- |
| Mobile servant | Collision with bystanders/obstacles, navigation failure near stairs/hazards, tip-over |
| Physical assistant (exoskeleton) | Unintended actuation, joint misalignment causing injury, loss of support during weight-bearing use |
| Physical assistant (restraint type) | Excessive restraint force, failure to release, pinch points |
| Person carrier | Loss of stability/tip-over with occupant aboard, uncontrolled acceleration/deceleration, failure of occupant restraint |

### Risk Reduction Approach

ISO 13482 applies the same ISO 12100 three-step risk reduction hierarchy, with emphasis shaped by the unsupervised-use context:

```mermaid
flowchart LR
    A["1. Inherently Safe Design<br/>(e.g., mechanical force limits,<br/>stability-preserving geometry)"] --> B["2. Safeguarding &<br/>Protective Functions<br/>(e.g., collision detection,<br/>fail-safe support release)"]
    B --> C["3. Information for Use<br/>(user instructions, training materials)<br/>(reduced reliability given<br/>untrained user population)"]
```

[Inference] Because the third step — information for use — is generally understood to be less reliable when the user population cannot be assumed to read, retain, or correctly apply instructions (a concern far more pronounced for a home-use elderly-care robot than a trained industrial operator), risk assessments under ISO 13482 are generally expected to place correspondingly greater weight on achieving adequate risk reduction through the first two steps rather than depending on the third.

### Verification and Validation Implications

- **Stability and tip-over testing:** For mobile servant and person carrier robots, physical testing (often analogous to the mechanical/endurance stress testing described elsewhere in this curriculum) verifies stability margins under worst-case loading, terrain, and dynamic maneuvering conditions.
- **Force/restraint limit verification:** For physical assistant robots, verification methodology closely parallels the power-and-force-limiting verification approach used for collaborative industrial robots under ISO/TS 15066, adapted to the specific contact and restraint scenarios relevant to assistive use.
- **Unsupervised-operation fault response verification:** HIL fault injection campaigns for personal care robots must specifically verify safe behavior under fault conditions when no supervisory intervention can be assumed — e.g., confirming a physical assistant robot fails to a safe, supportive state rather than an abrupt release if a sensor or actuator fault occurs mid-support.
- **User interaction and human factors validation:** Given the vulnerable and untrained user population, validation activities may include representative user interaction studies, informed by the same informed-consent and risk-minimization ethical principles discussed under Ethical and Safety Protocols for Physical Testing, with particular attention warranted given the potential vulnerability of the participant population.

### Example: Risk Assessment Entry for a Physical Assistant Robot (Conceptual)

| Field | Example Content |
| --- | --- |
| Hazard | Unexpected loss of support during sit-to-stand assistance |
| Severity | High (fall injury risk, particularly for elderly users) |
| Exposure | Frequent (routine daily use) |
| Risk reduction: Step 1 | Mechanical design ensuring fail-safe locking of support mechanism on power loss |
| Risk reduction: Step 2 | Redundant sensing of support engagement; automatic safe-hold on fault detection |
| Risk reduction: Step 3 | User/caregiver instruction on proper positioning before use |
| Residual risk | Low; documented in risk assessment record |

### Advantages

- Provides a purpose-built safety framework addressing the distinct hazard profile, user population, and operating environment of personal care robots, rather than requiring an imperfect adaptation of industrial robot safety standards.
- Explicit categorization into mobile servant, physical assistant, and person carrier types allows risk assessment and requirements to be tailored to each category's specific hazard characteristics.
- Directly acknowledges the reduced reliability of the "information for use" risk reduction step for untrained, potentially vulnerable users, pushing emphasis toward more robust inherent design and safeguarding measures.
- Builds on the same ISO 12100 foundation as other machinery safety standards, maintaining methodological consistency across the broader standards family.

### Limitations

- The breadth and variability of the intended operating environment (homes, public spaces) makes exhaustive hazard identification and environmental characterization inherently more difficult than for a controlled industrial workspace, closely paralleling the long-tail edge-case identification challenge discussed elsewhere in this curriculum.
- Verification involving vulnerable user populations (elderly, disabled individuals) raises ethical and practical complexities beyond those typically encountered in industrial robot safety validation, requiring careful integration with human-subjects ethical protocols.
- As with other type C standards in this family, ISO 13482 does not eliminate the need to apply ISO 12100's general risk assessment principles; it supplements rather than replaces that underlying process.
- [Unverified] The specific relationship, scope boundaries, and any overlapping applicability between ISO 13482 and other robot safety standards for borderline applications (e.g., a robot used in both a care-facility and light-industrial-adjacent context) may require case-by-case interpretation and should be confirmed against current standard guidance for any specific program.

### Related Standards and Practices

- **ISO 12100:** Provides the underlying general risk assessment and three-step risk reduction methodology that ISO 13482 applies specifically to personal care robots.
- **ISO 10218-1 / ISO 10218-2 and ISO/TS 15066:** Address the related but distinct industrial and collaborative robot context; verification methods for force/pressure limiting and safety-rated stop functions developed for those standards are often methodologically relevant, adapted to the personal care context.
- **IEC 60601 series (medical electrical equipment):** Relevant where a personal care robot's functionality overlaps with medical device classification, a boundary that may require separate regulatory consideration beyond ISO 13482 alone. [Unverified] Applicability depends on the specific device's regulatory classification in the relevant jurisdiction.
- **Ethical and Safety Protocols for Physical Testing:** Directly informs the human-participant testing considerations relevant to validating personal care robots with representative (and potentially vulnerable) user populations.

**Next Steps**

- ISO 12100 Risk Assessment for Machinery
- ISO 10218-1 and ISO 10218-2 Industrial Robot Safety
- ISO/TS 15066 Collaborative Robot Requirements
- Ethical and Safety Protocols for Physical Testing
- Fault Injection in HIL Environments
- Environmental and Endurance Stress Testing
- Failure Mode, Effects, and Diagnostic Coverage Analysis (FMEDA)