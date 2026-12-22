## DO-178C Airborne Software


### Overview

DO-178C, titled *Software Considerations in Airborne Systems and Equipment Certification*, is the primary guidance document that certification authorities (FAA, EASA, Transport Canada, and others) recognize for showing that software in airborne systems meets airworthiness requirements. It was published by RTCA in December 2011. EUROCAE publishes the technically identical document as ED-12C.

DO-178C is an objectives-based process standard. It does not prescribe a specific lifecycle, language, or tool. It defines a set of objectives, the activities that normally satisfy them, and the evidence (lifecycle data) an applicant must produce. The number of objectives, and how rigorously they must be satisfied, depends on the Design Assurance Level (DAL) assigned to the software.

For robotics and automation engineers, DO-178C matters whenever autonomy, flight control, or mission software flies. Examples are UAS and drone flight controllers, eVTOL/urban air mobility vehicles, aircraft automation, and onboard perception or navigation functions. It is also the reference point for process-rigor discussions in other safety-critical domains.

**Key Points**

- DO-178C is a process-assurance standard. It certifies confidence in the development process and the evidence, not "correctness" of the code as such.
- Regulators do not certify software in isolation. Software is approved as part of an aircraft, engine, or propeller type certificate, a TSO authorization, or an STC.
- Rigor scales with DAL (A through E), which comes from the system safety assessment.
- Traceability, requirements-based verification, and structural coverage analysis are the core technical pillars.
- Supplements (DO-330, DO-331, DO-332, DO-333) extend DO-178C for tool qualification, model-based development, object-oriented technology, and formal methods.

### Regulatory and Document Landscape

DO-178C sits inside a family of documents. Each is listed here with a short refresher so the table is self-contained.

| Document | Role |
| --- | --- |
| ARP4754A / ED-79A | Guidelines for development of civil aircraft and systems. It allocates system requirements to software and hardware and assigns DALs. |
| ARP4761 / ARP4761A | Safety assessment methods (FHA, PSSA, SSA, FTA, FMEA, CCA) that establish failure condition severity. |
| DO-178C / ED-12C | Software assurance (this topic). |
| DO-254 / ED-80 | Design assurance for airborne electronic hardware (FPGAs, ASICs). |
| DO-330 / ED-215 | Software Tool Qualification Considerations. |
| DO-331 / ED-218 | Model-Based Development and Verification Supplement. |
| DO-332 / ED-217 | Object-Oriented Technology and Related Techniques Supplement. |
| DO-333 / ED-216 | Formal Methods Supplement. |
| DO-248C / ED-94C | Supporting information: FAQs, discussion papers, rationale. |
| DO-278A / ED-109A | Software assurance for CNS/ATM (ground-based) systems. |
| DO-326A / ED-202A | Airworthiness security process specification. |
| DO-297 / ED-124 | Integrated Modular Avionics (IMA) development guidance. |
| FAA AC 20-115D | FAA advisory circular recognizing DO-178C as an acceptable means of compliance. |
| EASA AMC 20-115 | EASA's equivalent recognition of ED-12C. |
| FAA Order 8110.49A | Software approval guidelines, including the Stages of Involvement (SOI) reviews. |
| CAST-32A, AC 20-193 / AMC 20-193 | Multi-core processor considerations. Check current versions, as guidance evolves. |

DO-178C is a means of compliance, not a regulation. The applicant proposes it in the Plan for Software Aspects of Certification (PSAC), and the authority agrees to it in the certification basis. Alternative means are permitted if justified.

### Design Assurance Levels

The DAL is derived from the severity of the worst failure condition to which the software can contribute. This comes from the system safety assessment, not from the software team.

| DAL | Failure Condition | Typical Qualitative Meaning | Quantitative Target (Large Aircraft, AC 25.1309 style) |
| --- | --- | --- | --- |
| A | Catastrophic | Prevents continued safe flight and landing | $P < 10^{-9}$ per flight hour (extremely improbable) |
| B | Hazardous | Large reduction in safety margins, serious or fatal injury to few occupants | $P < 10^{-7}$ per flight hour (extremely remote) |
| C | Major | Significant reduction in safety margins or crew capability | $P < 10^{-5}$ per flight hour (remote) |
| D | Minor | Slight reduction in safety margins | Probable, no specific target |
| E | No Safety Effect | No effect on safety | None, outside DO-178C objectives |

