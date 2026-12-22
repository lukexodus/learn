## ISO 26262 Automotive Functional Safety

ISO 26262 is the international functional safety standard for electrical and electronic (E/E) systems in road vehicles. It defines a safety lifecycle and requirements for management, concept, system, hardware, software, production and supporting processes. It aims to keep malfunctioning behavior of E/E systems from causing unreasonable risk. Its central device is the **Automotive Safety Integrity Level (ASIL)**, which grades the rigor of development from ASIL A (lowest) to ASIL D (highest). QM (quality management) denotes no ASIL-specific requirements.

ISO 26262 adapts the generic IEC 61508 approach to automotive realities: high production volumes, long supply chains, tightly coupled hardware and software, and drivers as the fallback controller. It also matters beyond cars. Autonomous-vehicle, mobile-robot and delivery-robot teams often borrow its process, analysis methods and software practices, even where the standard is not legally in scope.

**Key Points**

- ISO 26262 addresses hazards from malfunctioning E/E behavior, not nominal performance or hazards of the intended function (that is the domain of SOTIF, ISO 21448).
- ASIL comes from three factors: severity (S), exposure (E) and controllability (C) of a hazardous event.
- Requirements scale with ASIL across process rigor, architectural measures, hardware metrics, software methods and independence of reviewers.
- Software and hardware development must be traceable from safety goals down to tests, with controlled configuration and change management.
- ASIL, SIL (IEC 61508) and Performance Level (ISO 13849-1) are not interchangeable, and informal mappings must not replace each standard's own requirements.

### Status and Edition History

| Item | Status (from sources retrieved) |
| --- | --- |
| ISO 26262:2018 (Edition 2) | The published edition in force, in twelve parts |
| ISO 26262 Edition 3 | Under development across the parts |

