## Railway Software Standards (EN 50128, EN 50716)


### Overview

Railway software standards define the process, techniques, and evidence required to show that software in railway signalling, control, protection, and rolling stock is developed with rigor proportional to its safety impact. The relevant European standards are published by CENELEC. They descend from IEC 61508, the generic functional safety standard, whose Safety Integrity Level (SIL) concept grades the confidence required in a safety function.

Two standards are central:

- **EN 50128:2011 (with amendments)**: the long-established standard for software of railway communication, signalling, and processing systems.
- **EN 50716:2023**: the current unified successor. It was published by CENELEC in November 2023 and gives one European standard for both trackside and onboard rolling-stock software, replacing EN 50128 and EN 50657. [mathworks](https://www.mathworks.com/company/technical-articles/build-railway-applications-en-50716.html)

For robotics and automation engineers, these standards apply when robotic or autonomous functions become railway safety functions. Examples are autonomous train operation, automated shunting and yard vehicles, obstacle detection on the track, and onboard supervision software. They are also a benchmark for process rigor in any SIL-based domain.

**Key Points**

- The standards are process and evidence standards. Software failures are systematic, so the SIL is demonstrated through lifecycle rigor, not through a measured failure rate.
- The SIL is allocated at system level (EN 50126 and EN 50129), not by the software team.
- Rigor is expressed as technique and measure tables (Annex A) with ratings such as Mandatory (M), Highly Recommended (HR), Recommended (R), and Not Recommended (NR).
- Independent verification, validation, and assessment are required at higher integrity levels.
- Support tools are classified (T1, T2, T3), with evidence proportional to their potential to affect the software.
- EN 50716 modernizes the framework with iterative lifecycles, model-based development, formal methods, cybersecurity alignment, and cautious AI/ML treatment.

### Standards Landscape

| Standard | Scope | Refresher |
| --- | --- | --- |
| EN 50126-1/-2 | Railway RAMS lifecycle (Reliability, Availability, Maintainability, Safety) | System-level lifecycle, hazard analysis, risk acceptance, and SIL allocation |
| EN 50129 | Safety-related electronic systems for signalling | System/hardware safety case structure, safety management, and the Technical Safety Report |
| EN 50128:2011 (+A1, A2:2020) | Software for railway control and protection systems | Predecessor software standard (signalling domain) |
| EN 50657:2017 (+A1:2023) | Software on board rolling stock | Derived from EN 50128 for rolling stock |
| EN 50716:2023 | Software development requirements for railway applications | Unified successor to both |
| EN 50159 | Safety-related communication in transmission systems | Threats to message integrity, authenticity, timeliness, and sequence |
| EN 50155 | Electronic equipment on rolling stock | Environmental and equipment requirements |
| IEC 61508 | Generic functional safety | Parent standard defining SIL, hardware and software lifecycle |
| IEC 62279 | International equivalent of EN 50128 | IEC publication aligned with the CENELEC text |
| IEC 62443, CLC/TS 50701 | Industrial and railway cybersecurity | Security levels, zones and conduits, and railway security lifecycle |

(svg_diagram) The figure below shows how the software standards relate to each other and to the system-level and security standards.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="Railway software standards relationships (svg_diagram)">
<title>Railway Software Standards Relationships (svg_diagram)</title>
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Railway Software Standards Relationships (svg_diagram)</text>
<rect x="20" y="70" width="230" height="64" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="135" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">EN 50128:2011</text>
<text x="135" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">+ A1/A2:2020, signalling and control</text>
<rect x="20" y="170" width="230" height="64" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="135" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">EN 50657:2017</text>
<text x="135" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">+ A1:2023, rolling stock software</text>
<rect x="300" y="105" width="190" height="90" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="395" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">EN 50716:2023</text>
<text x="395" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Unified railway software</text>
<text x="395" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">development requirements</text>
<rect x="540" y="70" width="200" height="64" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="640" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IEC 61508 / IEC 62279</text>
<text x="640" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Generic parent concepts</text>
<rect x="540" y="170" width="200" height="64" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="640" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IEC 62443, CLC/TS 50701</text>
<text x="640" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cybersecurity alignment</text>
<rect x="170" y="290" width="450" height="56" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="395" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">System level: EN 50126 (RAMS, SIL allocation)</text>
<text x="395" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">and EN 50129 (safety case)</text>
<line x1="250" y1="102" x2="298" y2="138" stroke="#333333" stroke-width="1.5" marker-end="url(#rarr)" />
<line x1="250" y1="202" x2="298" y2="166" stroke="#333333" stroke-width="1.5" marker-end="url(#rarr)" />
<line x1="540" y1="102" x2="492" y2="138" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#rarr)" />
<line x1="540" y1="202" x2="492" y2="166" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#rarr)" />
<line x1="395" y1="290" x2="395" y2="197" stroke="#333333" stroke-width="1.5" marker-end="url(#rarr)" />
<text x="380" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solid arrows: superseded by, or allocates SIL to. Dashed arrows: conceptual basis or aligned guidance.</text>
<text x="380" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Verify current withdrawal dates of the older standards with your national standards body.</text>
</svg>

### Transition From EN 50128 to EN 50716

**What EN 50716 supersedes.** The published text lists EN 50128:2011, its corrigendum and its 2020 amendments, and EN 50657:2017 with its 2023 amendment as superseded. [nek](https://www.nek.no/wp-content/uploads/2025/03/nek-en-50716_2023_en_001.pdf)

**Continuity clause.** Clause 1.6 states that software developed under any version of EN 50128 or EN 50657 is considered compliant and is not subject to the requirements for pre-existing software. Software that was developed under the old standards can therefore be reused in new projects without being treated as pre-existing. [standards](https://shop.standards.ie/en-ie/standards/une-en-50716-2023-1344316_saig_une_une_3343376/)

**Structure.** EN 50716 keeps a chapter structure similar to the earlier standards, but many subclauses were rewritten, updated, or removed. Do not assume that EN 50128 clause references map one-to-one onto EN 50716. [sysgo](https://www.sysgo.com/blog/article/en-50716-the-unified-safety-standard-for-railway-software)

**Scope extension.** Software running on soft-cores of user-programmable integrated circuits is within the scope. This matters for FPGA-based controllers in robotics. [standards](https://shop.standards.ie/en-ie/standards/bs-en-50716-2023-1344456_saig_bsi_bsi_3343893)

**Status caveat.** Withdrawal dates and the status of the older documents vary by national standards body, and some catalogs list the EN 50657 amendment as withdrawn. [Unverified] Confirm the status applicable to your contract and certification authority before choosing the reference standard.

**Main changes in emphasis (summary from vendor and industry sources, to be confirmed against the standard text):**

| Theme | Change in EN 50716 |
| --- | --- |
| Unification | One standard for trackside and onboard software |
| Integrity levels | Five levels, from Basic Integrity (lowest) to SIL 4 (highest) |
| Lifecycle | Support for iterative development lifecycles, modelling techniques, and AI/ML integration |
| Models and simulation | An expanded role for simulation models in development |
| Formal methods | Reported as highly recommended at all SIL levels, not only SIL 3 and SIL 4 |
| Cybersecurity | Recommends balancing safety and security measures and names IEC 62443 and CLC/TS 50701 as suitable security standards |
| AI/ML | Addressed, but with caution [Technical Articles +5](https://www.mathworks.com/company/technical-articles/build-railway-applications-en-50716.html) |

### Safety Integrity Levels

The software integrity level is determined at system level from the system SIL and the risk associated with the software's use in that system, following EN 50126. The software team receives it as an input. It is not chosen by the software team. [mathworks](https://www.mathworks.com/company/technical-articles/build-railway-applications-en-50716.html)

| Level | Meaning | Tolerable Hazard Rate for the Safety Function (IEC 61508 continuous or high-demand mode) |
| --- | --- | --- |
| SIL 4 | Highest integrity, catastrophic consequences | $10^{-9} \le \text{THR} < 10^{-8}$ per hour |
| SIL 3 | Very high integrity | $10^{-8} \le \text{THR} < 10^{-7}$ per hour |
| SIL 2 | Medium integrity | $10^{-7} \le \text{THR} < 10^{-6}$ per hour |
| SIL 1 | Low integrity | $10^{-6} \le \text{THR} < 10^{-5}$ per hour |
| Basic Integrity | Software with no safety integrity requirement but still within the railway process; corresponds to the former SIL 0 [Inference] | No quantified safety target |

The hazard rate bands apply to the safety function at system level. They are not directly demonstrable for software, because software faults are systematic and not random. The software standards replace probabilistic claims with process rigor, so higher SIL means more demanding techniques, more independence, and more evidence. Tolerable hazard rates in a railway project are set by the system-level risk acceptance process and may differ from these generic bands.

### Software Lifecycle

EN 50716 organizes work around a software lifecycle (planning, requirements, architecture and design, component design, implementation and testing, integration, overall software testing and validation, deployment, maintenance) with software assurance activities running alongside. Clause numbers are intentionally omitted here because they changed relative to EN 50128. [Unverified] Cross-check exact clause titles against the purchased standard text.

```mermaid
flowchart TD
    SYS["System level (EN 50126 / EN 50129): hazard analysis, SIL allocation, system requirements"] --> PLAN["Software planning"]
    PLAN --> REQ["Software requirements"]
    REQ --> ARCH["Architecture and design"]
    ARCH --> COMP["Component design"]
    COMP --> IMPL["Component implementation and testing"]
    IMPL --> INT["Integration and integration testing"]
    INT --> OVT["Overall software testing and validation"]
    OVT --> DEPLOY["Deployment"]
    DEPLOY --> MAINT["Maintenance and change control"]
    subgraph ASSURANCE["Software assurance (runs across the lifecycle)"]
        VER["Verification"]
        VAL["Validation"]
        QA["Quality assurance"]
        CM["Configuration and change management"]
        ASSESS["Independent software assessment"]
    end
    REQ -.-> VER
    ARCH -.-> VER
    COMP -.-> VER
    IMPL -.-> VER
    INT -.-> VER
    OVT -.-> VAL
    PLAN -.-> QA
    MAINT -.-> CM
    OVT -.-> ASSESS
    ASSESS --> SC["Evidence into the system safety case (EN 50129)"]
```

**Iterative and agile-style lifecycles.** EN 50716 includes guidance on integrating agile practices while keeping safety-critical testing and validation. In practice, tailoring typically means: [ansys](https://www.ansys.com/it-it/blog/future-railway-software-development)

- Treating each increment as a baselined release that still produces the required documents and traceability.
- Keeping verification and validation independence at the levels required by the SIL.
- Re-running impact analysis and regression verification whenever a requirement, component, or tool changes.
- Defining in the planning documents how iterations map to the lifecycle phases, so the assessor can follow the argument.

### Documentation Set

The EN 50128:2011 documentation set is the reference most teams still use as a template. EN 50716 keeps a comparable lifecycle documentation concept, but names and groupings may differ. [Unverified] Confirm the exact document list in the EN 50716 text.

| Phase | Typical Documents |
| --- | --- |
| Planning | Software Quality Assurance Plan, Software Configuration Management Plan, Software Verification Plan, Software Validation Plan, Software Maintenance Plan |
| Requirements | Software Requirements Specification, Overall Software Test Specification |
| Architecture and design | Software Architecture Specification, Software Design Specification, Software Interface Specifications, Software Integration Test Specification |
| Component | Software Component Design Specification, Component Test Specification and Report, Source Code and supporting documentation |
| Integration and validation | Integration Test Reports, Software Validation Report |
| Assessment and release | Software Verification Report, Software Assessment Report, Release Note |
| Deployment and maintenance | Software Deployment Manual and Records, Software Change Records, Software Maintenance Records |

### Techniques and Measures

Annex A of the standard rates techniques per integrity level. The rating legend used by the EN 50128 family is:

| Rating | Meaning |
| --- | --- |
| M | Mandatory |
| HR | Highly Recommended. Not using it requires a documented rationale agreed with the assessor. |
| R | Recommended |
| - | No recommendation for or against |
| NR | Not Recommended |

The table below shows representative technique categories. The expectation grows with SIL. Exact ratings differ per table and per SIL, so treat the Annex A tables of the applicable standard as authoritative.

| Category | Representative Techniques | Purpose |
| --- | --- | --- |
| Requirements | Structured specification, formal or semi-formal notation, model-based requirements, traceability | Unambiguous, verifiable, traceable requirements |
| Architecture and design | Modular approach, defensive programming, fault detection and diagnosis, fail-safe design, diversity | Containment of errors and safe reaction to faults |
| Coding | Coding standard, strongly typed language, restricted language subset, no unbounded dynamic memory | Predictable, analyzable code |
| Static analysis | Control and data flow analysis, abstract interpretation, coding rule checking | Detect defects without execution |
| Dynamic testing | Requirements-based testing, boundary-value analysis, fault injection, performance testing | Show compliance and robustness |
| Coverage | Statement, branch, and condition coverage, with MC/DC where applicable | Measure test completeness |
| Formal methods | Model checking, formal proof, abstract interpretation. Reported as highly recommended for SIL 1 to 4 under EN 50716. | Mathematical evidence beyond testing |
| Traceability | Requirement to design, code, test, and result links | Impact analysis and completeness [mathworks](https://www.mathworks.com/company/technical-articles/build-railway-applications-en-50716.html) |

### Roles, Competence, and Independence

The EN 50128 family defines roles. The main ones are Requirements Manager, Designer, Implementer, Tester, Integrator, Verifier, Validator, Assessor, Project Manager, and Configuration Manager. Role holders must be competent for their task, and competence must be documented. Independence requirements grow with SIL. In general:

- The **Verifier** checks that the output of each phase conforms to its inputs.
- The **Validator** confirms that the final software meets its requirements in the intended environment.
- The **Assessor** is an independent party that evaluates the whole evidence package and judges whether the software is fit for its purpose. Its report feeds the system safety case.

[Unverified] Exact independence rules (which roles may be combined, and at which SIL) differ between EN 50128:2011 and EN 50716, so verify them in the role annex of the standard applicable to your project.

### Support Tools and Languages

Tools are classified by their potential impact on the executable software. EN 50716 uses classes T1, T2, and T3, and tools that can introduce faults directly or indirectly (T2 and T3) must be backed by documented evidence proportional to the software integrity level. [mathworks](https://www.mathworks.com/company/technical-articles/build-railway-applications-en-50716.html)

| Class | Definition | Examples |
| --- | --- | --- |
| T1 | No output that contributes directly or indirectly to the executable code and cannot hide a defect | Text editor, version control, documentation tool |
| T2 | Supports testing or verification, and a defect in the tool could cause an error to go undetected | Test harness, static analyzer, coverage tool |
| T3 | Generates output that directly or indirectly contributes to the executable software | Compiler, linker, code generator, model-to-code tool |

```mermaid
flowchart TD
    A["Does the tool's output contribute directly or indirectly to the executable software?"] -- "Yes" --> T3["T3: strongest evidence (validation, history, or output verification)"]
    A -- "No" --> B["Does the tool support testing or verification so that a tool defect could hide a software defect?"]
    B -- "Yes" --> T2["T2: specification, suitability evidence, defined usage"]
    B -- "No" --> T1["T1: identification and version control"]
```

**Example**

A small helper that records the tool class and the evidence expected. The evidence summary is paraphrased and illustrative. The standard's own clause defines the exact requirements.

```python
from dataclasses import dataclass
from enum import Enum


class ToolClass(str, Enum):
    T1 = "T1"
    T2 = "T2"
    T3 = "T3"


@dataclass(frozen=True)
class ToolProfile:
    name: str
    output_in_executable: bool       # directly or indirectly (compiler, code generator, linker)
    can_hide_software_defect: bool   # supports test or verification, tool failure could mask a fault


EVIDENCE = {
    ToolClass.T1: "Identify tool and version; no further evidence typically needed.",
    ToolClass.T2: "Tool specification or manual, defined use, evidence of suitability for the task.",
    ToolClass.T3: "T2 evidence plus validation, service history, or independent verification of tool output.",
}


def classify(tool: ToolProfile) -> ToolClass:
    if tool.output_in_executable:
        return ToolClass.T3
    if tool.can_hide_software_defect:
        return ToolClass.T2
    return ToolClass.T1


if __name__ == "__main__":
    tools = [
        ToolProfile("git", False, False),
        ToolProfile("static-analyzer", False, True),
        ToolProfile("arm-none-eabi-gcc", True, False),
        ToolProfile("model-code-generator", True, False),
    ]
    for t in tools:
        c = classify(t)
        print(f"{t.name}: {c.value} -> {EVIDENCE[c]}")
```

**Output**

```text
git: T1 -> Identify tool and version; no further evidence typically needed.
static-analyzer: T2 -> Tool specification or manual, defined use, evidence of suitability for the task.
arm-none-eabi-gcc: T3 -> T2 evidence plus validation, service history, or independent verification of tool output.
model-code-generator: T3 -> T2 evidence plus validation, service history, or independent verification of tool output.
```

The T3 evidence column is a simplified summary [Inference]. Evidence depth also depends on the SIL and on whether the project can verify the tool's output independently.

**Language and coding rules.** For C or C++ in safety functions, typical project rules include:

| Rule Area | Typical Constraint |
| --- | --- |
| Subset | MISRA C or an equivalent coding standard, with documented deviations |
| Memory | Static allocation after initialization, no unbounded dynamic allocation in safety functions |
| Control flow | Bounded loops, no recursion in safety code, limited pointer arithmetic |
| Defensive checks | Range checks on all external inputs, checked return values |
| Compiler | Fixed and recorded toolchain version, documented options, optional compiler validation or object code verification |

### Worked Example: Dual-Channel Speed Supervision

Consider a software requirement for an onboard automatic train protection function, allocated SIL 4 at system level:

> **SRS-SPD-007:** The software shall command the emergency brake unless both speed channels are valid, agree within 2 m/s, and the higher channel does not exceed the permitted speed. Speed data older than 100 ms shall be treated as invalid.

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum { BRAKE_RELEASE = 0, BRAKE_EMERGENCY = 1 } brake_cmd_t;

#define SPEED_PLAUSIBLE_MAX_CMS  (11111u)  /* 400 km/h in cm/s */
#define CHANNEL_TOLERANCE_CMS    (200u)    /* 2 m/s */
#define MAX_SENSOR_AGE_MS        (100u)

/* Traces to SRS-SPD-007. Fail-safe default: emergency brake.
 * Static memory only, no recursion, single exit. */
brake_cmd_t supervise_speed(uint16_t speed_a_cms,
                            uint16_t speed_b_cms,
                            uint16_t permitted_cms,
                            uint32_t sensor_age_ms)
{
    brake_cmd_t cmd = BRAKE_EMERGENCY;

    const bool inputs_valid =
        (speed_a_cms   <= SPEED_PLAUSIBLE_MAX_CMS) &&
        (speed_b_cms   <= SPEED_PLAUSIBLE_MAX_CMS) &&
        (permitted_cms <= SPEED_PLAUSIBLE_MAX_CMS) &&
        (sensor_age_ms <= MAX_SENSOR_AGE_MS);

    if (inputs_valid) {
        const uint16_t diff = (speed_a_cms > speed_b_cms)
                                  ? (uint16_t)(speed_a_cms - speed_b_cms)
                                  : (uint16_t)(speed_b_cms - speed_a_cms);
        if (diff <= CHANNEL_TOLERANCE_CMS) {
            const uint16_t speed_max =
                (speed_a_cms > speed_b_cms) ? speed_a_cms : speed_b_cms;
            if (speed_max <= permitted_cms) {
                cmd = BRAKE_RELEASE;
            }
        }
    }
    return cmd;
}
```

**Requirements-based test cases (including boundary values):**

| Test | speed_a | speed_b | permitted | age (ms) | Expected | Rationale |
| --- | --- | --- | --- | --- | --- | --- |
| TC-01 | 5000 | 5050 | 6000 | 20 | RELEASE | Nominal, within tolerance and limit |
| TC-02 | 6100 | 6050 | 6000 | 20 | EMERGENCY | Over permitted speed |
| TC-03 | 5000 | 5300 | 6000 | 20 | EMERGENCY | Channel disagreement above tolerance |
| TC-04 | 5000 | 5000 | 6000 | 101 | EMERGENCY | Stale data |
| TC-05 | 5000 | 5000 | 6000 | 100 | RELEASE | Age boundary |
| TC-06 | 11112 | 5000 | 6000 | 20 | EMERGENCY | Implausible input |
| TC-07 | 5000 | 5200 | 6000 | 20 | RELEASE | Tolerance boundary |
| TC-08 | 6000 | 6000 | 6000 | 20 | RELEASE | Limit boundary |

```c
#include <stdio.h>

static int check(const char *id, brake_cmd_t got, brake_cmd_t want)
{
    printf("%s: %s\n", id, (got == want) ? "PASS" : "FAIL");
    return (got == want) ? 0 : 1;
}

int main(void)
{
    int failures = 0;
    failures += check("TC-01", supervise_speed(5000, 5050, 6000, 20),  BRAKE_RELEASE);
    failures += check("TC-02", supervise_speed(6100, 6050, 6000, 20),  BRAKE_EMERGENCY);
    failures += check("TC-03", supervise_speed(5000, 5300, 6000, 20),  BRAKE_EMERGENCY);
    failures += check("TC-04", supervise_speed(5000, 5000, 6000, 101), BRAKE_EMERGENCY);
    failures += check("TC-05", supervise_speed(5000, 5000, 6000, 100), BRAKE_RELEASE);
    failures += check("TC-06", supervise_speed(11112, 5000, 6000, 20), BRAKE_EMERGENCY);
    failures += check("TC-07", supervise_speed(5000, 5200, 6000, 20),  BRAKE_RELEASE);
    failures += check("TC-08", supervise_speed(6000, 6000, 6000, 20),  BRAKE_RELEASE);
    return failures;
}
```

**Output**

```text
TC-01: PASS
TC-02: PASS
TC-03: PASS
TC-04: PASS
TC-05: PASS
TC-06: PASS
TC-07: PASS
TC-08: PASS
```

For a real SIL 4 function, this evidence would be completed by structural coverage measurement at the level required by the project's plans, static analysis and coding-rule checks, a documented argument for the compiler (T3 tool), an independent verifier and validator, and traceability from SRS-SPD-007 down to these tests. The 2-of-2 comparison here detects a faulty channel but does not by itself provide availability. A real design would add a defined degraded mode and a safe-state transition analysis.

### Cybersecurity, Pre-Existing Software, and Configurable Software

**Safety and security.** Cybersecurity attacks can affect functional safety, and security measures can in turn harm safety, so EN 50716 recommends balancing the two. Practically, security requirements (message authentication, input validation, update integrity) enter the software requirements and are checked for safety side effects, such as a rejected message causing an unsafe timeout. EN 50159 addresses safety-related communication threats, and IEC 62443 and CLC/TS 50701 address security. [mathworks](https://www.mathworks.com/company/technical-articles/build-railway-applications-en-50716.html)

**Pre-existing and reused software.** Software developed under any version of EN 50128 or EN 50657 is covered by the continuity clause cited above. Other reused software (open-source libraries, COTS middleware, operating systems) must be shown suitable through available lifecycle evidence, a gap analysis against the required SIL, and added verification where evidence is missing. Wrapping non-certified software in a lower-integrity partition with a monitored interface is a common architectural alternative.

**Generic software with application data.** Many railway products are a generic software core configured by application data (route data, parameter sets). Both the generic software and the data preparation process need verification, and the data must be checked for consistency with the specific installation. [Unverified] The standard's treatment of application data is organized differently between EN 50128:2011 and EN 50716, so check the current clause set.

### AI and Machine Learning

EN 50716 addresses AI and ML in railway software but does so cautiously. Learned components have limited structural visibility, which makes structural coverage and traditional code review hard to apply. Common mitigation patterns, which are engineering practice rather than text of the standard [Inference], include: [ansys](https://www.ansys.com/ja-jp/blog/future-railway-software-development)

- Keeping learned functions out of the highest-SIL path, or bounding their output with a deterministic, formally verified safety monitor.
- Defining the operational design domain and verifying performance within it through scenario-based testing and data completeness arguments.
- Perturbation and fault-injection testing for robustness against distribution shift and adversarial input.
- Strict control of training data, model versions, and tooling as configuration items.

### Robotics and Automation Considerations

- **Autonomous train operation (ATO) and automated yard vehicles:** Safety functions such as obstacle detection, movement authority supervision, and door and traction interlocks fall under the railway software standards when they form part of a railway system. Perception and planning stacks are often split from the safety envelope that enforces limits.
- **ROS 2 and general-purpose middleware:** Dynamic discovery, dynamic allocation, and non-deterministic scheduling complicate high-SIL evidence. A typical architecture isolates ROS 2 components in a lower-integrity partition and passes only validated, authenticated messages to a deterministic safety kernel.
- **FPGA and soft-core processors:** Soft-core software is in scope as noted above, and the surrounding hardware design flow has its own assurance requirements.
- **Model-based development:** Simulink-style or SCADE-style workflows give traceable requirements, generated code, and model-level test and formal proof. The code generator is then a T3 tool whose qualification or output verification must be planned.
- **Non-railway robots:** An industrial or logistics robot outside a railway system is usually governed by machinery or generic functional safety standards (for example IEC 61508, ISO 13849, IEC 62061), not by EN 50716, even though the techniques overlap.

### Comparison With Other Safety Standards

| Standard | Domain | Integrity Levels | Notes |
| --- | --- | --- | --- |
| EN 50716 (EN 50128) | Railway software | Basic Integrity, SIL 1 to 4 | Technique tables with ratings, role independence, tool classes T1 to T3 |
| IEC 61508-3 | Generic software | SIL 1 to 4 | Parent of the railway software standards |
| DO-178C | Airborne software | DAL A to E | Objectives-based, MC/DC at highest level, certification liaison with authorities |
| ISO 26262-6 | Automotive software | ASIL A to D | ASIL decomposition, graduated method tables |
| IEC 62304 | Medical device software | Class A to C | Risk classification, lighter structural coverage |

### Common Pitfalls

- Assuming EN 50128 clause numbers still apply in EN 50716, and citing the wrong reference in the safety case.
- Treating the software SIL as a team decision instead of an input from system-level hazard analysis.
- Underestimating the effort of T3 tool evidence, especially for compilers and code generators.
- Writing requirements that cannot be verified, or that mix design detail into requirements.
- Using coverage to generate tests instead of deriving tests from requirements.
- Allowing independence rules to be violated through staffing shortcuts on SIL 3 or SIL 4 projects.
- Introducing agile iterations without baselines, traceability updates, or regression verification.
- Ignoring security as a source of safety hazards, for example unauthenticated update channels.
- Using HR techniques without recording the rationale when a technique is omitted.
- Mixing non-certified middleware and safety code in the same address space.

### Compliance Evidence Checklist

| Area | Evidence |
| --- | --- |
| System inputs | SIL allocation, system requirements, hazard log references |
| Planning | Quality, configuration, verification, validation, and maintenance plans, with the tailoring rationale |
| Development | Requirements, architecture, design, interface specifications, source code, build records |
| Verification | Review records, static analysis results, test specifications, test reports, coverage reports |
| Validation | Validation plan and report, tests in a representative environment |
| Tools | Tool classification, evidence per T2 and T3 tool, toolchain version records |
| Independence and competence | Role assignments, independence rationale, competence records |
| Assessment | Independent assessment report, input to the system safety case |
| Security | Security requirements, analysis of safety and security interactions |
| Release and maintenance | Release note, deployment records, change records, impact analyses |

**Conclusion**

EN 50716:2023 consolidates railway software requirements for trackside and rolling stock into one standard that keeps the proven EN 50128 philosophy: system-allocated integrity levels, rigorous lifecycle evidence, independent assessment, and classified support tools. It adds a more modern frame for iterative development, model-based methods, formal methods, cybersecurity alignment, and cautious AI/ML treatment. Teams with EN 50128 experience can reuse most of their process, but they must re-map clause references, re-check technique ratings in Annex A, and confirm the current status of the older standards for their market. Robotics and autonomy functions can be integrated into railway systems by combining deterministic safety kernels, bounded learned components, and strict tool and configuration control.

**Related Topics**

- EN 50126 RAMS lifecycle and SIL allocation
- EN 50129 safety case and Technical Safety Report
- EN 50159 safety-related communication
- IEC 61508 parts 1 to 3 and SIL determination methods
- CLC/TS 50701 and IEC 62443 for railway cybersecurity
- Tool qualification and compiler validation strategies for T3 tools
- Formal methods for railway software: model checking, abstract interpretation, B method
- Model-based development and automatic code generation for safety-critical railway software
- Safety architectures: 2oo2, 2oo3, diversity, and run-time monitors
- Autonomous train operation and Grades of Automation
- Machine learning assurance for railway perception functions
- Comparison with DO-178C, ISO 26262, and IEC 62304 for cross-domain robotics products