The probabilities in the right-hand column apply to the aircraft-level failure condition. They are not directly demonstrable for software. DO-178C replaces probabilistic claims for software with process-assurance rigor.

**Objectives by level (commonly cited counts from the Annex A tables):**

| DAL | Total Objectives | Objectives Requiring Independence |
| --- | --- | --- |
| A | 71 | 30 |
| B | 69 | 18 |
| C | 62 | 5 |
| D | 26 | 2 |
| E | 0 | 0 |

*Independence* means the verifier of an artifact is not the same person who produced it. For some objectives, the tool or process must be independent as well.

**Structural coverage requirements by level:**

| DAL | Required Structural Coverage |
| --- | --- |
| A | Modified Condition/Decision Coverage (MC/DC), Decision Coverage, Statement Coverage, plus data coupling and control coupling coverage |
| B | Decision Coverage, Statement Coverage, plus data and control coupling coverage |
| C | Statement Coverage, plus data and control coupling coverage |
| D | None. Requirements-based testing only. |

### Document Structure of DO-178C

| Section | Content |
| --- | --- |
| 1 | Introduction |
| 2 | System aspects relating to software development (failure conditions, DAL assignment, architectural considerations such as partitioning, dissimilarity, monitors) |
| 3 | Software life cycle (processes, transition criteria) |
| 4 | Software planning process |
| 5 | Software development process (requirements, design, coding, integration) |
| 6 | Software verification process (reviews, analyses, tests, coverage) |
| 7 | Software configuration management |
| 8 | Software quality assurance |
| 9 | Certification liaison |
| 10 | Overview of certification process |
| 11 | Software life cycle data |
| 12 | Additional considerations (previously developed software, tool qualification, option-selectable software, alternative methods) |
| Annex A | Process objectives and outputs by software level (Tables A-1 through A-10) |
| Annex B | Acronyms and glossary |

**Annex A tables:**

| Table | Topic |
| --- | --- |
| A-1 | Software planning process |
| A-2 | Software development processes |
| A-3 | Verification of outputs of the software requirements process |
| A-4 | Verification of outputs of the software design process |
| A-5 | Verification of outputs of the software coding and integration processes |
| A-6 | Testing of outputs of the integration process |
| A-7 | Verification of verification process results |
| A-8 | Software configuration management process |
| A-9 | Software quality assurance process |
| A-10 | Certification liaison process |

### Life Cycle Processes

DO-178C divides work into planning, development, and four integral processes (verification, configuration management, quality assurance, and certification liaison) that run across the lifecycle.

```mermaid
flowchart LR
    subgraph Planning
        P1["Software Planning"]
    end
    subgraph Development
        D1["Requirements"] --> D2["Design"] --> D3["Coding"] --> D4["Integration"]
    end
    subgraph Integral["Integral Processes"]
        V["Verification"]
        CM["Configuration Management"]
        QA["Quality Assurance"]
        CL["Certification Liaison"]
    end
    P1 --> D1
    D1 -.-> V
    D2 -.-> V
    D3 -.-> V
    D4 -.-> V
    D1 -.-> CM
    D4 -.-> CM
    D1 -.-> QA
    D4 -.-> QA
    P1 -.-> CL
    D4 -.-> CL
```

The standard does not mandate waterfall. Iterative, incremental, and agile-style approaches are acceptable if the plans define transition criteria, the data items are produced and kept consistent, and the applicant can show each objective is met. Agile-style cadence is feasible, but the evidence and independence expectations do not relax.

#### Planning Process

Planning produces the plans and standards that govern everything else. These are the lifecycle data items:

| Data Item | Abbreviation | Purpose |
| --- | --- | --- |
| Plan for Software Aspects of Certification | PSAC | The primary agreement with the authority: system overview, software overview, certification considerations, lifecycle, data, schedule |
| Software Development Plan | SDP | Development environment, methods, standards, lifecycle |
| Software Verification Plan | SVP | Verification methods, independence, environment, tools, coverage strategy |
| Software Configuration Management Plan | SCMP | Baselines, change control, problem reporting, archive and retrieval |
| Software Quality Assurance Plan | SQAP | QA activities, audits, conformity reviews |
| Software Requirements Standards | SRS-Std | Rules for writing requirements |
| Software Design Standards | SDS-Std | Rules for design (for example, restrictions on recursion or dynamic allocation) |
| Software Code Standards | SCS | Coding rules (for example, a MISRA C-based subset) |

