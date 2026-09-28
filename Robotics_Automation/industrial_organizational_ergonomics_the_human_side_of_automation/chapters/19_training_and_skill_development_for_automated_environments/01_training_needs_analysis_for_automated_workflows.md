## Training Needs Analysis for Automated Workflows


### Definition and Conceptual Foundation

Training needs analysis (TNA) is the systematic process of identifying the gap between required and current worker knowledge, skill, and ability (KSA) for a given role, used to design targeted training interventions rather than generic, one-size-fits-all training content. Applied to automated workflows specifically, TNA must account for the qualitatively different competency demands that automation introduces relative to the pre-automation task — competencies that conventional, pre-automation-era TNA instruments were not designed to assess, connecting directly to the deskilling/upskilling material from the prior chapter and providing the diagnostic front-end for the training design and delivery methods covered later in this chapter.

The foundational and still widely used TNA structure is the **three-level model** developed by Irwin Goldstein and colleagues, distinguishing organizational analysis, task/job analysis, and person analysis — a structure this item extends specifically to the automation-adoption context.

### The Three-Level TNA Model Applied to Automation

#### 1. Organizational Analysis

Identifies where, within the organization, training needs exist given strategic and operational context — specifically here, which functions are undergoing automation, at what pace, and with what Level of Automation and function-allocation design (drawing directly on the dynamic function allocation and supervisory control material from the first chapter of this syllabus). Organizational analysis for automated workflows should also assess organizational readiness factors identified in the change-management chapter: leadership sponsorship, prior automation-adoption experience, and existing resistance patterns that will shape training uptake independent of training content quality.

#### 2. Task/Job Analysis

Identifies the specific knowledge, skills, and abilities the *post-automation* task bundle requires — not the pre-automation role. This is where TNA for automated workflows differs most substantially from conventional TNA: the analysis must characterize a role that may not yet exist in its final form (particularly during phased rollouts), and must explicitly capture the shift in competency type documented in the deskilling/upskilling item — for example, a shift from manual execution skill to supervisory monitoring and exception-diagnosis skill, which are qualitatively different competency domains requiring different assessment and training approaches, not merely "more" or "less" of the same skill.

#### 3. Person Analysis

Identifies the gap between individual workers' current competencies and the task-analysis-derived requirements, informing who needs which specific training rather than applying uniform training across a heterogeneous workforce. Person analysis for automation transitions should explicitly assess automation-specific competency gaps (e.g., comfort interpreting system-generated confidence indicators, understanding of automation failure modes) distinct from generic digital-literacy assessment, since these are documented as distinct competency domains in the human-automation training literature.

**Key Points**

- TNA for automated workflows must be sequenced *after* function-allocation and Level-of-Automation decisions are reasonably settled, mirroring the same sequencing principle established for organizational restructuring in the earlier chapter; conducting TNA against a not-yet-finalized automation design risks analyzing a task bundle that will not match the eventual deployed system.
- The competency shift from execution to supervisory/oversight skill (see the deskilling/upskilling item) means person analysis instruments calibrated on pre-automation task performance are frequently invalid for assessing post-automation readiness; a worker who scored well on manual-task competency may show a substantial and previously undetected gap in monitoring or exception-diagnosis competency.
- Organizational analysis should explicitly incorporate the resistance-driver diagnosis framework from the acceptance-and-resistance item, since training uptake and effectiveness are confounded by unaddressed resistance; training needs analysis that identifies a skill gap without also surfacing a parallel motivation/trust gap risks a training intervention that is technically correct but organizationally ineffective.

### TNA Process for Automated Workflows

```mermaid
flowchart TD
    A[Function allocation and LOA design finalized] --> B[Organizational analysis]
    B --> C[Task/job analysis of post-automation role]
    C --> D[Identify competency domains: execution vs. oversight vs. exception-handling]
    D --> E[Person analysis: current worker competency vs. required competency]
    E --> F{Gap type identified}
    F -->|Skill/knowledge gap| G[Training content design]
    F -->|Motivation/trust gap| H[Route to resistance-diagnosis pathway]
    G --> I[Training delivery - see subsequent items in this chapter]
    H --> I
```

