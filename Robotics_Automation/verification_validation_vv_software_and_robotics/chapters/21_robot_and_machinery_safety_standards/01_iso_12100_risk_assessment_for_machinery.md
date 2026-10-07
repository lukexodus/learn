## ISO 12100 Risk Assessment for Machinery

### Definition and Purpose

ISO 12100 ("Safety of machinery — General principles for design — Risk assessment and risk reduction") is the foundational, top-level standard defining the general terminology, methodology, and iterative process by which machinery designers and manufacturers identify hazards, estimate and evaluate the associated risks, and reduce those risks to an acceptable level through design measures, safeguarding, and information for use. It functions as the umbrella framework beneath which more specific "type B" (generic safety) and "type C" (machine-specific) standards — including ISO 10218 for industrial robots and ISO/TS 15066 for collaborative robot applications — are structured, providing the common risk assessment vocabulary and process that those more specialized standards build upon rather than restate.

Within a broader Verification & Validation program for robotics, ISO 12100's risk assessment output is the upstream artifact that drives downstream safety-related requirements: the hazards and risk reduction measures it identifies become the specific safety functions later validated through Hardware-in-the-Loop (HIL) fault injection, Vehicle-in-the-Loop/Robot-in-the-Loop (VIL/RIL) testing, and the safety governance protocols covered elsewhere in this curriculum.

### Position in the Machinery Safety Standards Hierarchy

```mermaid
flowchart TD
    A["Type A Standard:<br/>ISO 12100<br/>(general principles, all machinery)"] --> B["Type B Standards:<br/>generic safety aspects<br/>(e.g., ISO 13849, ISO 13850)"]
    B --> C["Type C Standards:<br/>machine-specific requirements<br/>(e.g., ISO 10218 industrial robots,<br/>ISO/TS 15066 collaborative robots)"]
```

Type C standards take precedence over type A/B standards where they conflict, but ISO 12100's risk assessment methodology remains the underlying process even a type C standard's specific requirements are understood to have been derived from — meaning a robotics safety engineer applying ISO 10218 or ISO 15066 is implicitly relying on the ISO 12100 risk assessment logic those standards were built on.

### The Iterative Risk Reduction Process

ISO 12100 defines risk assessment and risk reduction as a single iterative process, not a one-time checklist:

```mermaid
flowchart TD
    START["Determine Limits of the Machinery<br/>(intended use, space, time, environmental limits)"] --> HAZID["Hazard Identification"]
    HAZID --> RISKEST["Risk Estimation<br/>(severity x probability/exposure/avoidance)"]
    RISKEST --> RISKEVAL["Risk Evaluation:<br/>Is risk reduction required?"]
    RISKEVAL -->|"Yes"| REDUCE["Apply Risk Reduction<br/>(three-step method)"]
    REDUCE --> RISKEST
    RISKEVAL -->|"No, risk adequately reduced"| DOC["Document Risk Assessment<br/>and Residual Risk"]
```

This loop continues until the risk assessment team judges that risk has been adequately reduced for every identified hazard across every relevant phase of the machine's life cycle (transport, assembly, commissioning, operation, maintenance, decommissioning).

### Step 1: Determination of the Limits of the Machinery

Before hazards can be meaningfully identified, ISO 12100 requires explicit definition of the machinery's limits across several dimensions:

- **Use limits:** Intended use, and reasonably foreseeable misuse — behavior outside the intended use that could nonetheless be anticipated given plausible human behavior, a concept directly relevant to robotics where an operator might, for example, reach into a workspace faster or from an unanticipated angle than the design assumed.
- **Space limits:** The physical envelope of the machine's movement, required clearances, and the boundary between the machine's working space and human-accessible space.
- **Time limits:** The intended service life and, where relevant, maintenance intervals, since risk characteristics can change as components approach end-of-life (directly relevant to the wear-out mechanisms addressed in Environmental and Endurance Stress Testing).
- **Other limits:** Environmental limits (temperature, humidity, contamination), and limits related to the materials/products the machine processes.

### Step 2: Hazard Identification