**Typical PSAC outline:**

1. System Overview (functions, architecture, hardware, DAL allocation)
2. Software Overview (functions, architecture, partitioning, safety features)
3. Certification Considerations (certification basis, means of compliance, software level, failure conditions, proposed deviations)
4. Software Life Cycle (processes, transition criteria, development environment)
5. Software Life Cycle Data (list and control category of each item)
6. Schedule (SOI review dates)
7. Additional Considerations (tool qualification, PDS, COTS, multi-core, security, field-loadable software)
8. Supplier Oversight

#### Development Process

The development process produces:

- **High-Level Requirements (HLR):** Software requirements derived from system requirements, describing *what* the software does at the functional, performance, interface, and safety levels.
- **Software Architecture and Low-Level Requirements (LLR):** The structure of the software and detailed requirements from which source code can be written directly without further information.
- **Source Code:** The implementation, written in accordance with the code standards.
- **Executable Object Code (EOC):** The compiled, linked image loaded on the target.
- **Derived requirements:** Requirements not directly traceable to higher-level requirements (for example, a design choice such as a lookup table or buffer size). They must be fed back to the system safety process so that safety impact can be assessed.

**Bidirectional traceability** is required between the following layers:

- System requirements and HLR
- HLR and LLR
- LLR and source code
- Requirements and test cases
- Test cases and test procedures
- Test procedures and test results

Source-to-object traceability is not generally required, except under the additional verification conditions described under structural coverage below.

(svg_diagram) The figure below shows the layered development artifacts with the verification activity applied to each.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" aria-label="DO-178C traceability and verification layers (svg_diagram)">
<title>DO-178C Traceability and Verification Layers (svg_diagram)</title>
<rect width="760" height="450" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">DO-178C Traceability and Verification Layers (svg_diagram)</text>
<text x="170" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Development Artifacts</text>
<text x="590" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Verification Evidence</text>
<rect x="30" y="62" width="280" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="170" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">System Requirements</text>
<text x="170" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">allocated to software (ARP4754A)</text>
<rect x="30" y="138" width="280" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="170" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">High-Level Requirements (HLR)</text>
<rect x="30" y="214" width="280" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="170" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Architecture + Low-Level</text>
<text x="170" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Requirements (LLR)</text>
<rect x="30" y="290" width="280" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="170" y="321" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Source Code</text>
<rect x="30" y="366" width="280" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="170" y="397" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Executable Object Code (EOC)</text>
<rect x="450" y="62" width="280" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="590" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">System-level verification and</text>
<text x="590" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">requirements review</text>
<rect x="450" y="138" width="280" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="590" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">HLR reviews and analyses (A-3),</text>
<text x="590" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">HLR-based tests (A-6)</text>
<rect x="450" y="214" width="280" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="590" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Design reviews and analyses (A-4),</text>
<text x="590" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">LLR-based tests (A-6)</text>
<rect x="450" y="290" width="280" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="590" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Code reviews, static analysis,</text>
<text x="590" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">standards checks (A-5)</text>
<rect x="450" y="366" width="280" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="590" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Structural coverage analysis (A-7),</text>
<text x="590" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">target integration tests (A-6)</text>
<line x1="170" y1="114" x2="170" y2="136" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="170" y1="190" x2="170" y2="212" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="170" y1="266" x2="170" y2="288" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="170" y1="342" x2="170" y2="364" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="310" y1="88" x2="448" y2="88" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="310" y1="164" x2="448" y2="164" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="310" y1="240" x2="448" y2="240" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="310" y1="316" x2="448" y2="316" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="310" y1="392" x2="448" y2="392" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="380" y="442" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solid arrows: refinement with bidirectional traceability. Dashed arrows: verified by.</text>
</svg>

### Verification Process

Verification in DO-178C combines **reviews**, **analyses**, and **testing**. Testing alone is never sufficient.

#### Reviews and Analyses

