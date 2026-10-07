## Functional safety standards relevant to robotic systems


### Conceptual Foundations

Functional safety is the discipline of ensuring that a system's safety-relevant functions — the specific electrical, electronic, or programmable-electronic (E/E/PE) mechanisms that detect hazardous conditions and drive the system to a safe state — operate correctly under both normal and fault conditions, with a level of rigor and evidence proportional to the severity of harm that failure could cause. Where earlier chapter content addressed safety-zone simulation (the specific SSM/PFL mechanics of collision avoidance) and certification/compliance testing (the process of demonstrating standards compliance), functional safety standards are the **normative backbone** that defines what "safety-relevant" means precisely, how safety integrity must be quantified, and what engineering lifecycle processes are required to claim a system meets a stated safety integrity level — providing the structural vocabulary (SIL, PL, categories, diagnostic coverage) that safety-relevant simulation and certification evidence throughout this curriculum is ultimately measured against.

Functional safety standards are distinguished from general product-safety or mechanical-safety standards by their focus on the **correctness and integrity of the control system itself** — the sensors, logic solvers, and actuators implementing a safety function — rather than only the physical/mechanical hazard the safety function is meant to mitigate. A robot's mechanical design might be inherently safer (lower mass, rounded edges, limited reach), but functional safety standards govern whether the *safety-rated monitored stop*, the *protective stop triggered by a light curtain*, or the *speed-and-separation-monitoring logic* discussed earlier in this curriculum can be trusted to actually execute correctly when a hazard is detected.

### The Foundational Functional Safety Standard: IEC 61508

**IEC 61508 — Functional Safety of Electrical/Electronic/Programmable Electronic Safety-Related Systems** is the generic, cross-industry base standard from which most domain-specific functional safety standards (including those specific to robotics) are derived. IEC 61508 establishes:

- **Safety Integrity Levels (SIL 1–4)** — a discrete scale quantifying the required reliability of a safety function, expressed as bounds on the probability of dangerous failure (either on-demand failure probability for low-demand safety functions, or failure rate per hour for high-demand/continuous-mode safety functions), with SIL 4 representing the most stringent integrity requirement and SIL 1 the least.
- **The safety lifecycle** — a structured, auditable engineering process spanning hazard and risk analysis, safety requirements specification, design and implementation, verification, validation, installation, operation, and eventual decommissioning, with specific required activities and documentation at each phase scaled to the target SIL.
- **Systematic and random hardware failure requirements** — distinguishing failures caused by design/implementation defects (systematic failures, addressed through rigorous development process discipline) from failures caused by random hardware component degradation (addressed through techniques such as redundancy, diagnostic coverage, and proof testing), reflecting the same aleatory/epistemic-adjacent distinction introduced under uncertainty quantification earlier in this curriculum.
- **Diagnostic coverage and hardware fault tolerance** — quantified measures of how effectively a system's built-in diagnostics detect dangerous faults, and how many independent faults a system architecture can tolerate before losing its safety function, both of which directly determine the achievable SIL for a given hardware architecture.

IEC 61508's parts most directly relevant to robotic systems include **IEC 61508-2** (hardware requirements) and **IEC 61508-3** (software requirements), the latter governing the development-process rigor (requirements traceability, coding standards, verification testing) required for safety-relevant software — directly relevant to the SIL/HIL testing, regression testing, and fault injection practices covered earlier in this chapter, since IEC 61508-3 compliance is substantially demonstrated through exactly this kind of structured, traceable test evidence.

### Machinery-Sector Derivative: IEC 62061 and ISO 13849

Two related standards translate IEC 61508's generic framework into the specific context of machinery safety, including industrial robots, using two related but distinct integrity metrics:

- **IEC 62061 — Safety of Machinery: Functional Safety of Safety-Related Electrical, Electronic, and Programmable Electronic Control Systems** applies SIL (as defined in IEC 61508) directly to machinery control systems, and is the more directly IEC-61508-aligned pathway for expressing safety-function integrity in a machinery/robotics context.
- **ISO 13849 — Safety of Machinery: Safety-Related Parts of Control Systems** offers an alternative integrity metric, the **Performance Level (PL a–e)**, expressed in terms of architectural categories (Category B, 1, 2, 3, 4) describing the structural fault-tolerance and diagnostic characteristics of a safety-related control system, alongside quantified metrics such as Mean Time to Dangerous Failure (MTTFd), Diagnostic Coverage (DC), and Common Cause Failure (CCF) susceptibility.

