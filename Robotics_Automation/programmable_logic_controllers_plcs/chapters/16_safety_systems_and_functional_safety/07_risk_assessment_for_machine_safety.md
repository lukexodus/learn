## Risk Assessment for Machine Safety


### Overview

Risk assessment for machine safety is the structured, documented process of identifying hazards associated with a machine throughout its lifecycle, estimating the associated risk, and determining whether that risk requires reduction — and if so, by how much. It is the foundational upstream activity that determines the Required Performance Level (PLr) or required SIL discussed under Safety Integrity Levels and Performance Levels, and ultimately drives the selection and design of E-stop circuits, light curtains, safety relays, and safety PLCs covered previously. Without a documented risk assessment, none of these downstream safety measures can be properly specified or justified.

### The Iterative Risk Assessment and Risk Reduction Process (ISO 12100)

ISO 12100 establishes the general framework for machinery risk assessment and risk reduction, structured as an iterative process rather than a single linear pass.

```mermaid
flowchart TD
    A[Determine Limits of the Machine] --> B[Identify Hazards]
    B --> C[Estimate Risk for Each Hazard]
    C --> D[Evaluate Risk]
    D --> E{Risk Adequately Reduced?}
    E -->|No| F[Apply Risk Reduction Measures]
    F --> C
    E -->|Yes| G[Document and Proceed]
```

**Key Points**

- The process is explicitly **iterative**: after applying a risk reduction measure, the risk must be re-estimated and re-evaluated, since a reduction measure may introduce new hazards (e.g., a physical guard creating a pinch point) or may not sufficiently reduce the original risk, requiring further measures.
- **Determining limits of the machine** includes defining its intended use, reasonably foreseeable misuse, the space/environment limits, and the machine's lifecycle phases (transport, installation, commissioning, operation, maintenance, decommissioning) — hazards must be considered across all of these phases, not solely normal production operation.
- [Inference] Considering "reasonably foreseeable misuse" alongside intended use reflects the recognition that operators, in practice, do not always interact with equipment exactly as the designer intended, so a risk assessment limited strictly to intended-use scenarios would likely miss real-world hazard exposure.

### Hazard Identification

**Key Points**

- Hazards are systematically identified across defined categories, commonly including: mechanical (crushing, shearing, cutting, entanglement), electrical (shock, arc flash), thermal (burns, fire), noise, vibration, radiation, material/substance hazards (toxic, flammable), ergonomic hazards, and hazards arising from equipment failure or unexpected startup.
- Hazard identification is generally performed methodically across the machine's full lifecycle and across all reasonably foreseeable operating modes (normal production, changeover, cleaning, maintenance, troubleshooting) — a hazard present only during maintenance access (e.g., an unguarded pinch point normally covered) is just as significant to the assessment as one present during full production.
- [Inference] A comprehensive hazard identification process typically benefits from cross-functional input (design engineers, operators, maintenance personnel) specifically because different personnel encounter the machine under different operating modes and are therefore more likely to collectively identify hazards that a single perspective might overlook.

### Risk Estimation

**Key Points**

- For each identified hazard, risk is estimated as a function of the **severity of the potential harm** and the **probability of that harm occurring**, with probability itself commonly broken down into sub-factors such as frequency and duration of exposure to the hazard, probability of the hazardous event occurring, and possibility of avoiding or limiting the harm.
- This risk estimation structure directly parallels the risk graph methodology used for determining Required Performance Level under ISO 13849-1 (introduced under Safety Integrity Levels and Performance Levels) — risk assessment for machine safety is, in effect, the upstream activity that feeds directly into that PLr determination.

```mermaid
flowchart LR
    Severity[Severity of Harm] --> Risk[Estimated Risk]
    Frequency[Frequency/Duration of Exposure] --> Risk
    EventProb[Probability of Hazardous Event] --> Risk
    Avoidance[Possibility of Avoidance/Limitation] --> Risk
```

**Key Points**

- **Severity** is typically categorized in terms of the potential injury outcome (e.g., minor/reversible injury, serious/irreversible injury, death) — higher potential severity generally drives a more conservative risk estimate even if the probability of occurrence is relatively low.
- **Possibility of avoidance** considers factors such as the speed of the hazardous event (can a person react and escape in time), whether the hazard is obvious or hidden, and whether trained personnel are involved — a slow-moving hazard that is clearly visible with ample reaction time is generally estimated as lower risk than an equally severe but sudden, hidden hazard.

### Risk Evaluation

**Key Points**