Reviews and analyses (Tables A-3, A-4, A-5) check each artifact against defined criteria:

| Artifact | Typical Criteria |
| --- | --- |
| HLR | Compliance with system requirements, accuracy and consistency, compatibility with target, verifiability, conformance to standards, traceability, algorithm accuracy, partitioning integrity |
| LLR and architecture | Compliance with HLR, consistency, compatibility with target, verifiability, conformance to standards, traceability, algorithm accuracy |
| Source code | Compliance with LLR and architecture, verifiability, conformance to standards, traceability, accuracy and consistency |
| Integration outputs | Correct linking and loading, memory map, parameter data item files, correct incorporation of configuration data |

Software-level analyses typically include:

- **Worst-Case Execution Time (WCET):** Typically supported by measurement, static analysis, or both. For fixed-priority preemptive scheduling, the Liu and Layland utilization bound is one classic schedulability check: $U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n(2^{1/n} - 1)$. Here $C_i$ is the WCET and $T_i$ the period of task $i$. Exact response-time analysis is less pessimistic.
- **Stack usage analysis**
- **Memory usage and memory-map analysis**
- **Resource contention analysis** (especially for multi-core)
- **Data and control flow analysis**
- **Interrupt and timing analysis**

#### Requirements-Based Testing

Testing must be derived from requirements, not from code structure. For each HLR and LLR, the test suite should include:

- **Normal-range test cases:** Valid inputs, boundary values, state transitions, timing.
- **Robustness test cases:** Out-of-range inputs, invalid combinations, failure modes, illegal state transitions.

Table A-6 objectives require that the EOC complies with and is robust against both HLR and LLR, and that it is compatible with the target computer. Testing on the target hardware, or on an equivalent environment justified through analysis, is the expectation for target compatibility.

Each test case needs a requirement trace, expected results, pass/fail criteria, and a defined environment. Test procedures and results are lifecycle data under configuration control.

#### Structural Coverage Analysis

Structural coverage analysis measures how thoroughly requirements-based tests exercised the code. It is an assessment of **test completeness**, not a source of tests. Coverage gaps must be explained and resolved.

```mermaid
flowchart TD
    A["Run requirements-based tests"] --> B["Collect structural coverage data"]
    B --> C{"Coverage objective met for DAL?"}
    C -- "Yes" --> D["Record results in SVR and SAS"]
    C -- "No" --> E{"Classify the gap"}
    E -- "Missing test" --> F["Add requirements-based test case"]
    E -- "Requirement gap" --> G["Update requirements, then add tests"]
    E -- "Dead code" --> H["Remove code, re-verify, reassess safety impact"]
    E -- "Deactivated code" --> I["Show it cannot execute in this configuration, verify it"]
    F --> A
    G --> A
    H --> A
    I --> B
```

**Definitions:**

- **Statement Coverage:** Every statement has been invoked at least once.
- **Decision Coverage:** Every decision has taken all possible outcomes, and every entry and exit point has been invoked.
- **MC/DC:** Every condition in a decision has been shown to independently affect the decision's outcome, in addition to decision coverage and entry/exit coverage.
- **Data coupling:** Dependence of one software component on data not exercised by that component (for example, shared variables). Coverage shows that all data couples were exercised.
- **Control coupling:** The manner in which one component influences the execution of another. Coverage shows that call and return relationships were exercised.
- **Dead code:** Code that cannot be executed or is not traceable to any requirement. It must be removed, or the requirements corrected.
- **Deactivated code:** Code that is intentionally not executed in a given configuration (for example, feature-flagged or option-selectable). It must be verified to stay deactivated.

For $N$ conditions in a decision, the number of test cases needed for MC/DC is bounded by:

$$N + 1 \le T_{MCDC} \le 2N$$

The minimum $N+1$ is typically achievable when conditions are uncoupled. A naive exhaustive approach needs $2^N$ tests.

**Source versus object code (DAL A):** Coverage is normally measured on source code. If the compiler generates object code that is not directly traceable to source statements (for example, through inlining, loop unrolling, or table-driven switch generation), additional verification of that code is required. Compiler optimization level and options therefore affect certification effort. Many projects use low optimization levels, or perform source-to-object analysis, to limit this burden. Behavior varies by compiler and version.