- A January 2024 industry blog reported that preparation for the third edition began in autumn 2023, and that an official release should not be expected before 2027. [ul](https://ul.com/sis/blog/what-to-expect-with-version-3-of-iso-26262)
- As of the sources retrieved, the draft of Part 3 had a 12-week DIS ballot starting on October 14, 2026. Drafts of Part 1 (vocabulary), Part 2 (management), Part 5 (hardware) and Part 6 (software) were also at the Draft International Standard enquiry stage. [ISO/DIS 26262-3 +4](https://genorma.com/en/standards/iso-dis-26262-3)
- Expected topics for the new edition include tailoring software requirements for AI and machine learning, fail-operational architectures, process safety, predictive maintenance and a more holistic approach to other technologies. Commentary also expects alignment with ISO/TS 5083 and ISO/PAS 8800, attention to SOTIF, updated software development requirements and security-related risks from connectivity and over-the-air updates. [ul](https://ul.com/sis/blog/what-to-expect-with-version-3-of-iso-26262)[ul](https://ul-proxy-cn.ul.com/sis/blog/what-to-expect-with-version-3-of-iso-26262)
- The draft scope exempts systems and components already released for production or under development before publication. It handles alterations and integration of existing systems by tailoring the safety lifecycle. [genorma](https://genorma.com/en/standards/iso-dis-26262-3/amp)
- Draft content can change before publication. This document describes the 2018 edition as the baseline and flags draft-related points separately. Confirm the current edition before applying it to a project.

### Scope and Applicability

- The standard applies to safety-related systems that include one or more E/E systems installed in series-production road vehicles. The draft vocabulary part describes this scope as excluding mopeds. Motorcycles are addressed in a dedicated part of the 2018 edition [Inference: Part 12 adapts the standard for motorcycles]. [iso](https://www.iso.org/standard/90020.html)
- The draft Part 3 states that it covers hazards caused by malfunctioning behavior of safety-related E/E systems, including their interaction, and does not address unique E/E systems in special vehicles such as those designed for drivers with disabilities. [genorma](https://genorma.com/en/standards/iso-dis-26262-3/amp)
- It does not address hazards such as electric shock, fire, smoke, heat, radiation, toxicity, flammability, corrosion or release of energy, unless malfunctioning E/E behavior directly causes them. [iso](https://mbs.isolutions.iso.org/standard/90022.html?browse=tc)
- The standard does not address the nominal performance of E/E systems, so a system that works exactly as designed but is unsafe in some situation is outside its scope. That gap is what SOTIF (ISO 21448) addresses.

**Relevance to Robotics and Automation**

| Product | Typical framework |
| --- | --- |
| Series-production road vehicle E/E systems, including automated driving functions | ISO 26262, with SOTIF (ISO 21448), cybersecurity (ISO/SAE 21434) and AI-related guidance |
| Industrial AGV or AMR in a factory | ISO 3691-4, ANSI/A3 R15.08, ISO 13849-1 |
| Industrial robot arm | ISO 10218, ISO 13849-1 or IEC 62061 |
| Process-plant safety instrumented systems | IEC 61511 |
| Off-highway and agricultural machinery | Sector standards such as ISO 25119 for agricultural machinery |
| Sidewalk or public-space delivery robot | Often outside ISO 26262 scope; teams may apply it voluntarily [Inference: whether such devices count as road vehicles depends on classification and jurisdiction] |

### Structure of the Standard

| Part | Title | Focus |
| --- | --- | --- |
| 1 | Vocabulary | Definitions used across the series |
| 2 | Management of functional safety | Safety culture, planning, safety case, confirmation measures |
| 3 | Concept phase | Item definition, hazard analysis and risk assessment (HARA), functional safety concept |
| 4 | Product development at the system level | Technical safety concept, system design, integration, safety validation, release |
| 5 | Product development at the hardware level | Hardware requirements, design, architectural metrics, random hardware failure evaluation |
| 6 | Product development at the software level | Software requirements, architecture, unit design, verification, integration, testing |
| 7 | Production, operation, service and decommissioning | Production control, field monitoring, service |
| 8 | Supporting processes | Configuration and change management, verification, tool confidence, software component qualification, hardware element evaluation, proven in use |
| 9 | ASIL-oriented and safety-oriented analyses | ASIL decomposition, dependent failure analysis, FMEA, FTA |
| 10 | Guidelines | Informative guidance on applying the standard |
| 11 | Semiconductors | Guidelines for applying the standard to semiconductor devices |
| 12 | Motorcycles | Adaptation for motorcycles |

- The management part (Part 2) covers project-independent organizational requirements and project-specific management over the concept and development phases and over production, operation, service and decommissioning. [iso](https://www.iso.org/standard/90021.html?browse=tc)
- The hardware part covers general hardware topics, hardware safety requirements, design, architectural metrics, evaluation of safety goal violations from random hardware failures, and integration and verification. It applies to programmable elements such as ASICs, FPGAs and PLDs as well as non-programmable ones. [iso](https://www.iso.org/standard/90024.html?browse=tc)
- The software part covers software integration and verification, testing of embedded software, and requirements for configurable software. [iso](https://www.iso.org/contents/data/standard/09/00/90025.html)
- The supporting processes part in its draft lists topics including safety requirements management, configuration and change management, verification, documentation, confidence in software tools, qualification of software components, evaluation of hardware elements, proven-in-use arguments, interfacing with applications out of scope, and integrating systems not developed to ISO 26262. [iso](https://www.iso.org/standard/90027.html)

### Safety Lifecycle and V-Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 770 470" width="770" height="470" role="img">
<title>ISO 26262 V-Model and Parts Mapping (svg_diagram)</title>
<text x="385" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">ISO 26262 V-Model and Parts Mapping (svg_diagram)</text>
<rect x="20" y="50" width="210" height="44" rx="6" fill="#4f6bed" fill-opacity="0.25" stroke="#2b3f9e" stroke-width="1.5" />
<text x="125" y="69" text-anchor="middle" font-size="11" fill="currentColor">Item definition</text>
<text x="125" y="84" text-anchor="middle" font-size="11" fill="currentColor">(Part 3)</text>
<rect x="70" y="120" width="210" height="44" rx="6" fill="#4f6bed" fill-opacity="0.25" stroke="#2b3f9e" stroke-width="1.5" />
<text x="175" y="139" text-anchor="middle" font-size="11" fill="currentColor">HARA, safety goals, ASIL</text>
<text x="175" y="154" text-anchor="middle" font-size="11" fill="currentColor">(Part 3)</text>
<rect x="120" y="190" width="210" height="44" rx="6" fill="#4f6bed" fill-opacity="0.25" stroke="#2b3f9e" stroke-width="1.5" />
<text x="225" y="209" text-anchor="middle" font-size="11" fill="currentColor">Functional and technical</text>
<text x="225" y="224" text-anchor="middle" font-size="11" fill="currentColor">safety concept (Parts 3, 4)</text>
<rect x="170" y="260" width="210" height="44" rx="6" fill="#4f6bed" fill-opacity="0.25" stroke="#2b3f9e" stroke-width="1.5" />
<text x="275" y="279" text-anchor="middle" font-size="11" fill="currentColor">HW / SW requirements and design</text>
<text x="275" y="294" text-anchor="middle" font-size="11" fill="currentColor">(Parts 5, 6)</text>
<rect x="275" y="330" width="210" height="44" rx="6" fill="#27ae60" fill-opacity="0.25" stroke="#1e8449" stroke-width="1.5" />
<text x="380" y="349" text-anchor="middle" font-size="11" fill="currentColor">HW and SW implementation</text>
<text x="380" y="364" text-anchor="middle" font-size="11" fill="currentColor">(Parts 5, 6)</text>
<rect x="390" y="260" width="210" height="44" rx="6" fill="#f2994a" fill-opacity="0.25" stroke="#d9772b" stroke-width="1.5" />
<text x="495" y="279" text-anchor="middle" font-size="11" fill="currentColor">HW / SW integration and testing</text>
<text x="495" y="294" text-anchor="middle" font-size="11" fill="currentColor">(Parts 5, 6)</text>
<rect x="440" y="190" width="210" height="44" rx="6" fill="#f2994a" fill-opacity="0.25" stroke="#d9772b" stroke-width="1.5" />
<text x="545" y="209" text-anchor="middle" font-size="11" fill="currentColor">System integration and testing</text>
<text x="545" y="224" text-anchor="middle" font-size="11" fill="currentColor">(Part 4)</text>
<rect x="490" y="120" width="210" height="44" rx="6" fill="#f2994a" fill-opacity="0.25" stroke="#d9772b" stroke-width="1.5" />
<text x="595" y="139" text-anchor="middle" font-size="11" fill="currentColor">Item integration, vehicle level</text>
<text x="595" y="154" text-anchor="middle" font-size="11" fill="currentColor">(Part 4)</text>
<rect x="540" y="50" width="210" height="44" rx="6" fill="#eb5757" fill-opacity="0.22" stroke="#c0392b" stroke-width="1.5" />
<text x="645" y="69" text-anchor="middle" font-size="11" fill="currentColor">Safety validation and release</text>
<text x="645" y="84" text-anchor="middle" font-size="11" fill="currentColor">(Part 4; Part 7 production)</text>
<line x1="125" y1="94" x2="175" y2="118" stroke="currentColor" stroke-width="1.5" marker-end="url(#v)" />
<line x1="175" y1="164" x2="225" y2="188" stroke="currentColor" stroke-width="1.5" marker-end="url(#v)" />
<line x1="225" y1="234" x2="275" y2="258" stroke="currentColor" stroke-width="1.5" marker-end="url(#v)" />
<line x1="275" y1="304" x2="340" y2="328" stroke="currentColor" stroke-width="1.5" marker-end="url(#v)" />
<line x1="440" y1="330" x2="495" y2="306" stroke="currentColor" stroke-width="1.5" marker-end="url(#v)" />
<line x1="495" y1="260" x2="545" y2="236" stroke="currentColor" stroke-width="1.5" marker-end="url(#v)" />
<line x1="545" y1="190" x2="595" y2="166" stroke="currentColor" stroke-width="1.5" marker-end="url(#v)" />
<line x1="595" y1="120" x2="645" y2="96" stroke="currentColor" stroke-width="1.5" marker-end="url(#v)" />
<line x1="230" y1="72" x2="540" y2="72" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<line x1="280" y1="142" x2="490" y2="142" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<line x1="330" y1="212" x2="440" y2="212" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<line x1="380" y1="282" x2="390" y2="282" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<rect x="20" y="392" width="730" height="28" rx="6" fill="#9b9b9b" fill-opacity="0.18" stroke="#888888" stroke-width="1.5" />
<text x="385" y="411" text-anchor="middle" font-size="12" fill="currentColor">Part 2: management | Part 8: supporting processes | Part 9: ASIL-oriented analyses</text>
<text x="385" y="446" text-anchor="middle" font-size="12" fill="currentColor">Dashed lines pair each specification level with the verification or validation that checks it</text>
</svg>

```mermaid
flowchart TD
    A["Item definition<br/>function, boundary, interfaces, assumptions"] --> B["HARA<br/>hazardous events, S/E/C, ASIL"]
    B --> C["Safety goals<br/>ASIL, safe state, FTTI"]
    C --> D["Functional safety concept<br/>safety mechanisms, allocation to architecture"]
    D --> E["Technical safety concept<br/>technical safety requirements, system design"]
    E --> F["Hardware safety requirements<br/>Part 5"]
    E --> G["Software safety requirements<br/>Part 6"]
    F --> H["HW design, metrics, integration tests"]
    G --> I["SW architecture, units, integration tests"]
    H --> J["Item integration and testing"]
    I --> J
    J --> K["Safety validation<br/>do safety goals hold at vehicle level"]
    K --> L["Functional safety assessment<br/>and release for production"]
    L --> M["Production, field monitoring, service<br/>Part 7"]
```

### Management of Functional Safety (Part 2)

- **Safety culture and competence.** The organization establishes a safety culture, defines roles and ensures people have competence appropriate to their safety tasks.
- **Safety plan.** The project defines lifecycle tailoring, activities, responsibilities, work products, schedules and review points.
- **Safety case.** The safety case argues, with evidence, that the item is acceptably safe. It links safety goals to requirements, analyses, verification results and confirmation measures.
- **Confirmation measures.** Three types exist: confirmation reviews (checking specific work products), functional safety audits (checking process adherence) and functional safety assessments (judging whether safety is achieved). The required independence of the reviewer grows with ASIL, up to independence from the developing organization's management at the highest levels [Unverified: confirm independence levels per ASIL in the licensed Part 2].
- **Distributed development.** Customers and suppliers agree on a development interface agreement that assigns safety activities, work products and ASIL responsibilities.
- **Tailoring.** The lifecycle can be tailored where justified, for example for modifications to proven items, with documented rationale.

### Concept Phase: Item Definition, HARA and Safety Goals (Part 3)

#### Item Definition

The item definition describes the function, boundary, interfaces to other items and the environment, operating modes, legal requirements and assumptions. A vague item definition is a leading cause of later rework, because the HARA depends on it.

#### Hazard Analysis and Risk Assessment

The HARA identifies hazardous events by combining malfunctioning behaviors with operational situations. Each event is classified by severity, exposure and controllability.

| Severity | Meaning (paraphrased) |
| --- | --- |
| S0 | No injuries |
| S1 | Light and moderate injuries |
| S2 | Severe and life-threatening injuries, survival probable |
| S3 | Life-threatening injuries with uncertain survival, or fatal |

| Exposure | Informative guidance on how often or how long the situation occurs |
| --- | --- |
| E0 | Incredible |
| E1 | Very low probability |
| E2 | Low probability (situation present in under about 1% of operating time) |
| E3 | Medium probability (about 1–10%) |
| E4 | High probability (over about 10%, or most drives) |

| Controllability | Informative guidance on avoiding harm |
| --- | --- |
| C0 | Controllable in general |
| C1 | Simply controllable (about 99% or more of drivers or participants can avoid harm) |
| C2 | Normally controllable (about 90% or more) |
| C3 | Difficult to control or uncontrollable (under about 90%) |

[Unverified: the percentage and time boundaries are informative examples from Part 3 Annex B. Confirm them in the licensed text.]

#### ASIL Determination

|  | C1 | C2 | C3 |
| --- | --- | --- | --- |
| **S1, E1** | QM | QM | QM |
| **S1, E2** | QM | QM | QM |
| **S1, E3** | QM | QM | A |
| **S1, E4** | QM | A | B |
| **S2, E1** | QM | QM | QM |
| **S2, E2** | QM | QM | A |
| **S2, E3** | QM | A | B |
| **S2, E4** | A | B | C |
| **S3, E1** | QM | QM | A |
| **S3, E2** | QM | A | B |
| **S3, E3** | A | B | C |
| **S3, E4** | B | C | D |

A useful memory aid is that for S, E and C all at least 1, the sum $S + E + C$ gives QM for 6 or less, ASIL A for 7, B for 8, C for 9 and D for 10. Any class of S0, E0 or C0 gives QM.

**Example**

```python
def asil(s: int, e: int, c: int) -> str:
    """ASIL from severity S0-S3, exposure E0-E4, controllability C0-C3."""
    if s == 0 or e == 0 or c == 0:
        return "QM"
    return {7: "A", 8: "B", 9: "C", 10: "D"}.get(s + e + c, "QM")


EVENTS = [
    ("Loss of braking during normal driving",     3, 4, 3),
    ("Unintended steering torque on motorway",    3, 4, 2),
    ("Unintended door unlock while parked",       1, 3, 3),
    ("Rear camera image freeze while reversing",  2, 3, 2),
    ("Infotainment screen reboot",                0, 4, 1),
]

if __name__ == "__main__":
    for name, s, e, c in EVENTS:
        print(f"{name:<42} S{s} E{e} C{c} -> ASIL {asil(s, e, c)}")
```

**Output**

```text
Loss of braking during normal driving      S3 E4 C3 -> ASIL D
Unintended steering torque on motorway     S3 E4 C2 -> ASIL C
Unintended door unlock while parked        S1 E3 C3 -> ASIL A
Rear camera image freeze while reversing   S2 E3 C2 -> ASIL A
Infotainment screen reboot                 S0 E4 C1 -> ASIL QM
```

The S, E and C values in this example are illustrative. A real HARA needs documented operational situations and justified ratings, reviewed by people with vehicle-level knowledge.

#### Safety Goals and the Functional Safety Concept

- Each hazardous event with an ASIL (or a QM event worth tracking) leads to a **safety goal**: a top-level requirement stating the safety outcome, such as "avoid unintended loss of braking", with its ASIL and **safe state**.
- A safety goal also records the **fault tolerant time interval (FTTI)**: the time span in which a fault can exist in the item before a hazardous event could occur if no safety mechanism acts.
- The **functional safety concept** derives functional safety requirements, allocates them to architectural elements and defines warning, degradation and fault-reaction strategies.

### System-Level Development (Part 4)

#### Technical Safety Concept and Architecture

The technical safety concept refines functional safety requirements into technical requirements and a system architecture that includes safety mechanisms. Common architectural patterns:

| Pattern | Idea | Typical use |
| --- | --- | --- |
| Monitor and fail-safe reaction | A monitor checks the main function and forces a safe state on failure | Fail-silent or fail-safe functions |
| Redundant channels with comparison | Two channels compute the same result and a comparator detects disagreement | Detecting random faults |
| Diverse redundancy | Channels use different hardware or software to reduce common-cause failure | High-ASIL functions |
| Fail-operational redundancy | Three channels or two channels with fault isolation keep operating after a fault | Automated driving, steer-by-wire |
| Watchdog | An independent timing monitor detects loss of execution | Processor and software supervision |
| Safe state with degraded mode | Reduced functionality continues for a defined emergency operation time | Limp-home modes |

The **fault handling time** must fit within the FTTI:

$$T_{diag} + T_{react} \leq FTTI$$

where $T_{diag}$ is the fault detection time (including the diagnostic test interval) and $T_{react}$ is the fault reaction time. For example, a 100 ms FTTI with 20 ms detection and 50 ms reaction leaves 30 ms of margin. Where fail-operational behavior is needed, an emergency operation tolerance time also applies.

#### Integration, Validation and Release

- **Integration and testing** verify that the system implements the technical safety requirements, including fault injection to check safety mechanism behavior.
- **Safety validation** checks at vehicle level that the safety goals are achieved, using test drives, hardware-in-the-loop and fault injection, and reviews against the HARA assumptions.
- **Release for production** follows the functional safety assessment and requires the safety case and the production documentation to be complete.

### ASIL Decomposition and Independence (Part 9)

ASIL decomposition allows a safety requirement to be split into redundant requirements implemented by sufficiently independent elements, each with a lower ASIL. The notation shows the decomposed ASIL with the original in brackets, for example B(D).

| Original ASIL | Allowed decompositions |
| --- | --- |
| D | D(D) + QM(D), C(D) + A(D), B(D) + B(D) |
| C | C(C) + QM(C), B(C) + A(C) |
| B | B(B) + QM(B), A(B) + A(B) |
| A | A(A) + QM(A) |

Decomposition is valid only when the two elements are sufficiently independent. Part 9 therefore requires:

- **Dependent failure analysis (DFA)** covering common-cause failures (shared power, clock, software, environment, design errors) and cascading failures between elements.
- **Freedom from interference** between elements of different ASIL that share resources.
- The requirements still need to be developed with the process rigor of the original ASIL for certain elements, such as the safety requirement itself [Inference: confirm the rules in Part 9 for each decomposition].

Other analyses in Part 9 include FMEA and FTA, which support safety goal analysis, architecture evaluation and hardware metrics.

### Hardware Development (Part 5)

#### Failure Classification

Hardware failures are classified for safety-related elements as:

- **Safe faults**: do not significantly increase the probability of violating a safety goal.
- **Single-point faults**: directly violate a safety goal, with no safety mechanism coverage.
- **Residual faults**: the portion of a fault not covered by a safety mechanism.
- **Multiple-point faults**: violate a safety goal only in combination with other faults. They can be detected, perceived (noticed by the driver) or latent (not detected or perceived).

#### Architectural Metrics and Targets

Two architecture metrics are evaluated:

$$SPFM = 1 - \frac{\sum \left(\lambda_{SPF} + \lambda_{RF}\right)}{\sum \lambda_{SR}}$$



$$LFM = 1 - \frac{\sum \lambda_{MPF,latent}}{\sum \lambda_{SR} - \sum \left(\lambda_{SPF} + \lambda_{RF}\right)}$$

where $\lambda_{SR}$ is the failure rate of safety-related hardware elements. Failure rates are usually stated in FIT, where 1 FIT is $10^{-9}$ failures per hour.

| ASIL | SPFM target | LFM target | PMHF target (random hardware failures) |
| --- | --- | --- | --- |
| A | No target | No target | No target |
| B | $\geq 90\%$ | $\geq 60\%$ | $< 10^{-7}$ per hour (100 FIT) |
| C | $\geq 97\%$ | $\geq 80\%$ | $< 10^{-7}$ per hour (100 FIT) |
| D | $\geq 99\%$ | $\geq 90\%$ | $< 10^{-8}$ per hour (10 FIT) |

[Unverified: confirm the strength of the requirement and the alternative evaluation methods in the licensed Part 5.] The probabilistic metric for random hardware failures (PMHF) uses the failure rates, diagnostic coverage and exposure durations of the element's faults. The exact calculation depends on the architecture and the standard's guidance in Parts 5 and 10.

**Example**

```python
from dataclasses import dataclass

TARGETS = {"A": (None, None), "B": (90.0, 60.0), "C": (97.0, 80.0), "D": (99.0, 90.0)}


@dataclass(frozen=True)
class Mode:
    name: str
    fit: float
    kind: str            # "safe" or "direct" (can violate the safety goal)
    dc: float = 0.0      # coverage by a safety mechanism (direct modes)
    dc_latent: float = 0.0  # coverage of the mechanism's own latent faults


MODES = [
    Mode("mcu_wrong_output", 50, "direct", 0.99, 0.90),
    Mode("mcu_stuck_output", 30, "direct", 0.90, 0.60),
    Mode("mcu_benign",       20, "safe"),
    Mode("psu_overvoltage",  15, "direct", 0.97, 0.90),
    Mode("psu_undervoltage", 10, "safe"),
    Mode("sensor_drift",     25, "direct", 0.95, 0.80),
]


def metrics(modes):
    total = sum(m.fit for m in modes)
    spf_rf = sum(m.fit * (1.0 - m.dc) for m in modes if m.kind == "direct")
    latent = sum(m.fit * m.dc * (1.0 - m.dc_latent) for m in modes if m.kind == "direct")
    spfm = 100.0 * (1.0 - spf_rf / total)
    lfm = 100.0 * (1.0 - latent / (total - spf_rf))
    return total, spfm, lfm


if __name__ == "__main__":
    total, spfm, lfm = metrics(MODES)
    print(f"{'total failure rate':<19}: {total:.2f} FIT")
    print(f"{'SPFM':<19}: {spfm:.2f} %")
    print(f"{'LFM':<19}: {lfm:.2f} %")
    print(f"{'ASIL':<8}{'SPFM target':<13}{'LFM target':<13}result")
    best = "none"
    ok_so_far = True
    for asil, (st, lt) in TARGETS.items():
        failed = []
        if st is not None and spfm < st:
            failed.append("SPFM")
        if lt is not None and lfm < lt:
            failed.append("LFM")
        st_s = "n/a" if st is None else f">= {st:.0f} %"
        lt_s = "n/a" if lt is None else f">= {lt:.0f} %"
        res = "met" if not failed else f"not met ({', '.join(failed)})"
        print(f"{asil:<8}{st_s:<13}{lt_s:<13}{res}")
        if ok_so_far and not failed:
            best = asil
        else:
            ok_so_far = False
    print(f"highest ASIL supported by these metrics: {best}")
```

**Output**

```text
total failure rate : 150.00 FIT
SPFM               : 96.53 %
LFM                : 84.84 %
ASIL    SPFM target  LFM target   result
A       n/a          n/a          met
B       >= 90 %      >= 60 %      met
C       >= 97 %      >= 80 %      not met (SPFM)
D       >= 99 %      >= 90 %      not met (SPFM, LFM)
highest ASIL supported by these metrics: B
```

**Key Points**

- The example failure modes, FIT values and diagnostic coverage figures are invented for illustration. Real values come from failure-mode analysis, supplier data and justified diagnostic coverage claims.
- Single-point and residual faults dominate SPFM, so improving diagnostic coverage on the largest direct failure modes is the most effective lever.
- Latent-fault coverage of the safety mechanism itself drives LFM, so a mechanism with no self-test can limit the ASIL even when its main coverage is high.
- Meeting the metrics is one requirement among several. Systematic-fault controls, dependent failure analysis and evaluation of random hardware failures against the PMHF target are also needed.

#### Other Hardware Topics

- **Safety mechanisms**: lockstep cores, ECC memory, built-in self-test, plausibility checks, redundant sensing, watchdogs and supply monitoring.
- **Programmable hardware**: the requirements apply to ASICs, FPGAs and PLDs, with further guidance in dedicated informative parts for semiconductors.
- **Evaluation of hardware elements**: components not developed to ISO 26262 can be evaluated by analysis, testing or proven-in-use arguments.

### Software Development (Part 6)

#### Phases

1. **Software safety requirements** derived from the technical safety requirements, with ASIL.
2. **Software architectural design**, including interfaces, resource allocation, error detection and handling, and measures for freedom from interference.
3. **Software unit design and implementation** under coding guidelines.
4. **Software unit verification** by review, analysis and testing.
5. **Software integration and verification** at component and system level.
6. **Verification of software safety requirements** on the target environment.
7. Requirements for **configurable software**, such as calibration data and variant parameters.

#### Method Recommendations by ASIL

The standard presents methods in tables with recommendation levels by ASIL. A selection is shown below. Verify exact entries in the licensed Part 6.

| Method area | Typical recommendation pattern |
| --- | --- |
| Restricted language subset and coding guidelines (for example MISRA) | Recommended at every ASIL, with higher strength at higher ASIL |
| Low complexity, small interfaces, limited use of dynamic objects | Strongly recommended at higher ASIL |
| Defensive programming, range checks, plausibility checks | Recommended, stronger at higher ASIL |
| Requirements-based unit tests | Strongly recommended for all ASIL |
| Statement and branch coverage | Strongly recommended for higher ASIL |
| MC/DC coverage | Strongly recommended at ASIL D [Unverified: confirm per-ASIL levels] |
| Fault injection and back-to-back model-versus-code tests | Recommended, stronger at higher ASIL |
| Resource usage, timing and stack analysis | Recommended, stronger at higher ASIL |

#### Freedom from Interference

When software of different ASIL runs on the same processor, the higher-ASIL software must be protected from interference by lower-ASIL or QM software. Interference types are:

- **Memory**: corruption of code, data or stack (mitigations: memory protection unit, hypervisor, partitioning).
- **Timing and execution**: starvation or deadline misses (mitigations: partitioned scheduling, execution time budgets, watchdogs).
- **Information exchange**: corrupted, delayed, lost or stale messages (mitigations: end-to-end protection with CRC, counters and timeouts).

```mermaid
flowchart LR
    subgraph QMP["QM partition - application and comfort functions"]
        QA["Perception and planning<br/>non-safety software"]
    end
    subgraph SAFEP["ASIL partition - safety software"]
        SW["Safety monitor and limiter"]
        SS["Safe-state handler"]
    end
    subgraph PLAT["Platform safety services"]
        MPU["MPU / hypervisor<br/>memory protection"]
        SCH["Partitioned scheduler<br/>time budgets"]
        WD["External watchdog"]
        E2E["End-to-end protection<br/>CRC, counters, timeouts"]
    end
    QA -- "requests via E2E-protected interface" --> E2E
    E2E --> SW
    SW --> SS
    MPU --- SAFEP
    MPU --- QMP
    SCH --- SAFEP
    WD --> SS
```

#### Coding and Verification Practices

- Use a defined language subset and coding guideline, enforced by static analysis in continuous integration.
- Keep functions small and complexity bounded, and avoid constructs that hinder analysis, such as unbounded recursion or unrestricted dynamic memory in safety code.
- Verify with requirements-based tests, structural coverage measured on the target or an equivalent environment, and static analysis for runtime errors.
- Treat configuration data as software, with verification and version control.
- Plan for over-the-air updates through change and release control, regression testing and rollback strategies [Inference: the update mechanism itself must be assessed for safety and security impact].

#### Machine Learning and Complex Software

[Inference] The 2018 edition predates widespread use of machine learning in safety functions and offers no dedicated ML process. The next edition is expected to tailor Part 6 requirements for ML. Current practice often keeps ML perception outside the safety-rated path, bounding its output with a deterministic, verified safety layer and addressing the intended-function limitations through SOTIF analysis and AI-specific guidance such as ISO/PAS 8800. [ul](https://ul.com/sis/blog/what-to-expect-with-version-3-of-iso-26262)

### Supporting Processes (Part 8)

| Process | Purpose |
| --- | --- |
| Overall management of safety requirements | Maintain traceability from safety goals to requirements and tests, including status and allocation |
| Configuration management | Baseline and control all work products, tools and versions |
| Change management | Analyze impact of changes on safety, and re-verify accordingly |
| Verification | Review, analysis and test of work products against inputs |
| Documentation management | Control safety documents |
| Confidence in the use of software tools | Evaluate tools that could introduce or fail to detect errors |
| Qualification of software components | Show suitability of reused or third-party software components |
| Evaluation of hardware elements | Assess components not developed to ISO 26262 |
| Proven in use | Argue suitability from field experience |
| Interfacing out-of-scope applications and integrating non-ISO 26262 systems | Handle systems and applications outside the standard's scope |

#### Software Tool Confidence

Each tool use is classified by the possibility that the tool introduces or fails to detect errors:

| Tool impact | Meaning |
| --- | --- |
| TI1 | No possibility of introducing or failing to detect errors in a safety-related item |
| TI2 | Such a possibility exists |

| Tool error detection | Meaning |
| --- | --- |
| TD1 | High confidence that a tool malfunction will be prevented or detected |
| TD2 | Medium confidence |
| TD3 | Low or no confidence |

| TI | TD | Resulting tool confidence level |
| --- | --- | --- |
| TI1 | any | TCL1 |
| TI2 | TD1 | TCL1 |
| TI2 | TD2 | TCL2 |
| TI2 | TD3 | TCL3 |

Higher confidence levels require more qualification effort, such as validation, evaluation of the development process or use of a certified tool. Compilers, code generators, static analyzers, test tools and build systems are typical subjects.

#### Safety Element out of Context (SEooC)

A SEooC is an element developed without knowing the final item, such as a microcontroller, middleware or a perception module. The developer states assumptions about the intended use, including assumed ASIL and safety requirements. The integrator then checks those assumptions against the real item and closes gaps. The development interface agreement and the safety manual are the key communication documents.

### Production, Operation, Service and Decommissioning (Part 7)

- **Production**: a production control plan keeps the safety-related characteristics of the manufactured item aligned with the design, including end-of-line testing of safety mechanisms and traceability of components.
- **Operation and service**: instructions for repair, diagnostics and software updates need to preserve safety. Field monitoring collects data on failures and incidents.
- **Field feedback**: findings on safety goal violations or unexpected failure rates trigger analysis and, where needed, corrective action under change management.
- **Decommissioning**: defines safe handling of safety-related components at end of life.

### Related Standards

| Standard | Relationship |
| --- | --- |
| IEC 61508 | Generic functional safety parent standard that ISO 26262 adapts |
| ISO 21448 (SOTIF) | Hazards from intended-function limitations and foreseeable misuse in situations outside what ISO 26262 covers |
| ISO/SAE 21434 | Automotive cybersecurity engineering |
| ISO/PAS 8800 | Safety and AI in road vehicles |
| UL 4600 | Safety case standard for autonomous products |
| Automotive SPICE | Process capability model commonly used alongside ISO 26262 |
| UNECE regulations on cybersecurity and software updates | Regulatory requirements for cybersecurity management and software update management [Unverified: confirm current scope and applicability dates] |
| ISO 13849-1, IEC 62061, ISO 3691-4 | Machinery and mobile-machine safety in non-road-vehicle contexts |

ISO 26262 is limited to malfunctioning behavior and does not cover situational awareness or the intended functionality, which is why SOTIF is used alongside it. [ul](https://ul.com/sis/blog/what-to-expect-with-version-3-of-iso-26262)

### Traceability Automation

Traceability from safety goal to requirement, design and test is a core evidence item, and it is easy to check automatically. The script below applies a project policy that scales verification effort with ASIL. The policy is not defined by the standard.

```python
from dataclasses import dataclass, field

POLICY = {"QM": 0, "A": 1, "B": 1, "C": 2, "D": 2}  # min distinct verification methods


@dataclass
class Req:
    rid: str
    asil: str
    parent: "str | None"
    design: list = field(default_factory=list)
    tests: list = field(default_factory=list)
    methods: set = field(default_factory=set)


def check(req: Req) -> list:
    issues = []
    if req.parent is None:
        issues.append("no parent safety goal or requirement")
    if not req.design:
        issues.append("no design element linked")
    if not req.tests:
        issues.append("no test linked")
    need = POLICY[req.asil]
    if len(req.methods) < need:
        issues.append(f"needs >= {need} verification methods, has {len(req.methods)}")
    return issues


if __name__ == "__main__":
    reqs = [
        Req("R-001", "D", "SG-01", ["D-10"], ["T-100", "T-101"], {"unit_test", "fault_injection"}),
        Req("R-002", "D", "SG-01", ["D-11"], ["T-102"], {"unit_test"}),
        Req("R-003", "B", "SG-02", [], ["T-200"], {"hil_test"}),
        Req("R-004", "C", None, ["D-12"], [], set()),
        Req("R-005", "QM", "SG-03", ["D-20"], ["T-300"], {"review"}),
    ]
    bad = 0
    for r in reqs:
        issues = check(r)
        if not issues:
            print(f"{r.rid} (ASIL {r.asil}): OK")
        else:
            bad += 1
            print(f"{r.rid} (ASIL {r.asil}): {len(issues)} issue(s)")
            for i in issues:
                print(f"  - {i}")
    print(f"traceability gaps in {bad} of {len(reqs)} requirements")
```

**Output**

```text
R-001 (ASIL D): OK
R-002 (ASIL D): 1 issue(s)
  - needs >= 2 verification methods, has 1
R-003 (ASIL B): 1 issue(s)
  - no design element linked
R-004 (ASIL C): 3 issue(s)
  - no parent safety goal or requirement
  - no test linked
  - needs >= 2 verification methods, has 0
traceability gaps in 3 of 5 requirements
```

A continuous-integration pipeline can map these checks to lifecycle evidence:

```yaml
pipeline:
  - stage: static_analysis
    purpose: "Coding guideline compliance, runtime-error analysis"
    evidence: "analysis report archived per baseline"
  - stage: unit_test
    purpose: "Requirements-based tests with structural coverage"
    evidence: "test report, coverage report (statement/branch/MC-DC per project policy)"
  - stage: integration_test
    purpose: "Software integration and interface tests, SIL/HIL where applicable"
    evidence: "integration test report"
  - stage: fault_injection
    purpose: "Safety mechanism behavior under injected faults"
    evidence: "fault injection report mapped to safety mechanisms"
  - stage: traceability_check
    purpose: "Goal to requirement to design to test linkage"
    evidence: "traceability matrix with gap list"
  - stage: tool_qualification_log
    purpose: "Tool versions and qualification status under configuration control"
    evidence: "tool confidence records"
  - stage: baseline
    purpose: "Signed, reproducible release candidate"
    evidence: "baseline record, change log, release approval"
```

### Applying ISO 26262 Concepts in Robotics and Autonomy

- **Process transfer.** Item definition, HARA, safety goals, traceability, independence of assessment and change control translate well to mobile robots and automated machines, even when a different standard governs compliance.
- **Hazard classification.** Machinery standards use their own risk methods. Teams that adopt ASIL-like grading for internal prioritization should keep legal conformity evidence in the format the governing standard requires.
- **Autonomy.** Perception and planning for automated driving raise intended-function limitations, which SOTIF and safety-case approaches address.
- **Mixed-criticality software.** Partitioning, end-to-end protection, watchdogs and safe-state handlers apply wherever safety and non-safety software share a platform.
- **Middleware and operating systems.** Commercially available middleware and RTOS products with functional safety certification exist. Verify the certificate scope, the assumed ASIL and the integration conditions before relying on them.
- **No automatic equivalence.** ASIL, SIL and PL are defined differently, and an informal mapping is not a conformity claim.

### Common Pitfalls

- **Weak item definition.** An incomplete boundary or missing assumptions undermine the HARA.
- **Treating the HARA as a one-time task.** Late changes to function, environment or operating situations need re-assessment.
- **Optimistic controllability and exposure ratings** without evidence or review.
- **Unjustified ASIL decomposition.** Decomposing without a dependent failure analysis or independence argument.
- **Ignoring freedom from interference** when QM and ASIL software share a processor.
- **Metrics without mechanisms.** Claiming diagnostic coverage without verified safety mechanisms or latent-fault coverage.
- **Unqualified tools.** Using compilers, code generators or test tools without a confidence assessment.
- **Late SEooC integration.** Assumptions from a component supplier that conflict with the item are discovered at integration.
- **Documentation without evidence.** A safety case that cites activities without linking to results.
- **Skipping field feedback.** Failing to feed field data back into analyses.
- **Confusing malfunction and intended-function hazards.** ISO 26262 does not cover the latter, so SOTIF analysis is needed.

### Compliance Checklist

1. Define the item, boundaries, interfaces and assumptions, and keep them under change control.
2. Establish safety management: plan, roles, competence, independence for confirmation measures and development interface agreements.
3. Perform HARA with documented operational situations, ratings and rationale, and derive safety goals with ASIL, safe states and FTTI.
4. Develop functional and technical safety concepts, and check that fault handling time fits within FTTI.
5. Perform safety analyses (FMEA, FTA, dependent failure analysis) and document any ASIL decomposition with independence arguments.
6. For hardware, evaluate architectural metrics and random hardware failure targets with justified failure rates and diagnostic coverage.
7. For software, apply coding guidelines, architecture with freedom from interference, requirements-based verification and structural coverage per ASIL.
8. Qualify tools and software components, and manage SEooC assumptions.
9. Maintain traceability from safety goals to tests, and manage configuration and changes.
10. Perform integration, fault injection and safety validation at vehicle level.
11. Complete functional safety assessment and release, and plan production control, field monitoring and service.
12. Coordinate with SOTIF, cybersecurity and AI safety activities where the product requires them.

**Conclusion**

ISO 26262 gives automotive developers a lifecycle that runs from hazard analysis through to field monitoring, with ASIL-scaled rigor at every step. Its main strengths are a clear chain from hazardous events to safety goals to requirements to evidence, quantified hardware metrics, a structured software process, and explicit rules for independence and decomposition. Its limits matter equally: it covers malfunctioning behavior, so intended-function limitations, cybersecurity and AI-specific risks need complementary standards and processes. The 2018 edition is the published baseline and the third edition is in draft, so confirm the current edition and project scope before applying the details here. For robotics and automation teams, even where ISO 26262 is not mandatory, its process, traceability and architecture practices offer transferable engineering discipline.

**Related Topics**

- ISO 21448 SOTIF and safety of the intended functionality
- ISO/SAE 21434 automotive cybersecurity engineering
- ISO/PAS 8800 and safety assurance for AI in road vehicles
- IEC 61508 functional safety fundamentals
- Hazard analysis methods: HARA, FMEA, FTA, STPA
- Safety mechanisms: lockstep, ECC, watchdogs, built-in self-test
- Mixed-criticality software architecture, AUTOSAR and RTOS partitioning
- Software tool qualification and confidence levels
- Fault injection and hardware-in-the-loop testing
- Safety case construction and GSN notation
- UL 4600 and safety cases for autonomous systems