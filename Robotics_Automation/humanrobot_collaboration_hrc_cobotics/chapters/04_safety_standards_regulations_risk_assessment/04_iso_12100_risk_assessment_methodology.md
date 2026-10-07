## ISO 12100 Risk Assessment Methodology


### Overview

ISO 12100 is the foundational type-A safety standard establishing general principles for risk assessment and risk reduction applicable to all categories of machinery, including industrial and collaborative robots. As a type-A standard, it sits beneath type-B standards (which address broad safety aspects or safety-related devices applicable across many machine types) and type-C standards such as ISO 10218-1/-2, which provide detailed requirements for specific machine categories. Understanding ISO 12100's iterative risk assessment methodology is prerequisite to correctly applying the more specific, robot-oriented requirements found in the ISO 10218 series, since type-C standards presuppose and build upon this general process rather than replacing it.

### The Standard Hierarchy Context

**Key Points**

- ISO 12100 defines the overall terminology, general principles, and methodology used across the entire machinery safety standards landscape; it does not itself specify numeric limits or hardware requirements for any particular machine category.
- ISO 10218-1:2025 explicitly identifies itself as a type-C standard according to ISO 12100, meaning that where ISO 10218-1's specific robot requirements conflict with or diverge from more generic ISO 12100 guidance, the type-C (robot-specific) requirements take precedence for robot applications.
- This layered structure means a complete risk assessment for a robot application draws on ISO 12100's general iterative process, populated with the specific hazard lists, safety functions, and performance level requirements found in ISO 10218-1 and ISO 10218-2.

### The Iterative Risk Assessment and Risk Reduction Process

**Key Points**