### Worked Example: MC/DC on a UAS Flight Control Decision

Consider this high-level requirement for an autopilot on a small UAS:

> **HLR-FCS-012:** The autopilot shall command a climb when the altitude error exceeds the climb threshold, and either the autopilot is engaged and not overridden, or the failsafe return-to-altitude mode is active.

This is implemented in C as:

```c
#include <stdbool.h>
#include <stdint.h>

/* LLR-FCS-031: climb_command_required() evaluates HLR-FCS-012.
 * Traces to: HLR-FCS-012
 * Inputs are validated by the caller (LLR-FCS-030). */
bool climb_command_required(bool alt_err_exceeds,   /* A */
                            bool engaged,           /* B */
                            bool failsafe_active)   /* C */
{
    bool engaged_not_overridden = engaged;           /* override handled upstream */
    return (alt_err_exceeds && engaged_not_overridden) || failsafe_active;
}
```

The decision is $(A \land B) \lor C$. It has $N = 3$ conditions, so a minimum of $N + 1 = 4$ test vectors is needed.

**Test vectors providing MC/DC (unique-cause form):**

| Test | A | B | C | Result | Independence Pair Role |
| --- | --- | --- | --- | --- | --- |
| T1 | T | T | F | T | Baseline for A and B |
| T2 | F | T | F | F | A flips vs. T1, result flips (A shown independent) |
| T3 | T | F | F | F | B flips vs. T1, result flips (B shown independent) |
| T4 | T | F | T | T | C flips vs. T3, result flips (C shown independent) |

Each test is tied to a requirement-derived scenario. For instance, T4 corresponds to "failsafe active overrides disengaged autopilot." Tests derived only to hit coverage, with no requirement trace, would indicate a requirements gap rather than satisfy the objective.

**Requirement-to-test trace matrix:**

| Requirement | LLR | Test Case | Test Procedure | Result |
| --- | --- | --- | --- | --- |
| HLR-FCS-012 | LLR-FCS-031 | TC-031-01 (T1) | TP-FCS-031 | Pass |
| HLR-FCS-012 | LLR-FCS-031 | TC-031-02 (T2) | TP-FCS-031 | Pass |
| HLR-FCS-012 | LLR-FCS-031 | TC-031-03 (T3) | TP-FCS-031 | Pass |
| HLR-FCS-012 | LLR-FCS-031 | TC-031-04 (T4) | TP-FCS-031 | Pass |

### Practical Traceability Automation

DO-178C does not require specific tools, but automated consistency checks reduce review burden. The script below checks bidirectional trace links from a CSV export. Any such script is a candidate for tool qualification if its output is used to eliminate or reduce a required verification activity, so consider the DO-330 criteria before relying on it that way.

```python
import csv
from collections import defaultdict

def load_links(path):
    """CSV columns: source_id, target_id (e.g., HLR -> LLR, LLR -> TEST)."""
    links = defaultdict(set)
    with open(path, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            links[row["source_id"]].add(row["target_id"])
    return links

def check_traceability(hlrs, llrs, tests, hlr_to_llr, llr_to_test):
    findings = []
    for h in sorted(hlrs):
        if not hlr_to_llr.get(h):
            findings.append(f"HLR without LLR: {h}")
    covered_llrs = {l for ls in hlr_to_llr.values() for l in ls}
    for l in sorted(llrs):
        if l not in covered_llrs:
            findings.append(f"Derived or orphan LLR (needs safety assessment): {l}")
        if not llr_to_test.get(l):
            findings.append(f"LLR without test: {l}")
    traced_tests = {t for ts in llr_to_test.values() for t in ts}
    for t in sorted(tests):
        if t not in traced_tests:
            findings.append(f"Test without requirement: {t}")
    return findings

if __name__ == "__main__":
    hlr_to_llr = load_links("hlr_to_llr.csv")
    llr_to_test = load_links("llr_to_test.csv")
    hlrs = set(hlr_to_llr)  # in practice, load full requirement lists
    llrs = {l for ls in hlr_to_llr.values() for l in ls} | set(llr_to_test)
    tests = {t for ts in llr_to_test.values() for t in ts}
    for finding in check_traceability(hlrs, llrs, tests, hlr_to_llr, llr_to_test):
        print(finding)
```

