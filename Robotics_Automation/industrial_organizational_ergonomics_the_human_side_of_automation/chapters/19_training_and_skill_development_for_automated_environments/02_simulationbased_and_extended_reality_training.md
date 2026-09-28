## Simulation-Based and Extended Reality Training


### Definition and Conceptual Foundation

Simulation-based training uses a representative but artificial task environment — ranging from low-fidelity part-task trainers to full-mission simulators — to develop and assess operator competencies without the cost, risk, or availability constraints of training on the live operational system. Extended reality (XR) training refers specifically to simulation delivered through immersive technologies: virtual reality (VR, fully synthetic immersive environment), augmented reality (AR, digital overlays on the physical environment), and mixed reality (MR, digital objects that interact with the physical environment), which have substantially expanded simulation-based training's practical reach and cost profile in recent years.

This item connects directly to the fidelity concepts introduced in the iterative prototyping and HITL evaluation item earlier in this syllabus: the same fidelity dimensions (interface, functional/behavioral, interaction/environmental) that govern prototype evaluation design also govern training simulator design, since both share the underlying requirement that training or evaluation scenarios must adequately represent the conditions under which the trained competency will actually be exercised.

### Fidelity and Training Transfer

The central design question in simulation-based training is **transfer of training** — the degree to which competency developed in the simulated environment actually improves performance in the real operational environment. Transfer is not a simple linear function of fidelity; the training and human-factors literature (notably work by Eduardo Salas and colleagues on simulation-based training) identifies several important nuances:

- **Fidelity should match the specific competency being trained, not be maximized uniformly**: A procedural-sequence training goal may require high functional fidelity but tolerate low visual fidelity, while a perceptual-discrimination training goal (e.g., recognizing a specific fault signature) may require high visual/sensory fidelity but tolerate simplified procedural context — directly paralleling the "fidelity should match the evaluation question" principle from the prototyping item.
- **Negative transfer risk**: A simulator that is *inaccurately* high-fidelity in some dimension (e.g., control dynamics that superficially resemble but do not match the real system) can train incorrect motor patterns or mental models that impair, rather than improve, real-world performance — a documented risk distinct from simply "insufficient" fidelity.
- **Psychological vs. physical fidelity**: Physical fidelity (how closely the simulator resembles the real system's appearance and controls) is distinct from psychological fidelity (how closely the simulated task engages the same cognitive and perceptual processes as the real task); psychological fidelity is frequently the more important determinant of transfer for judgment- and decision-based competencies, even when physical fidelity is comparatively low.

**Key Points**

- Given the qualitative competency shift toward supervisory/oversight and exception-diagnosis skill documented in the deskilling/upskilling item, simulation-based training for automated environments must specifically include simulated automation *failure and degraded-mode scenarios*, not only nominal operation, since manual-recovery competency (identified as a key automation-specific competency domain in the training needs analysis item) can only be developed and assessed under conditions that actually require recovery.
- XR technologies have substantially lowered the cost and logistical barrier to environmental-fidelity training relative to physical full-mission simulators, but do not automatically confer psychological fidelity; poorly designed XR scenarios can achieve high visual immersion while failing to engage the actual judgment and decision processes the real task requires.
- Simulation-based training is the primary practical mechanism for addressing the vigilance-decrement and skill-decay dimensions of the out-of-the-loop performance problem (first chapter of this syllabus) in a controlled, repeatable setting, since these phenomena are otherwise difficult to train against without exposing operators to real automation failures.

### Simulation Fidelity and Training Design Flow

```mermaid
flowchart TD
    A[Training needs analysis identifies target competency] --> B{Competency type}
    B -->|Procedural/motor sequence| C[Prioritize functional/behavioral fidelity]
    B -->|Perceptual discrimination/fault recognition| D[Prioritize sensory/visual fidelity]
    B -->|Judgment/decision-making under automation failure| E[Prioritize psychological fidelity and scenario realism]
    C --> F[Select simulation platform and fidelity level]
    D --> F
    E --> F
    F --> G[Include nominal AND degraded-mode/failure scenarios]
    G --> H[Assess transfer via performance on representative real-task criteria]
    H --> I{Transfer adequate}
    I -->|No| J[Diagnose fidelity mismatch or negative-transfer risk]
    J --> F
    I -->|Yes| K[Deploy training program]
```

### XR Modality Comparison

| Modality | Environmental Representation | Typical Use Case | Key Limitation |
| --- | --- | --- | --- |
| Virtual Reality (VR) | Fully synthetic immersive environment | Rare/hazardous scenario training, spatial/procedural training, full-mission rehearsal | Motor/haptic fidelity for fine manipulation tasks remains limited relative to physical simulators |
| Augmented Reality (AR) | Digital overlay on real physical environment/equipment | On-the-job guided training, real-equipment familiarization with digital annotation | Overlay accuracy and real-world lighting/tracking conditions affect reliability |
| Mixed Reality (MR) | Digital objects interacting with physical environment | Hybrid procedural training combining real equipment with simulated hazard/fault conditions | Higher technical/cost complexity than VR or AR alone |
| Full-mission physical simulators | High-fidelity physical replica with functional controls | High-stakes domains (aviation, nuclear, maritime) requiring maximum physical and functional fidelity | High cost and limited scalability/availability relative to XR alternatives |

### Example

Nuclear power plant operator training, a domain with an established simulation-based training tradition predating XR technology, illustrates the fidelity-matching principle directly: full-scope, high-physical-fidelity control-room simulators are used specifically for high-stakes procedural and emergency-response competency (where control-panel layout accuracy and functional system-response behavior are safety-critical), while lower-cost VR modules are increasingly used for spatial familiarization and initial procedural walkthroughs where full physical fidelity is not yet required. Degraded-mode and failure scenarios — including scenarios where automated safety systems behave unexpectedly — are deliberately incorporated into the high-fidelity simulator training specifically to build the manual-recovery and exception-diagnosis competencies identified as automation-specific training needs earlier in this chapter, consistent with the broader industry recognition (also evident in aviation simulator training) that nominal-operation-only training under-prepares operators for the automation-failure scenarios where human intervention is actually most consequential.

### Relationship to Other Chapter Concepts

- **Training needs analysis**: Simulation design should be driven directly by the competency domains identified in TNA (execution, oversight, exception-diagnosis, manual recovery), rather than defaulting to maximum available fidelity regardless of the specific competency gap identified.
- **Iterative prototyping and HITL evaluation** (first chapter): The fidelity-dimension framework (interface, functional, interaction/environmental) and the Wizard-of-Oz technique introduced in that item apply directly to simulator and XR scenario design, particularly for simulating automation behaviors not yet fully implemented in the real system.
- **Out-of-the-loop performance problem** (first chapter): Simulation-based degraded-mode training is the primary practical countermeasure for the skill-decay and vigilance-decrement risks that sustained on-the-loop supervision produces, since real operational exposure to automation failure is by definition rare.

### Design Considerations

- **Include failure/degraded-mode scenarios as standard, not optional, content**: Given the documented risk of under-preparing operators for automation-failure recovery, simulation-based training programs for automated environments should treat degraded-mode training as a required core component rather than an advanced or optional module.
- **Validate psychological fidelity, not only physical fidelity**: Particularly for XR training aimed at judgment and decision-making competencies, evaluation should confirm the scenario actually engages the target cognitive processes, not merely that it looks realistic.
- **Guard against negative transfer**: Simulator or XR platform selection should be validated against real-system behavior specifically for the dimensions being trained, since a superficially realistic but behaviorally inaccurate simulation can actively degrade rather than improve real-world performance.
- **Match technology investment to competency and risk stakes**: Given the cost and fidelity trade-offs documented above, full physical simulators remain warranted for safety-critical, high-consequence competencies, while XR technologies offer a lower-cost option well-suited to spatial, procedural, and familiarization training where their current fidelity limitations are less consequential.

**Related Topics**

- Training needs analysis for automated workflows
- Iterative prototyping and human-in-the-loop evaluation
- Out-of-the-loop performance problem
- Deskilling, upskilling, and reskilling of the workforce
- Transfer of training theory
- Wizard of Oz prototyping methodology