### Automation-Specific Competency Domains

Beyond conventional technical and procedural training content, TNA for automated workflows should explicitly assess and address several competency domains documented as distinct in the human-automation training literature:

| Competency Domain | Description | Relevance |
| --- | --- | --- |
| Automation mental model accuracy | Worker's understanding of what the automated system actually does, its scope, and its limitations | Directly addresses trust miscalibration risk (over-trust/under-trust) from earlier chapters |
| Exception recognition and escalation | Ability to recognize when automated system output is likely wrong or out of scope | Central to the oversight/supervisory-control competency shift |
| Manual recovery/takeover skill | Ability to competently resume manual control following automation failure or handoff | Directly mitigates the out-of-the-loop skill-decay risk documented in the first chapter |
| Interface and data literacy | Ability to correctly interpret automated system displays, confidence indicators, and alerts | Foundational competency without which higher-order oversight skills cannot be exercised |

### Example

A logistics company automating warehouse inventory tracking conducts organizational analysis confirming the automation design places workers in an exception-handling role (system flags discrepancies for human review, rather than full automation of reconciliation). Task analysis for this new role identifies required competencies distinct from the prior manual-counting role: interpreting system-generated discrepancy flags, distinguishing genuine inventory errors from sensor/system errors, and escalation procedures for ambiguous cases. Person analysis, using a newly designed assessment targeting these specific competencies (rather than reusing the prior manual-counting proficiency assessment, which would not measure the relevant post-automation skills), identifies that experienced staff show strong domain knowledge but a specific gap in system-error-versus-inventory-error discrimination — a finding that directly shapes the subsequent training program's content emphasis, illustrating why person analysis must be re-instrumented for the post-automation role rather than reusing legacy assessment tools.

### Relationship to Other Chapter Concepts

- **Deskilling, upskilling, and reskilling**: TNA is the diagnostic mechanism that determines which of these three outcomes a given role transition requires, and what specific content a resulting reskilling or upskilling program must contain.
- **Triggers and methods for dynamic function allocation / supervisory control theory**: Task analysis for automated workflows depends directly on the specific function-allocation and LOA design chosen, making these earlier-chapter concepts a required input rather than independent background.
- **Employee acceptance and resistance**: Organizational analysis should incorporate resistance-driver diagnosis to avoid conflating skill gaps with motivation/trust gaps, which require different interventions.

### Design Considerations

- **Re-instrument rather than reuse legacy assessment tools**: Given the documented qualitative shift in competency type under automation, TNA person-analysis instruments should be redesigned around the post-automation task bundle, not adapted incrementally from pre-automation performance assessments.
- **Sequence TNA after, not parallel to, function-allocation finalization**: Conducting TNA against an unsettled automation design risks producing training content that must be substantially revised once the final system design is known, duplicating effort and delaying readiness.
- **Distinguish skill gaps from trust/motivation gaps explicitly**: Since both can present similarly as "underperformance" in a person analysis, TNA methodology should include instruments capable of distinguishing the two (e.g., separate competency assessment from an automation-trust or resistance-driver survey) rather than relying on a single undifferentiated performance metric.
- **Build in reassessment for phased rollouts**: Where automation deployment is phased (see dynamic function allocation), TNA should be treated as an iterative process revisited at each phase rather than a single upfront exercise, since the task bundle itself may continue to shift.

**Related Topics**

- Deskilling, upskilling, and reskilling of the workforce
- Triggers and methods for dynamic function allocation
- Employee acceptance of and resistance to automation
- Supervisory control theory
- Human-centered design methodology for automated systems
- Out-of-the-loop performance problem and skill decay