**Output**

```text
LLR without test: LLR-FCS-044
Derived or orphan LLR (needs safety assessment): LLR-FCS-051
Test without requirement: TC-099-01
```

Each finding becomes a review item or problem report. Orphan LLRs are candidates for derived requirements that must be sent back to the system safety process.

### Open-Source Coverage Tooling Note

Recent compilers offer condition-level coverage instrumentation:

```bash
# GCC (condition coverage, version-dependent; available in recent releases)
gcc -O0 --coverage -fcondition-coverage -o fcs_test fcs.c fcs_test.c
./fcs_test
gcov --conditions fcs.c

# Clang/LLVM (MC/DC instrumentation, version-dependent; available in recent releases)
clang -O0 -fprofile-instr-generate -fcoverage-mapping -fcoverage-mcdc -o fcs_test fcs.c fcs_test.c
LLVM_PROFILE_FILE=fcs.profraw ./fcs_test
llvm-profdata merge -o fcs.profdata fcs.profraw
llvm-cov show ./fcs_test -instr-profile=fcs.profdata --show-mcdc
```

[Unverified] These outputs are suitable for engineering feedback during development. They are generally not qualified tools, and their MC/DC definitions and limits may differ from the DO-178C definition. For certification credit, projects typically use qualified commercial tools, or qualify tools under DO-330 and justify the approach in the PSAC. Behavior varies by tool version and compiler options.

### Configuration Management

Configuration management (CM) provides identification, baselines, change control, status accounting, and archive and retrieval. Lifecycle data is placed into one of two control categories:

| Category | Control Level | Typical Items |
| --- | --- | --- |
| CC1 | Strictest: baseline and trace, problem reporting, change control with authority review, protection against unauthorized change, archive and retrieval | EOC, source code, requirements, test cases and procedures (for higher levels), SCI, SAS |
| CC2 | Reduced: identification, baselining, change control as required, but lighter than CC1 | Some plan and review records, depending on DAL and project plan |

Key CM expectations:

- Every build must be reproducible from a controlled baseline. This includes the compiler, linker, build scripts, and environment.
- Problem reports are tracked and classified (for example, by whether they affect safety or airworthiness). Open problem reports at certification must be justified in the SAS.
- Changes trigger impact analysis, regression analysis, and re-verification as appropriate.

### Quality Assurance and Certification Liaison

**Software Quality Assurance (SQA)** operates as an independent function. It audits process conformance to plans and standards, reviews lifecycle data, tracks deviations, and performs **conformity review** before delivery of the software load. SQA has authority to escalate directly to management. Its records are evidence of the Table A-9 objectives.

**Certification liaison** covers communication with the authority. Its central elements are:

| Element | Description |
| --- | --- |
| PSAC | Agreed upfront with the authority |
| SOI reviews | Authority involvement in four stages: SOI 1 planning, SOI 2 development, SOI 3 verification, SOI 4 final. The scheme is detailed in FAA Order 8110.49A. |
| Software Configuration Index (SCI) | Identifies the configuration of the delivered software and its lifecycle data |
| Software Accomplishment Summary (SAS) | Final summary of compliance with the PSAC, deviations, open problem reports, and limitations |

Authority reviews can be delegated to Designated Engineering Representatives (DERs) in the FAA system, or equivalent delegation structures in other authorities.

### Additional Considerations (Section 12)

- **Previously Developed Software (PDS):** Software reused from another project. An applicant must evaluate its lifecycle data against current objectives and the changes in environment, typically performing gap analysis. Service history may support partial credit if justified [behavior and acceptance depend on the authority].
- **Option-Selectable Software:** Code selected by configuration (for example, vehicle variants). Deactivated variants must be verified as inactive, and the selection mechanism must be verified.
- **User-Modifiable Software:** Software or data intended to be changed by the user without invoking the full lifecycle. This requires protections and is evaluated case by case.
- **COTS software (including RTOS, device drivers, middleware):** DO-178C does not provide a separate COTS process. The applicant must satisfy the same objectives, which often requires obtaining or generating lifecycle data from the supplier or building a certification evidence package around the product.
- **Field-Loadable Software:** Requires part-number integrity checking and protection against loading the wrong software or a corrupted image.
- **Parameter Data Item Files (PDI):** Configuration data treated as software-like data and verified accordingly.
- **Tool Qualification:** See the following section.