- Risk evaluation compares the estimated risk against a defined acceptability criterion (which may be informed by applicable standards, regulatory requirements, or the organization's own risk tolerance policy) to determine whether the risk requires further reduction.
- [Inference] Because "acceptable risk" is not an absolute, universal number but is instead informed by applicable standards, regulatory context, and organizational policy, the risk evaluation step generally requires documented criteria established in advance, rather than an ad hoc judgment made independently for each hazard during the assessment itself.

### The Hierarchy of Risk Reduction Measures

When risk is not adequately reduced, ISO 12100 establishes a required **three-step hierarchy** for selecting risk reduction measures, applied in order of preference:

```mermaid
flowchart TD
    Step1["Step 1: Inherently Safe Design Measures"] --> Step2["Step 2: Safeguarding and Complementary Protective Measures"]
    Step2 --> Step3["Step 3: Information for Use (warnings, training, PPE)"]
```

**Step 1: Inherently Safe Design**

**Key Points**

- The most preferred measure — eliminating the hazard entirely or reducing the associated risk through design choices, such as eliminating sharp edges, reducing force/pressure/speed to non-hazardous levels, eliminating pinch points through geometry changes, or selecting non-hazardous materials.
- [Inference] Inherently safe design is prioritized above all other measures precisely because a hazard that has been eliminated or reduced at the design stage cannot subsequently fail, be bypassed, or be defeated the way a safeguard (a guard, a light curtain) potentially could — the hazard's risk-reducing property is a permanent, passive characteristic of the design.

**Step 2: Safeguarding and Complementary Protective Measures**

**Key Points**

- Where hazards cannot be eliminated through inherent design, safeguarding measures are applied — this is the category that includes fixed physical guards, interlocked guards, light curtains, and E-stop systems, all covered previously.
- **Complementary protective measures** supplement safeguarding — examples include emergency stop functions (as a backup to primary safeguarding, not a substitute for it) and measures for escape/rescue of trapped persons.
- [Inference] The distinction between primary safeguarding and complementary measures like E-stops reflects that an E-stop is generally understood as a backup, reactive measure (requiring a person to notice a hazard and react) rather than a primary preventive safeguard (such as a fixed guard or light curtain that prevents access without requiring active human intervention) — this is why machine safety standards generally do not consider an E-stop alone sufficient safeguarding for many hazard types.

**Step 3: Information for Use**

**Key Points**

- The least preferred measure — providing warnings, signage, operating instructions, training, and specifying required personal protective equipment (PPE) — relied upon only for residual risk remaining after Steps 1 and 2 have been applied as far as reasonably practicable.
- [Inference] Information for use is placed last in the hierarchy because it depends on correct human behavior (reading, understanding, and consistently following the information provided) to be effective, making it inherently less reliable as a risk reduction measure than physical elimination or safeguarding, which do not depend on ongoing correct human action to remain effective.

### Residual Risk

**Key Points**

- After applying risk reduction measures through the hierarchy, some **residual risk** typically remains — this residual risk must itself be documented, along with the rationale for why it is considered acceptable or why further reduction was not reasonably practicable.
- [Inference] Explicitly documenting residual risk (rather than only documenting the reduction measures applied) supports the iterative nature of the overall process, since a documented residual risk provides the basis against which future design changes, incident investigations, or periodic reassessments can be compared.

### Relationship to Downstream Safety Function Design

**Key Points**

- The output of a machine risk assessment — the identified hazards, their estimated and evaluated risk levels, and the risk reduction measures selected — directly determines the Required Performance Level (PLr) or required SIL for any safety function ultimately implemented (e.g., a light curtain circuit requiring PL d, or a safety PLC-monitored interlock requiring SIL 2), as covered under Safety Integrity Levels and Performance Levels.
- This means the specific hardware and architecture decisions covered throughout safety PLC, E-stop, and light curtain design are not independent engineering choices — they are direct, traceable outputs of the documented risk assessment for that specific machine and hazard.

```mermaid
flowchart LR
    RA[Machine Risk Assessment] --> PLr[Required PL or SIL]
    PLr --> Design[Safety Function Design:
E-Stops, Light Curtains, Safety PLC/Relay Architecture]
    Design --> Verify[Verification: Actual PL/SIL Achieved]
    Verify -.feedback if inadequate.-> RA
```

### Documentation Requirements

**Key Points**

- A complete risk assessment record typically documents: the machine and its limits/intended use, identified hazards, risk estimation for each hazard (severity, exposure, avoidance factors), risk evaluation results, risk reduction measures applied at each hierarchy step, and the resulting residual risk.
- [Inference] Thorough documentation serves multiple purposes beyond the immediate design process — supporting regulatory compliance demonstration, providing traceability for the required PL/SIL values used in subsequent safety function design, and forming a reference baseline for future reassessment when the machine or its use is modified.

### When Reassessment Is Required

**Key Points**

- A risk assessment is not a one-time activity performed only at initial machine design — reassessment is generally warranted following any significant modification to the machine, a change in its intended use, the introduction of new hazards not previously present, or findings from incident/near-miss investigations.
- [Inference] Because a machine's actual use, wear, and operational context can evolve after commissioning, treating the initial risk assessment as a static, permanent document risks the assessment becoming inaccurate relative to how the machine is actually being used over its operational life — periodic review is therefore generally considered good practice even absent an obvious triggering modification.

### Comparative Summary: Risk Assessment Inputs to Standards Frameworks

| Framework | Risk Assessment Output Consumed |
| --- | --- |
| ISO 13849-1 | Required Performance Level (PLr), via risk graph using severity/exposure/avoidance |
| IEC 62061 | Required SIL, via similar severity/exposure/probability/avoidance factors |
| IEC 61511 (process) | Required SIL, typically via LOPA rather than the machinery-specific risk graph approach |

**Next Steps**

- ISO 13849-1 risk graph methodology for determining Required Performance Level in detail
- Hazard identification checklists and methodologies (e.g., HAZOP-style approaches adapted for machinery)
- Inherently safe design principles and case examples
- Documentation templates and traceability practices for machine risk assessment records
- Periodic reassessment triggers and management of change integration with risk assessment records