- ISO 12100 defines risk assessment and risk reduction as an iterative process, not a single linear pass: initial risk reduction measures are applied, residual risk is re-evaluated, and further measures are applied if residual risk remains unacceptable, repeating until the risk is judged adequately reduced.
- The general sequence begins with determining the limits of the machinery (intended use, reasonably foreseeable misuse, and the machine's lifecycle phases), followed by hazard identification, risk estimation, risk evaluation, and then risk reduction.
- This iterative structure is echoed directly in ISO 10218-2:2025's own new provisions, such as the addition of a dedicated risk assessment section for contacts between moving parts of the robot application and operators — a robot-specific instantiation of the same general iterative principle applied to a particular hazard category.

```mermaid
flowchart TD
    A[Determine Limits of the Machinery] --> B[Identify Hazards, Hazardous Situations, Hazardous Events]
    B --> C[Estimate Risk for Each Hazard]
    C --> D[Evaluate Risk: Is it Acceptable?]
    D -- Yes --> E[Document and Finalize]
    D -- No --> F[Apply Risk Reduction Measures]
    F --> G{Priority: Inherently Safe Design}
    G --> H[Redesign to Eliminate or Reduce Hazard at Source]
    H --> I[Re-estimate Residual Risk]
    G --> J[If Design Alone Insufficient: Safeguarding / Protective Devices]
    J --> I
    I --> K[Provide Information for Use / Residual Risk Warning]
    K --> D
```

### The Three-Tier Hazard Reduction Priority

**Key Points**

- ISO 12100 establishes a strict priority order for risk reduction measures, generally described as a three-step method: first, inherently safe design measures (eliminating the hazard or reducing the associated risk through design choices, such as reducing effective mass or eliminating pinch points); second, safeguarding and complementary protective measures (guards, interlocks, safety-rated control functions) where the hazard cannot be eliminated by design alone; and third, information for use (warnings, instructions, training) for any residual risk that remains after the first two steps.
- This priority order is directly reflected in the ISO 10218 series' emphasis on inherent mechanical safety — physical design measures that eliminate acute pinch points and limit kinetic energy transfer — as a first-line requirement for robot manufacturers, before safety-rated control functions (Category 0/1 stops, Safely-Limited Speed, Safely-Limited Position) are layered on as the safeguarding tier.
- Information for use (documentation, residual risk warnings, operator training requirements) constitutes the final tier and is explicitly required to be provided by the robot manufacturer as part of ISO 10218-1 compliance, covering any risks that inherent design and safeguarding could not fully eliminate.

### Determining the Limits of the Machinery

**Key Points**

- Before hazards can be meaningfully identified, ISO 12100 requires the assessor to establish the "limits" of the machinery under evaluation: intended use, spatial limits (workspace, reach), temporal limits (lifecycle phases including transport, installation, commissioning, operation, maintenance, decommissioning), and use limits (intended users, reasonably foreseeable misuse).
- For a robot application, this maps directly onto ISO 10218-2:2025's stated scope of safeguarding operators during integration, commissioning, functional testing, programming, operation, maintenance, and repair — each of these lifecycle phases represents a distinct temporal limit requiring its own hazard identification pass, since hazards present during programming (e.g., an operator in close proximity during teach-mode operation) differ substantially from those present during full-speed autonomous operation.
- Reasonably foreseeable misuse is a particularly important limit-determination concept for collaborative applications, since human behavior in close proximity to a robot is inherently less predictable than behavior around traditional caged industrial equipment, making misuse scenarios (unexpected reach into the workspace, unanticipated postures) a central input to the hazard identification stage that follows.

### Hazard Identification and Risk Estimation

**Key Points**

- Hazard identification under ISO 12100 requires systematically considering mechanical hazards (crushing, shearing, cutting, entanglement), as well as non-mechanical hazard categories (electrical, thermal, noise, vibration, and others) relevant to the specific machinery.
- ISO 10218-2:2025's expanded list of significant hazards (grown from roughly 3 to 8 pages relative to the 2011 edition) represents a robot-application-specific elaboration of this general ISO 12100 hazard identification requirement, reflecting the additional hazard categories introduced by modern robot capabilities (e.g., contact hazards distinguishing quasi-static from transient contact, a distinction central to power and force limiting).
- Risk estimation combines the severity of potential harm with the probability of that harm occurring, the latter itself typically decomposed into exposure frequency/duration, probability of the hazardous event occurring, and possibility of avoiding or limiting the harm — a structure that underlies the performance level (PL) and safety integrity level (SIL) determination processes referenced throughout ISO 10218-2:2025's Annex C.

### Risk Evaluation and the Decision to Reduce Further

**Key Points**

- Risk evaluation is the judgment step comparing estimated risk against a criterion for acceptability; ISO 12100 does not itself specify a universal numeric acceptability threshold, leaving this determination to be informed by the type-B and type-C standards applicable to the specific machine (in this context, ISO 13849-1 for performance levels and the specific requirements of ISO 10218-1/-2).
- This is precisely where ISO 10218-2:2025's Annex C classification of safety functions as Required, Conditional, or Optional operationalizes the otherwise general ISO 12100 risk evaluation step: rather than leaving evaluation entirely to assessor judgment, Annex C provides a pre-determined mapping from application characteristics to required safety function performance levels for the specific case of industrial robot applications.
- The standard's provision allowing deviation from default performance levels through a comprehensive risk assessment is a direct application of ISO 12100's iterative principle: the default Annex C assignment represents a pre-computed risk evaluation outcome for typical cases, but an assessor can override it where a documented, application-specific risk assessment justifies a different acceptable performance level.

### Illustration: ISO 12100 as the Foundation Beneath Type-C Robot Standards (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">ISO 12100 as the Foundation Beneath Type-C Robot Standards (svg_diagram)</text>
<rect x="150" y="220" width="400" height="50" fill="#3b82f6" stroke="#1f2937" stroke-width="2" />
<text x="350" y="250" text-anchor="middle" font-size="12" fill="white">ISO 12100 — Type A: General Principles for All Machinery</text>
<rect x="180" y="150" width="340" height="50" fill="#6b7280" stroke="#1f2937" stroke-width="2" />
<text x="350" y="180" text-anchor="middle" font-size="11" fill="white">Type B — e.g. ISO 13849-1 (Performance Levels)</text>
<rect x="220" y="80" width="260" height="50" fill="#10b981" stroke="#1f2937" stroke-width="2" />
<text x="350" y="102" text-anchor="middle" font-size="11" fill="white">Type C — ISO 10218-1:2025</text>
<text x="350" y="118" text-anchor="middle" font-size="10" fill="white">(robot-specific requirements)</text>
<path d="M 350 220 L 350 200" stroke="#1f2937" stroke-width="2" marker-end="url(#a9)" />
<path d="M 350 150 L 350 130" stroke="#1f2937" stroke-width="2" marker-end="url(#a9)" />

<text x="600" y="245" text-anchor="middle" font-size="9" fill="`#374151`">iterative process,</text>

<text x="600" y="257" text-anchor="middle" font-size="9" fill="`#374151`">hazard/risk vocabulary</text>

<text x="600" y="175" text-anchor="middle" font-size="9" fill="`#374151`">PL/SIL determination</text>

<text x="600" y="105" text-anchor="middle" font-size="9" fill="`#374151`">Class I/II, Annex C</text>

</svg>

### Applying ISO 12100 to a Collaborative Robot Cell

```mermaid
flowchart TD
    A[Define Cell Lifecycle Phases: Install, Program, Operate, Maintain] --> B[Identify Hazards per Phase per ISO 12100]
    B --> C[Cross-Reference ISO 10218-2 Significant Hazards List]
    C --> D[Estimate Severity and Probability for Each Hazard]
    D --> E{Contact With Operator Possible?}
    E -- Yes --> F[Apply ISO 10218-2 Contact Risk Assessment Clause]
    F --> G[Determine Required Power/Force Limiting or Separation Strategy]
    E -- No --> H[Standard Safeguarding: Guards, Interlocks]
    G --> I[Check Against Annex C Required/Conditional/Optional Functions]
    H --> I
    I --> J{Residual Risk Acceptable?}
    J -- No --> K[Apply Additional Inherently Safe Design or Safeguarding]
    K --> D
    J -- Yes --> L[Document Information for Use: Warnings, Training, Manuals]
    L --> M[Finalize Risk Assessment Record]
```

### Practical Example: Applying the Three-Tier Priority to a Pinch Hazard

Consider a robot joint identified during hazard identification as having a pinch point between two moving links at a particular arm configuration.

Applying ISO 12100's priority order:

1. **Inherently safe design (first priority):** Redesign the joint housing geometry or add a mechanical stop to physically eliminate the pinch point, or reduce the joint's achievable closing force/speed at that configuration through mechanical or control-level limiting — directly reducing the hazard's severity or likelihood at the source, consistent with the lightweight materials and torque-controlled joint design principles covered elsewhere in this curriculum.
2. **Safeguarding (second priority, if design alone is insufficient):** If the pinch point cannot be fully eliminated by design, add a safety-rated monitored function (e.g., Safely-Limited Speed active whenever an operator is detected in proximity) or a physical guard preventing access to the specific configuration where the pinch hazard exists.
3. **Information for use (third priority, for residual risk):** Document the residual pinch hazard in the robot's instructions, warning labels near the physical location, and operator training materials, for whatever risk remains after design and safeguarding measures have been applied.

The assessor does not choose freely among these three tiers — ISO 12100 requires each level to be genuinely exhausted (to the extent reasonably practicable) before proceeding to the next, since information for use is explicitly a residual-risk measure rather than a substitute for design or safeguarding effort. [Inference: the specific joint redesign options listed are illustrative applications of general risk reduction principles rather than a specific case sourced from the standard's text.]

### Trade-offs and Constraints

**Key Points**

- **Generality vs. actionability:** ISO 12100's strength is its universal applicability across all machinery types, but this same generality means it provides no numeric thresholds or robot-specific hazard lists on its own — these must come from type-B/type-C standards, making ISO 12100 necessary but insufficient as a standalone compliance basis for robot applications.
- **Iteration cost vs. risk reduction confidence:** The iterative re-estimation of residual risk after each risk reduction measure is applied adds assessment time and documentation burden but is what gives the overall process its defensibility — skipping iterations to save time undermines the methodology's core justification for the acceptability of the final residual risk.
- **Design-stage vs. late-stage cost of hazard elimination:** Because inherently safe design is prioritized first, hazards identified early (at the manufacturer design stage, per ISO 10218-1) are generally far less costly to address than hazards discovered only during integration or after deployment, when only safeguarding or information-for-use measures typically remain available.
- **Default performance levels vs. assessor judgment:** ISO 10218-2:2025's Annex C defaults simplify most cases but retain an explicit escape valve for a comprehensive risk assessment to justify deviation — meaning organizations must still maintain genuine ISO 12100-style risk assessment competency rather than treating Annex C as a lookup table requiring no independent judgment.

### Related Topics / Next Steps

- ISO 10218-1:2025 and ISO 10218-2:2025 Overview (type-C standard built on ISO 12100)
- ISO 13849-1 Performance Level Determination Methodology
- ISO 10218-2:2025 Annex C: Required, Conditional, and Optional Safety Functions
- Robot Class I and Class II Functional Safety Classification
- Reasonably Foreseeable Misuse in Human-Robot Collaboration Contexts
- Inherently Safe Design Strategies for Robotic Pinch and Crush Hazards
- Lifecycle-Phase Risk Assessment: Programming, Maintenance, and Decommissioning Hazards