### Tool Qualification (DO-330)

A tool needs qualification if its output is part of airborne software, or if it automates a verification activity and its output is used without independent verification, thereby eliminating, reducing, or automating a DO-178C process.

**Tool Qualification Criteria:**

1. **Criteria 1:** Output is part of the airborne software and could insert an error.
2. **Criteria 2:** Automates verification process(es) and could fail to detect an error, and its output is used to justify eliminating or reducing other verification or development processes.
3. **Criteria 3:** Could fail to detect an error, but does not meet Criteria 2.

**Tool Qualification Level (TQL) by software level and criteria:**

| Software Level | Criteria 1 | Criteria 2 | Criteria 3 |
| --- | --- | --- | --- |
| A | TQL-1 | TQL-4 | TQL-5 |
| B | TQL-2 | TQL-4 | TQL-5 |
| C | TQL-3 | TQL-5 | TQL-5 |
| D | TQL-4 | TQL-5 | TQL-5 |

TQL-1 is the most rigorous. A code generator used in a DAL A project (Criteria 1) needs TQL-1, which approaches the rigor of developing DAL A airborne software itself. A coverage analyzer (Criteria 2 or 3) typically needs TQL-4 or TQL-5.

### Supplements

| Supplement | Key Ideas |
| --- | --- |
| DO-331 (Model-Based) | Models can serve as specification or design models. Simulation-based verification may be credited. Model coverage analysis is introduced. Model-to-code traceability and verification of the code generator or generated code are required. |
| DO-332 (OOT) | Addresses inheritance, polymorphism, dynamic dispatch, templates, exceptions. Requires type consistency verification, bounded stack and heap analyses, and structural coverage that accounts for dynamic dispatch. |
| DO-333 (Formal Methods) | Allows formal analysis (for example, model checking, abstract interpretation, deductive verification) to satisfy some verification objectives, including partial replacement of testing, if soundness of the method is justified. |
| DO-330 (Tools) | Defines tool qualification process, TQLs, Tool Operational Requirements (TOR), and tool qualification data. |

### Architectural Strategies

DO-178C Section 2 recognizes architectural means that reduce the DAL of components or limit the propagation of faults:

- **Partitioning:** Space and time isolation (for example, via ARINC 653 partitioned RTOS or a separation kernel) so a lower-DAL partition cannot corrupt a higher-DAL one. Partitioning integrity must be verified.
- **Monitors and safety nets:** A simpler, higher-assurance monitor supervises a complex function. Run-time assurance (RTA) architectures for autonomy follow this idea.
- **Dissimilarity and redundancy:** Independent implementations to protect against common-mode software faults.
- **Requirements-level safety features:** Built-in tests, watchdogs, plausibility checks, graceful degradation modes.

Under ARP4754A, a Functional Development Assurance Level (FDAL) and Item Development Assurance Level (IDAL) may differ when architecture provides independence, which can lower the DAL for some items. Allocation requires a justified safety argument.

### Robotics and Autonomy Considerations

- **UAS and eVTOL certification:** Authorities typically assign DALs through system safety assessment under the aircraft's certification basis (for example, special conditions or category-specific rules). DO-178C is commonly proposed as a means of compliance for flight-critical software, but applicability and level depend on the project's basis. Confirm with the authority.
- **Autonomy and machine learning:** Learned components are difficult to fit into the requirements-based, deterministic verification expected by DO-178C. [Inference] A common architectural approach is to bound learned functions with a high-assurance run-time monitor. Industry and regulatory work on machine learning assurance for aviation is ongoing, so check current guidance from the relevant authority and standards committees.
- **Perception and sensor fusion:** Requirements may involve probabilistic performance. Requirements must still be verifiable, which often means defining measurable performance envelopes and dataset-based verification as part of the evidence.
- **ROS 2 and general-purpose middleware:** Dynamic discovery, dynamic allocation, and non-deterministic scheduling in general-purpose stacks complicate DO-178C evidence. A typical path is to isolate non-certified middleware in a lower-DAL partition and keep flight-critical code on a certifiable RTOS with static configuration.
- **Multi-core processors:** Interference channels (shared caches, memory controllers, buses) complicate WCET and partitioning arguments. Follow current multi-core guidance (CAST-32A, and AC 20-193 / AMC 20-193 where applicable).
- **Security:** DO-326A and companion documents require airworthiness security assurance for systems whose compromise could affect safety. Security requirements become part of system and software requirements.