ISO 12100 provides a structured taxonomy of hazard types to support systematic identification rather than relying solely on ad hoc engineering judgment:

| Hazard Category | Representative Examples in Robotics |
| --- | --- |
| Mechanical hazards | Crushing, shearing, impact from moving joints/end-effectors |
| Electrical hazards | Contact with live parts, arc flash from drive electronics |
| Thermal hazards | Contact with hot motor housings, hydraulic fluid |
| Noise hazards | Sustained exposure to actuator/gearbox noise |
| Vibration hazards | Hand-arm or whole-body vibration from mounted tooling |
| Material/substance hazards | Hydraulic fluid, lubricants, emitted particulates |
| Ergonomic hazards | Awkward postures induced by workspace layout around the robot |
| Combined hazards | Interaction effects, e.g., simultaneous mechanical and electrical exposure during maintenance |

For robotics specifically, hazard identification must additionally consider hazards arising from software/control behavior — unexpected trajectory execution, loss of position feedback, unintended restart after a stop — categories that later type C standards (ISO 10218) elaborate in far greater technical detail.

### Step 3: Risk Estimation

For each identified hazard, ISO 12100 frames risk as a function of several interacting elements rather than a single severity rating:

$$R = f(S, P, F/E, Av)$$

where:

- $S$ = **Severity** of the harm that could result (ranging from minor injury to death).
- $P$ = **Probability of occurrence** of that harm, itself influenced by exposure frequency/duration and the possibility of avoiding or limiting the harm.
- $F/E$ = **Frequency and duration of exposure** to the hazard.
- $Av$ = **Possibility of avoiding or limiting the harm**, considering factors such as the speed of hazard onset, the ability of an exposed person to recognize danger, and practical means of avoidance.

ISO 12100 does not mandate a single numerical risk-scoring formula; it describes these contributing factors and permits organizations to apply qualitative, semi-quantitative (e.g., risk matrices), or quantitative estimation methods appropriate to the application, provided the estimation is systematic and consistently applied.

### Step 4: Risk Evaluation

Following estimation, the risk assessment team judges whether the estimated risk requires further reduction, referencing the machine's intended use context, applicable legal/regulatory requirements, and — where available — relevant type B/C standards specifying acceptable risk levels or required safety performance for that class of hazard. This evaluation determines whether the iterative loop proceeds to risk reduction or the assessment for that hazard can be considered adequately addressed.

### The Three-Step Method of Risk Reduction

When risk reduction is required, ISO 12100 mandates a strict priority order — later steps are only relied upon to the extent earlier steps cannot adequately reduce the risk:

1. **Inherently safe design measures:** Eliminating the hazard entirely or reducing the associated risk through design choices alone — for example, limiting a robot joint's maximum achievable force/speed through mechanical or fundamental design limits rather than relying on a monitoring system to detect and react to excessive force after the fact. This step is prioritized because it does not depend on any protective device functioning correctly.
2. **Safeguarding and complementary protective measures:** Where a hazard cannot be eliminated by design, protective measures — guards, interlocks, presence-sensing devices, and safety-rated monitoring functions (e.g., the speed-and-separation monitoring functions detailed in ISO/TS 15066) — are applied to reduce the residual risk.
3. **Information for use:** Warnings, training requirements, and instructions for safe operation and maintenance address residual risk that inherent design and safeguarding cannot fully eliminate; this is explicitly the least-preferred risk reduction measure, since it depends on correct human behavior rather than an engineered safeguard.

```mermaid
flowchart LR
    A["1. Inherently Safe Design<br/>(highest priority)"] --> B["2. Safeguarding &<br/>Protective Measures"]
    B --> C["3. Information for Use<br/>(warnings, training)<br/>(lowest priority)"]
```

[Inference] This strict prioritization is generally understood to reflect the principle that risk reduction measures which do not depend on correct ongoing function of a device or correct human behavior are inherently more reliable than those that do, which is why later-stage measures are only relied upon after the possibilities of the preceding step have been genuinely exhausted, not simply as an equally valid alternative choice.

### Residual Risk and Documentation