[Inference] The coexistence of two parallel integrity frameworks (SIL under IEC 62061, PL under ISO 13849) for machinery safety reflects differing historical origins — IEC 62061 as a more direct descendant of the general electronic-safety-systems framework, ISO 13849 evolved from earlier mechanical/electromechanical machinery safety practice — and industrial robot safety documentation frequently expresses requirements in whichever of the two frameworks is more established within a given regional or sectoral engineering tradition, though correspondence tables mapping between SIL and PL levels are commonly used where a project must reconcile both.

### Robot-Specific Safety Standards Built on This Foundation

- **ISO 10218-1/-2** — the primary robot- and robot-system-specific safety standard (covered in the context of certification and compliance testing earlier in this chapter), which specifies safety requirements for the robot itself (Part 1) and for robot systems and integration into a complete cell (Part 2), drawing on the functional safety integrity concepts from IEC 62061/ISO 13849 for any electronic safety functions the robot or cell implements (e.g., safety-rated monitored stop, safety-rated soft axis and space limiting).
- **ISO/TS 15066** — extends ISO 10218's collaborative-operation provisions specifically for collaborative robots, defining the SSM and PFL strategies covered in depth earlier in this curriculum; the safety functions implementing SSM (continuous distance/speed monitoring) and PFL (force/power limiting control) are themselves safety-related electronic control functions subject to the SIL/PL integrity requirements of IEC 62061/ISO 13849.
- **ISO 13482** — the safety standard for personal care robots (mobile servant and physical assistant robots), addressing a different hazard profile than industrial collaborative robots given deployment in uncontrolled home/healthcare environments with untrained bystanders, but similarly relying on functional-safety-integrity concepts for its electronic safety functions.
- **ANSI/RIA R15.06** — the U.S. national adoption of ISO 10218 (most recently updated to align with the 2025 ISO 10218 revision), functioning as the primary domestic regulatory reference point in the United States alongside the international ISO standard.

### Functional Safety Standards Hierarchy

```mermaid
flowchart TD
    A[IEC 61508 - Generic Functional Safety Base Standard] --> B[SIL Framework: Safety Integrity Levels 1-4]
    A --> C[Safety Lifecycle: Hazard Analysis through Decommissioning]
    A --> D[IEC 61508-2: Hardware Requirements]
    A --> E[IEC 61508-3: Software Requirements]
    B --> F[IEC 62061: Machinery-Specific SIL Application]
    B --> G[ISO 13849: Performance Level PL a-e Framework]
    F --> H[ISO 10218-1/2: Industrial Robot Safety Requirements]
    G --> H
    H --> I[ISO/TS 15066: Collaborative Robot SSM/PFL Requirements]
    H --> J[ANSI/RIA R15.06: US National Adoption]
    G --> K[ISO 13482: Personal Care Robot Safety]
    D --> L[HIL Testing: Hardware Fault Tolerance Validation]
    E --> M[SIL Testing, Regression Testing: Software Process Rigor Evidence]
    I --> N[Safety Zone Simulation: SSM/PFL Distance and Force Models]
```

### SIL and Performance Level Determination

Both frameworks require a structured risk assessment to determine the required integrity level for a given safety function, based on factors including the severity of potential harm, the frequency/duration of exposure to the hazard, and the possibility of avoiding or limiting the harm once the hazardous event begins:

| Factor | Lower Requirement Driver | Higher Requirement Driver |
| --- | --- | --- |
| Severity of potential injury | Minor, reversible injury | Severe, irreversible injury or death |
| Frequency/duration of exposure | Rare or brief exposure | Frequent or continuous exposure |
| Possibility of avoiding the hazard | High (slow-moving hazard, good visibility, trained operators) | Low (fast-onset hazard, poor detectability, untrained bystanders) |
| Probability of the hazardous event occurring | Low, given normal operation | High, given normal or foreseeable misuse |

This risk-assessment-driven determination is directly analogous to the risk-informed rigor scaling introduced under model credibility assessment frameworks earlier in this chapter: a higher assessed risk drives a requirement for a higher SIL or PL, which in turn drives requirements for more extensive verification, validation, diagnostic coverage, and architectural redundancy — meaning the same risk-to-rigor mapping principle governing simulation credibility also governs the underlying functional safety integrity requirements that simulation and HIL testing are ultimately validating compliance against.

### Practical Example — Structuring a SIL/PL Requirement Determination