### Comparison With Other Safety Standards

| Standard | Domain | Integrity Levels | Notes |
| --- | --- | --- | --- |
| DO-178C | Airborne software | DAL A to E | Objectives-based. MC/DC at highest level. Independence of verification. |
| ISO 26262 | Automotive | ASIL A to D, plus QM | Lifecycle-based with ASIL decomposition. Structural coverage recommendations are graduated by ASIL. |
| IEC 61508 | General functional safety | SIL 1 to 4 | Generic parent for sector standards. Techniques are recommended or highly recommended per SIL. |
| EN 50128 | Railway software | SIL 0 to 4 | Derived from IEC 61508 concepts. Defined roles and independence requirements. |
| IEC 62304 | Medical device software | Class A to C | Risk-classification based. Lighter structural coverage expectations. |
| ECSS-E-ST-40C | Space software | Criticality categories A to D | Space-specific tailoring with software criticality classification. |

### Common Pitfalls

- Setting the DAL in the software team rather than receiving it from the system safety assessment.
- Writing requirements that are untestable, ambiguous, or that embed design detail, which weakens both reviews and test derivation.
- Generating tests from code to hit coverage rather than from requirements, which produces coverage without evidence of requirements compliance.
- Leaving derived requirements unreported to the safety process.
- Allowing dead code, debug hooks, or unreviewed compiler-generated constructs to remain in the delivered build.
- Treating the compiler, linker, and build environment as uncontrolled, which prevents reproducible builds.
- Underestimating tool qualification effort (for example, code generators and coverage tools).
- Starting SOI engagement late, so disagreements about means of compliance surface near delivery.
- Postponing target-hardware testing to the end of the project.
- Failing to preserve independence between developers and verifiers for objectives that require it.

### Certification Evidence Checklist

| Category | Evidence Items |
| --- | --- |
| Planning | PSAC, SDP, SVP, SCMP, SQAP, requirements, design, and code standards |
| Development | Software Requirements Data, Design Description, Source Code, EOC, Trace Data |
| Verification | Software Verification Cases and Procedures, Software Verification Results, review and analysis records, coverage reports, WCET/stack/memory analyses |
| Configuration Management | SCI, Software Life Cycle Environment Configuration Index, Problem Reports, Configuration Management Records, Archive |
| Quality Assurance | SQA Records, audit results, conformity review records |
| Certification | SAS, SOI review records, tool qualification data (if applicable), compliance matrix |

**Conclusion**

DO-178C gives a structured, objectives-based route to demonstrate that airborne software is developed and verified with a rigor proportional to its safety impact. Its central requirements are a safety-derived DAL, well-formed and traceable requirements, requirements-based testing with robustness cases, and structural coverage analysis (up to MC/DC at DAL A), all under controlled configuration management and independent quality assurance. For robotics and autonomy, the same principles apply, with extra attention to architecture, such as partitioning and run-time monitors, to contain components that cannot be exhaustively verified through traditional means.

**Related Topics**

- ARP4754A system development process and DAL/FDAL allocation
- ARP4761 safety assessment methods (FHA, FTA, FMEA, CCA)
- DO-330 tool qualification and TQL determination
- DO-331 model-based development and model coverage
- DO-333 formal methods and abstract interpretation for verification credit
- MC/DC theory: unique-cause versus masking MC/DC
- ARINC 653 partitioned RTOS and separation kernels
- Multi-core interference analysis and WCET analysis
- DO-254 airborne electronic hardware assurance
- DO-326A airworthiness security process
- Run-time assurance (RTA) architectures for autonomous flight
- Machine learning assurance in aviation (emerging guidance)
- UAS and eVTOL certification bases (EASA special conditions, FAA means of compliance)
- Comparison with ISO 26262, IEC 61508, and IEC 62304 in robotics products
- Agile and iterative lifecycle tailoring for DO-178C projects