ISO 12100 requires that residual risk remaining after applying the three-step method be explicitly identified, communicated to the end user (via information for use), and documented within the overall risk assessment record. This documentation forms a key input to the safety case and traceability practices referenced elsewhere in this curriculum, since downstream verification activities (HIL fault injection, VIL/RIL scenario testing) are typically scoped specifically to validate that the identified risk reduction measures function as intended against the hazards the ISO 12100 assessment identified.

### Example: Simplified Risk Assessment Entry (Conceptual)

| Field | Example Content |
| --- | --- |
| Hazard | Crushing between robot arm and fixed workspace boundary during automatic mode |
| Severity (S) | High (serious injury) |
| Exposure (F/E) | Occasional (maintenance access only) |
| Avoidance possibility (Av) | Low (rapid, unexpected motion) |
| Initial risk evaluation | Unacceptable — reduction required |
| Risk reduction measure applied | Step 1: mechanical hard stops limiting arm travel; Step 2: safety-rated interlocked gate with monitored stop function |
| Residual risk | Low; documented and communicated via operator manual |

### Advantages

- Provides a common, standardized risk assessment vocabulary and process across all machinery types, enabling type B and type C standards (including robotics-specific ISO 10218 and ISO/TS 15066) to build on a shared foundation rather than each defining risk assessment terminology independently.
- The strict three-step risk reduction priority order discourages over-reliance on warnings and training as a substitute for genuine design and engineering risk reduction.
- The iterative structure explicitly accommodates the reality that risk reduction measures themselves can introduce new hazards, requiring re-assessment rather than one-time sign-off.
- Explicit residual risk documentation creates a traceable link between identified hazards and the specific downstream safety functions that must later be verified (directly connecting to HIL fault injection and safety function validation practices).

### Limitations

- ISO 12100 deliberately does not prescribe specific numerical risk acceptance thresholds or a single mandated risk-scoring methodology, leaving considerable interpretive latitude to the assessment team — a flexibility that supports broad applicability across all machinery types but requires organizational risk-assessment competence and consistency to apply well.
- Risk estimation for genuinely novel hazard combinations (particularly relevant to software-driven robotic behavior) can be difficult to perform with confidence using the qualitative severity/probability framework alone, a challenge closely related to the long-tail edge-case identification difficulties discussed elsewhere in this curriculum.
- As a type A standard, ISO 12100 does not itself specify the detailed technical safety functions (e.g., specific speed and separation limits) required for a given machine class; those are found only in the applicable type B/C standards, meaning ISO 12100 compliance alone is insufficient without also applying the relevant more specific standards.
- [Unverified] The specific organizational rigor and documentation practices applied when conducting an ISO 12100 risk assessment vary considerably across companies and are not directly audited by the standard itself in the way a certification scheme might enforce.

### Related Standards and Practices

- **ISO 13849 (Safety of machinery — Safety-related parts of control systems):** A type B standard providing the performance level (PL) and safety integrity methodology commonly used to specify and verify the safety-rated control functions identified as risk reduction measures under ISO 12100.
- **ISO 10218 (Robots and robotic devices — Safety requirements for industrial robots):** A type C standard applying the ISO 12100 risk assessment framework specifically to industrial robot design and integration.
- **ISO/TS 15066 (Collaborative robots):** Extends ISO 10218's application to collaborative robot applications, providing specific technical limits (force, pressure, speed) for the safeguarding measures ISO 12100's three-step method would otherwise leave unspecified.
- **IEC 61508:** The general functional safety standard whose systematic hazard and risk analysis concepts parallel and often intersect with ISO 12100 in electronically controlled machinery.

**Next Steps**

- ISO 10218 Safety Requirements for Industrial Robots
- ISO/TS 15066 Collaborative Robot Safety Limits
- ISO 13849 Safety-Related Parts of Control Systems (Performance Level)
- Failure Mode, Effects, and Diagnostic Coverage Analysis (FMEDA)
- Fault Injection in HIL Environments
- Ethical and Safety Protocols for Physical Testing
- Safety Case Development for Automated Systems