```python
from dataclasses import dataclass
from enum import Enum

class Severity(Enum):
    MINOR_REVERSIBLE = 1
    SERIOUS_REVERSIBLE = 2
    SEVERE_IRREVERSIBLE_OR_DEATH = 3

class ExposureFrequency(Enum):
    RARE = 1
    OCCASIONAL = 2
    FREQUENT_CONTINUOUS = 3

class AvoidancePossibility(Enum):
    HIGH = 1     # slow, detectable, trained operators
    MEDIUM = 2
    LOW = 3      # fast onset, poor detectability, untrained bystanders

@dataclass
class SafetyFunctionRiskProfile:
    function_name: str
    severity: Severity
    exposure: ExposureFrequency
    avoidance: AvoidancePossibility

def estimate_required_sil(profile: SafetyFunctionRiskProfile) -> int:
    """
    Illustrative simplified scoring reflecting the general structure of
    risk-graph-based SIL/PL determination methods described in IEC 62061
    and ISO 13849 (not a reproduction of either standard's actual scoring
    tables, which are normatively defined and must be applied directly
    from the standard text for real determinations).
    """
    score = profile.severity.value + profile.exposure.value + profile.avoidance.value
    if score <= 4:
        return 1
    elif score <= 6:
        return 2
    elif score <= 8:
        return 3
    else:
        return 4

# Example: a collaborative robot's SSM protective-stop function,
# protecting against a severe injury hazard with frequent worker
# proximity and limited avoidance possibility given fast robot motion
ssm_profile = SafetyFunctionRiskProfile(
    function_name="SSM_protective_stop",
    severity=Severity.SEVERE_IRREVERSIBLE_OR_DEATH,
    exposure=ExposureFrequency.FREQUENT_CONTINUOUS,
    avoidance=AvoidancePossibility.LOW,
)
required_sil = estimate_required_sil(ssm_profile)
```

[Unverified] The scoring logic above is a simplified illustration of the general structure of risk-graph-based determination methods; actual SIL and PL requirement determination must be performed using the specific, normatively defined risk-graph or risk-matrix methodology given in the applicable standard (IEC 62061, ISO 13849, or a domain-specific derivative), not an approximated scoring function, since certification bodies require demonstrated application of the standard's own defined method.

### Connecting Functional Safety Requirements to Simulation and Testing Practice

The functional safety standards described here directly shape how the testing practices covered throughout this chapter must be structured to produce valid compliance evidence:

- **HIL rig fault injection** (covered earlier in this chapter) is the primary mechanism for demonstrating a safety function's **diagnostic coverage** — the required evidence that a given class of dangerous fault is actually detected, at the rate and within the time bound the target SIL/PL requires.
- **Statistical validation against real-world data** provides the evidence basis for claims about failure rate or probability-of-failure-on-demand figures that SIL/PL determinations are ultimately expressed in terms of.
- **Regression testing** across the software development lifecycle is a direct implementation of the ongoing verification discipline IEC 61508-3 requires for safety-related software, ensuring a previously demonstrated SIL-compliant behavior is not silently regressed by subsequent code changes.
- **Model credibility assessment frameworks**, applied to any simulation used as evidence for a functional-safety claim, determine whether that simulation's credibility is sufficient for the specific SIL/PL-driven rigor the safety function requires — a low-SIL, low-consequence safety function may tolerate simulation evidence that would be entirely inadequate for a SIL 3 or SIL 4 claim.

[Inference] The layered structure running from generic IEC 61508 through machinery-specific IEC 62061/ISO 13849 through robot-specific ISO 10218/ISO/TS 15066 reflects a general pattern in functional safety standardization: rather than each robotics-specific standard independently defining its own integrity framework, robot safety standards inherit and specialize a common, cross-industry functional safety vocabulary — meaning engineering evidence structures (SIL-mapped test coverage, diagnostic coverage documentation, safety lifecycle artifacts) developed for one IEC-61508-derived domain transfer conceptually, even if not directly, to robotics-specific compliance work.

**Related Topics:**

- Certification and compliance testing using simulation as the evidence-assembly process governed by these standards
- Safety zone and collision-avoidance simulation as the SSM/PFL-specific application of ISO/TS 15066
- Model credibility assessment frameworks for scaling simulation rigor to required SIL/PL
- Fault injection and edge-case testing as diagnostic-coverage evidence generation
- Hardware-in-the-loop rig design for functional safety hardware fault-tolerance validation
- Safety lifecycle documentation and audit trail requirements under IEC 61508-3