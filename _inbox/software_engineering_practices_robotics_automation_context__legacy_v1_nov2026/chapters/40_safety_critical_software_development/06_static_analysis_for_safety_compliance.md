## Static Analysis for Safety Compliance


Static analysis examines source code, models or binaries without executing them, in order to find defects, enforce coding rules and prove selected properties. In safety-critical software it serves two purposes. It is a **defect-detection technique** that can reach paths and input combinations that testing rarely covers. It is also a **compliance mechanism**, because safety standards expect a documented coding standard, evidence that the code conforms to it, and evidence of freedom from certain classes of runtime error. For robotics and automation, it applies to safety controllers, motion supervisors, drivers, real-time middleware and the glue code around them.

> This material is technical education, not a substitute for the applicable standards, tool vendor documentation or an assessor's judgement. Standard clause numbers, rule counts, tool capabilities and qualification status change between editions and versions, so verify them against current documents.

### Role in Safety Standards

Safety standards seldom name specific tools. They expect certain **activities and evidence**, and static analysis is a common way to supply it.

| Standard | Typical expectation relevant to static analysis |
| --- | --- |
| IEC 61508-3 | Coding standards and language subsets, defensive programming, and static analysis techniques (control flow, data flow, symbolic execution, inspections) as verification measures. Static analysis is generally highly recommended at the highest integrity levels (SIL 3 and SIL 4). Software tools are classified T1 to T3 |
| ISO 26262-6 | Modelling and coding guideline topics (low complexity, language subsets, strong typing, defensive implementation, style guides, naming conventions) and unit verification methods that include control flow analysis, data flow analysis, static code analysis and static analysis based on abstract interpretation. Tool confidence is addressed in ISO 26262-8 |
| ISO 13849-1 and IEC 62061 | Requirements for safety-related embedded software, including coding rules, verification and analysis measures that become more demanding at higher performance levels or SIL claim limits |
| IEC 62304 | Software unit verification with acceptance criteria, which often include coding standard conformance and static analysis for higher safety classes |
| EN 50128 | Static analysis listed among verification techniques, highly recommended at higher SIL |
| DO-178C and DO-330 / DO-333 | Source code verification objectives, tool qualification levels (TQL), and formal methods supplement for sound analysis credit |
| ISO/SAE 21434 and IEC 62443 | Secure coding and vulnerability detection, which supports safety because a compromised safety function is a safety failure |

The exact table numbers, recommendation levels and wording differ between editions, so quote them from the edition used in the project.

**What the assessor typically wants to see**

1. A coding standard (or language subset) chosen and justified for the integrity level.
2. A documented plan for how each guideline is enforced (tool, review or both).
3. Evidence of results for the exact code baseline: violations, fixes, deviations.
4. Justification that the tool is adequate for its use (qualification or compensating measures).
5. Traceability from analysis results to the verification plan and safety case.

### Analysis Techniques

| Technique | What it does | Strength | Limitation |
| --- | --- | --- | --- |
| Compiler diagnostics | Warnings on conversions, shadowing, unused values, format strings | Free, fast, run on every build | Shallow, limited cross-function reasoning |
| Coding rule checking | Syntactic and semantic matching against MISRA, CERT, project rules | Deterministic, reproducible, maps directly to a standard | Does not prove absence of runtime errors |
| Pattern and data flow analysis | Tracks values and states along paths to find null dereference, leaks, uninitialised use, dead code | Good bug yield, scalable | False positives and false negatives depend on the heuristics |
| Call graph and stack analysis | Computes maximum call depth and stack usage, finds recursion | Needed for static memory budgets | Indirect calls and interrupts need annotations |
| Abstract interpretation | Computes sound over-approximations of all possible values to prove absence of classes of runtime errors | Can prove absence of overflow, out-of-bounds, division by zero, invalid pointers (within its assumptions) | Can raise false alarms, needs configuration and sometimes annotations, scales less well to very large or complex code |
| Symbolic execution | Explores paths with symbolic inputs | Finds concrete failing conditions | Path explosion, bounded coverage |
| Bounded model checking | Checks properties up to a loop or depth bound | Precise counterexamples | Bounded, not a general proof |
| Deductive verification | Proves contracts and functional properties (for example SPARK, Frama-C WP) | Strongest evidence for specified properties | Needs annotations and expertise, limited language subset |
| Taint analysis | Follows untrusted data to sensitive sinks | Security and input validation | Needs source and sink models |
| Timing and WCET analysis | Bounds execution time statically | Supports schedulability evidence | Needs a hardware timing model |
| Metrics analysis | Cyclomatic complexity, nesting, function size, coupling | Supports low-complexity requirements | Metrics are proxies, not proof of quality |

**Soundness and precision**

- A **sound** analysis never misses a defect in the class it targets, within its stated assumptions. It may report false alarms.
- A **complete** analysis never reports a false alarm. For undecidable properties, no tool can be both sound and complete on all programs (a consequence of Rice's theorem), so tools trade between the two.
- Heuristic bug finders favour few false alarms and accept missed defects. Sound analyzers favour no missed defects and accept some unresolved alarms.
- A safety argument must state which of the two properties the claim relies on.

**Abstract interpretation in brief**

An abstract domain approximates sets of concrete values. A sound analysis satisfies:

$$\llbracket P \rrbracket \subseteq \gamma\left(\llbracket P \rrbracket^{\#}\right)$$

Here $\llbracket P \rrbracket$ is the set of concrete behaviours of the program $P$, $\llbracket P \rrbracket^{\#}$ is the abstract result and $\gamma$ maps abstract elements back to concrete sets. The analysis result therefore always includes every real behaviour, possibly plus some that cannot occur.

**Example: interval analysis**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Interval:
    lo: int
    hi: int

    def __add__(self, k):
        return Interval(self.lo + k, self.hi + k)

    def __mul__(self, k):
        a, b = self.lo * k, self.hi * k
        return Interval(min(a, b), max(a, b))

    def contains(self, v):
        return self.lo <= v <= self.hi

    def meet_gt(self, v):          # refine with the guard "value > v"
        return Interval(max(self.lo, v + 1), self.hi)

    def __str__(self):
        return f"[{self.lo}, {self.hi}]"

def check_div(divisor, label):
    verdict = "POSSIBLE division by zero" if divisor.contains(0) else "safe"
    print(f"{label}: divisor in {divisor} -> {verdict}")

x = Interval(0, 10)          # e.g. sensor value known to be within 0..10
y = x * 2 + (-5)             # y = 2*x - 5
check_div(y, "unguarded")

y_guarded = y.meet_gt(0)     # after "if (y > 0)"
check_div(y_guarded, "guarded  ")
```

**Output**

```text
unguarded: divisor in [-5, 15] -> POSSIBLE division by zero
guarded  : divisor in [1, 15] -> safe
```

The unguarded case is flagged because zero is in the computed range. The guard narrows the range and removes the alarm. Real analyzers use richer (including relational) domains and must model integer widths, wraparound, floating point and memory.

### Coding Standards and Language Subsets

| Standard | Language | Notes |
| --- | --- | --- |
| MISRA C:2012, C:2023, C:2025 | C | The dominant safety-related C standard. The 2025 edition (March 2025) is an incremental update to 2023, covering C90, C99 and C11/C18. Reported changes include four new rules (such as a rule against tentative definitions in headers), several revised rules, rationalised and renumbered guidelines, and a new "Disapplied" category for guidelines for which compliance is not required. Tool vendors report that guideline totals are a little over 220 |
| MISRA C++:2023 | C++17 | Consolidates the earlier MISRA C++:2008 and the AUTOSAR C++14 guidelines into one standard. Tool vendors report a technical corrigendum (TC1) for it, so check the current edition |
| AUTOSAR C++14 Guidelines | C++14 | Superseded in practice by MISRA C++:2023, but still found in existing projects |
| CERT C and CERT C++ | C, C++ | Secure coding rules, complementary to MISRA, with a focus on vulnerabilities |
| CWE | Any | A taxonomy of weakness types used to classify findings, not a coding standard |
| ISO/IEC TS 17961 | C | Secure coding rules written for analyzers |
| NASA/JPL "Power of Ten" and JSF AV C++ | C, C++ | Influential project-level rule sets |
| SPARK | Ada subset | Designed for formal proof of absence of runtime errors and of functional contracts |
| Rust (safe subset) | Rust | Language-level prevention of memory errors. [Unverified] Safety-qualified Rust toolchains exist from some vendors, so check their qualification scope. `unsafe` blocks still need review and analysis |

**MISRA guideline structure**

- **Categories:** Mandatory (must be met, no deviation), Required (must be met or formally deviated), Advisory (good practice with less formal handling). The 2025 edition adds Disapplied.
- **Rules versus directives:** Rules can be checked from the code alone. Directives involve design intent, process or documentation, so they cannot be fully checked automatically.
- **Decidability and scope:** Rules are classified as decidable or undecidable, and as single translation unit or system. Whole-program ("system") rules require analysis across all translation units.
- **Compliance documents:** MISRA Compliance defines the artefacts that support a claim of compliance. These include the Guideline Enforcement Plan (how each guideline is checked), the Guideline Recategorization Plan (stricter categories for specific guidelines), deviation records, and a Guideline Compliance Summary.

**Example: typical findings and fixes**

Non-compliant code (rule references are illustrative and follow MISRA C:2012 numbering):

```c
#include <stdlib.h>                          /* dynamic memory: Dir 4.12, Rule 21.3 */

int saturate(int pos, int lim)
{
    int *tmp = (int *)malloc(sizeof(int));   /* Rule 21.3; result not checked: Dir 4.1 */
    *tmp = pos;                              /* possible null dereference */
    if (*tmp > lim) { *tmp = lim; }
    return *tmp;                             /* memory never released: Rule 22.1 */
}

uint16_t scale(uint16_t raw, bool use_gain)
{
    float32_t gain;                          /* not set on all paths */
    if (use_gain) { gain = 1.5F; }
    return (uint16_t)(raw * gain);           /* Rule 9.1 (mandatory); essential type issues (Rule 10.x) */
}
```

Compliant rewrite:

```c
int32_t saturate(int32_t pos, int32_t lim_min, int32_t lim_max)
{
    int32_t result = pos;

    if (result > lim_max)
    {
        result = lim_max;
    }
    else if (result < lim_min)
    {
        result = lim_min;
    }
    else
    {
        /* value already within limits */
    }
    return result;
}

uint16_t scale(uint16_t raw, bool use_gain)
{
    float32_t gain = 1.0F;                   /* initialised on every path */
    float32_t scaled;

    if (use_gain)
    {
        gain = 1.5F;
    }
    scaled = (float32_t)raw * gain;          /* explicit, consistent operand types */

    return (scaled > 65535.0F) ? (uint16_t)65535U : (uint16_t)scaled;
}
```

The compliant version also adds explicit range handling so the conversion cannot overflow. Whether a particular checker accepts it depends on its configuration and on how the project defines its typedefs (for example `float32_t`).

**Using the type system as a static check (C++)**

Strong types make unit mix-ups compile errors, which no later analysis has to catch:

```cpp
struct Radians { float value; };
struct Degrees { float value; };

constexpr Radians to_radians(Degrees d) { return Radians{d.value * 0.0174532925F}; }

void set_joint_target(Radians target);

void example()
{
    set_joint_target(to_radians(Degrees{90.0F}));   // accepted
    // set_joint_target(Degrees{90.0F});            // rejected: no implicit conversion
}
```

### Tool Landscape

Capabilities and qualification offerings change, so treat the table as orientation and confirm against vendor documentation.

| Category | Examples | Typical use |
| --- | --- | --- |
| Rule checkers with MISRA support | Perforce Helix QAC, Axivion (Qt), Parasoft C/C++test, LDRA, Klocwork, Synopsys Coverity, GrammaTech CodeSonar, PC-lint Plus, Polyspace Bug Finder | Coding standard enforcement and general defect detection. Vendors state coverage of automatically checkable guidelines. Verify the exact standard edition and rule coverage |
| Sound abstract interpretation | Astrée (AbsInt), Polyspace Code Prover, TrustInSoft Analyzer | Proof of absence of selected runtime errors |
| Formal verification | SPARK and GNATprove, Frama-C (WP and Eva plugins), CBMC | Contract proofs, bounded checks, high-assurance modules |
| Open source analyzers | clang-tidy, Clang Static Analyzer, Cppcheck (with its MISRA addon), Infer | Early feedback and breadth. [Inference] They are often used with other tools because their MISRA coverage and qualification evidence are typically more limited |
| Timing and stack tools | aiT WCET analyzer, StackAnalyzer, compiler stack usage output | Timing and memory budget evidence |
| Model-level analysis | Simulink Design Verifier, SCADE verification | Analysis of models before code generation |
| Python and ROS tooling | mypy, pylint, ruff, bandit | Non-safety-side nodes, scripts and tooling |

**Ways to combine tools**

- A fast, rule-oriented checker in the developer loop.
- A whole-program or sound analyzer in nightly or release builds.
- Compiler warnings as errors as a baseline.
- Reviews for the rules that tools cannot decide.

### Integrating Static Analysis into the Workflow

```mermaid
flowchart LR
    A["IDE: fast rule checks"] --> B["Pre-commit: formatting, compiler warnings as errors"]
    B --> C["CI build: rule checker and diff-based gating"]
    C --> D["Nightly: deep whole-program analysis, stack and taint"]
    D --> E{"Gate: mandatory = 0, required fixed or deviated?"}
    E -- "Pass" --> F["Release baseline: archive reports, tool and config hashes"]
    E -- "Fail" --> G["Triage: fix, deviate with approval, or correct tool configuration"]
    G --> C
```

**Practices**

1. **Define the rule set first.** Select the standard and edition, the language dialect and the guideline categorisation before analysing code, and record them in the Guideline Enforcement Plan.
2. **Make the analysis reproducible.** Record tool versions, checker configuration, compiler and flags, target defines, include paths and the exact commit. Configuration changes alter results, so version-control them with the code.
3. **Analyse the code that ships.** Use the same preprocessor definitions and compile commands as the production build.
4. **Gate on policy.** Zero mandatory violations, every required violation either fixed or covered by an approved deviation, advisory violations tracked.
5. **Baseline legacy code carefully.** For existing code, record the baseline findings and fail only on new findings in changed code, while planning remediation for the baseline. The baseline remains a compliance gap until closed or justified.
6. **Control suppressions.** Use inline suppressions only with a rule ID, a justification and an owner, and review them regularly.
7. **Review what tools cannot decide.** Directives and undecidable rules need manual review criteria.
8. **Keep evidence.** Store reports in a stable format (for example SARIF or XML), plus summaries per release.

**Example: compiler and rule-checker configuration**

Compiler flags (C code, GCC-style; availability varies by compiler version):

```cmake
target_compile_options(safety_lib PRIVATE
  -Wall -Wextra -Wpedantic -Wconversion -Wsign-conversion -Wshadow
  -Wcast-align -Wcast-qual -Wundef -Wformat=2 -Wdouble-promotion
  -Wnull-dereference -Wstrict-prototypes -Wmissing-prototypes
  -Wstack-usage=2048 -Werror)
```

`.clang-tidy`:

```yaml
Checks: >
  -*,
  bugprone-*,
  cert-*,
  clang-analyzer-*,
  concurrency-*,
  misc-*,
  performance-*,
  readability-function-cognitive-complexity,
  -bugprone-easily-swappable-parameters
WarningsAsErrors: '*'
HeaderFilterRegex: '^(src|include)/'
CheckOptions:
  - key: readability-function-cognitive-complexity.Threshold
    value: '15'
```

CI script:

```bash
#!/usr/bin/env bash
set -euo pipefail

BUILD_DIR=build
REPORT_DIR=reports/static
mkdir -p "$REPORT_DIR"

cmake -S . -B "$BUILD_DIR" -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build "$BUILD_DIR'' -- -j''$(nproc)"

# Record the analysis environment for reproducibility
{ cppcheck --version; clang-tidy --version; } > "$REPORT_DIR/tool_versions.txt"
sha256sum config/* .clang-tidy > "$REPORT_DIR/config.sha256"

# Rule checking with the project-approved configuration
cppcheck --project="$BUILD_DIR/compile_commands.json" \
         --enable=warning,style,performance,portability \
         --addon=tools/misra_addon.json \
         --inline-suppr \
         --suppressions-list=config/suppressions.txt \
         --error-exitcode=1 \
         --xml --xml-version=2 2> "$REPORT_DIR/cppcheck.xml"

run-clang-tidy -p "$BUILD_DIR'' -quiet > ''$REPORT_DIR/clang_tidy.txt"
```

The Cppcheck MISRA addon needs a user-supplied rule text file because MISRA rule texts are copyrighted. [Inference] A partial open source MISRA addon is not by itself evidence of full guideline coverage, so check coverage against the Guideline Enforcement Plan.

### Policy Gate and Deviation Handling

A deviation is a documented, approved departure from a required guideline. Mandatory guidelines cannot be deviated.

**Deviation record template**

```yaml
- id: DEV-007
  guideline: "MISRA C:2012 Rule 21.3"
  category: required
  scope: "src/alloc.c, function pool_init()"
  justification: "One-time allocation during startup, before the scheduler starts"
  risk_assessment: "Allocation failure is detected at init and causes a safe boot failure"
  compensating_measures:
    - "Link check forbids allocation symbols outside alloc.c"
    - "No allocation after initialisation (runtime check)"
  approved_by: "Safety Manager"
  valid_until: "2027-06-30"
```

**Automated gate example**

The script reads results in a SARIF-like structure and applies the policy: mandatory violations always fail, required violations fail unless an approved deviation covers them, and advisory findings are recorded.

```python
import re
import sys

CATEGORY = {"9.1": "mandatory", "21.3": "required",
            "11.5": "advisory", "17.7": "required"}

DEVIATIONS = {("21.3", "src/alloc.c"): "DEV-007"}   # approved and in date

def result(rule, path, line):
    return {"ruleId": f"misra-c2012-{rule}",
            "locations": [{"physicalLocation": {
                "artifactLocation": {"uri": path},
                "region": {"startLine": line}}}]}

SARIF = {"runs": [{"results": [
    result("9.1",  "src/scale.c", 12),
    result("21.3", "src/alloc.c", 40),
    result("11.5", "src/hal.c",   77),
    result("17.7", "src/log.c",   15),
]}]}

def rule_number(rule_id):
    return re.search(r"(\d+\.\d+)$", rule_id).group(1)

def gate(sarif):
    failures, notes = [], []
    for res in sarif["runs"][0]["results"]:
        num = rule_number(res["ruleId"])
        loc = res["locations"][0]["physicalLocation"]
        where = f'{loc["artifactLocation"]["uri"]}:{loc["region"]["startLine"]}'
        path = loc["artifactLocation"]["uri"]
        cat = CATEGORY[num]
        if cat == "mandatory":
            failures.append(f"FAIL  Rule {num} (mandatory) at {where}: deviations not permitted")
        elif cat == "required":
            dev = DEVIATIONS.get((num, path))
            if dev:
                notes.append(f"DEVIATED  Rule {num} (required) at {where}: {dev}")
            else:
                failures.append(f"FAIL  Rule {num} (required) at {where}: no approved deviation")
        else:
            notes.append(f"ADVISORY  Rule {num} at {where}")
    return failures, notes

failures, notes = gate(SARIF)
for line in failures + notes:
    print(line)
state = "FAILED" if failures else "PASSED"
print(f"Gate result: {state} ({len(failures)} failures, {len(notes)} notes)")
sys.exit(1 if failures else 0)
```

**Output**

```text
FAIL  Rule 9.1 (mandatory) at src/scale.c:12: deviations not permitted
FAIL  Rule 17.7 (required) at src/log.c:15: no approved deviation
DEVIATED  Rule 21.3 (required) at src/alloc.c:40: DEV-007
ADVISORY  Rule 11.5 at src/hal.c:77
Gate result: FAILED (2 failures, 2 notes)
```

A production gate also checks that deviations are in date and still match the code, that suppressions have records, and that the analysis configuration matches the approved baseline.

### Defect Classes for Robotic and Automation Software

| Defect class | Examples | Typical detection |
| --- | --- | --- |
| Runtime errors | Integer overflow, division by zero, array bounds, null or dangling pointers, uninitialised data | Abstract interpretation, data flow analysis, compiler warnings |
| Numeric issues | Float to integer overflow, NaN or infinity propagation, precision loss, unit mix-ups | Type rules, conversion rules, strong types, interval analysis |
| Memory and resource | Leaks, double free, use after free, unbounded stack or heap | Rule checking (no dynamic memory), stack analysis, leak analysis |
| Control flow | Unreachable code, invariant conditions, missing default branches, recursion | Rule checking, control flow analysis |
| Concurrency | Data races, lock-order inversion, unprotected shared state, ISR and task conflicts | Concurrency analyzers, rule checks on shared data, design review |
| Interface errors | Mismatched types, wrong message sizes, ignored return codes | Compiler checks, cross-translation-unit analysis |
| Timing | Unbounded loops, excessive blocking, deadline overrun | WCET and schedulability analysis, loop bound analysis |
| Security | Unvalidated input, format string issues, buffer overflows | Taint analysis, CERT and CWE checks |

### Qualification of Static Analysis Tools

If a static analyzer's output is used to claim that a defect class is absent, a tool fault (a missed defect) could invalidate that claim. Standards therefore require confidence in the tool for its intended use.

**ISO 26262-8 approach**

- **Tool Impact (TI):** TI1 means the tool cannot introduce or fail to detect an error in safety-related software. TI2 means it can.
- **Tool error Detection (TD):** TD1 means high confidence that a tool malfunction would be detected or prevented elsewhere. TD2 means medium. TD3 means low or none.
- **Tool Confidence Level (TCL):** TI1 gives TCL1. TI2 with TD1 gives TCL1, with TD2 gives TCL2, and with TD3 gives TCL3.

```mermaid
flowchart TD
    A["Tool use case"] --> B{"Can tool malfunction introduce or fail to detect errors? (TI)"}
    B -- "No: TI1" --> C["TCL1: no qualification measures required"]
    B -- "Yes: TI2" --> D{"Would errors be caught elsewhere? (TD)"}
    D -- "High confidence: TD1" --> C
    D -- "Medium: TD2" --> E["TCL2: qualification measures by ASIL"]
    D -- "Low or none: TD3" --> F["TCL3: strongest measures by ASIL"]
```

A static analyzer used as the only means to show absence of a defect class is often TI2, and whether it is TD2 or TD3 depends on what other measures would catch a missed defect.

**IEC 61508-3** classifies software tools as T1 (no output that affects the safety software), T2 (could fail to reveal an error, which describes most analyzers) and T3 (output can introduce errors, such as compilers). **DO-330** defines Tool Qualification Levels.

**Typical qualification measures**

| Measure | Description |
| --- | --- |
| Vendor qualification kit | Tool operational requirements, qualification plan and test evidence, assessed by a third party. Verify the kit's scope against your tool version, configuration and use case |
| Validation | Run the tool over test suites with known defects and rule violations (for example synthetic suites such as the Juliet test suite for CWE-class defects, and project-specific rule test cases) and confirm expected detections |
| Increased confidence from use | Documented operating experience, which needs evidence and similar usage context |
| Compensating measures | Use two independent analyzers, add targeted reviews, or add dynamic tests for the highest-risk defect classes |
| Restrict the claim | Use the tool for defect finding only, and do not claim absence of a defect class from its silence |

### Metrics and Complexity

Standards expect low complexity, and metrics help to enforce it. A common measure is McCabe cyclomatic complexity:

$$v(G) = E - N + 2P$$

Here $E$ is the number of edges, $N$ the number of nodes in the control flow graph and $P$ the number of connected components (1 for a single function).

Typical project-level limits are set in the coding standard and reviewed in the Guideline Enforcement Plan. Commonly cited examples are a per-function cyclomatic complexity limit around 10 and limits on nesting depth, function length and parameter count. [Unverified] Specific thresholds vary between organisations and standards, so define and justify them in the project.

Other useful measures are stack usage per function, call-graph depth, number of deviations per module and violation trend over time.

### Evidence Package for an Assessment

| Artefact | Content |
| --- | --- |
| Coding standard definition | Chosen standard and edition, language dialect, project-specific additions |
| Guideline Enforcement Plan | For each guideline: checked by tool, by review, or both, and with which checker |
| Guideline Recategorization record | Any guideline made stricter than the standard category |
| Tool qualification evidence | TI, TD and TCL analysis (or T class), qualification kit or validation results, known limitations |
| Analysis configuration | Tool and checker versions, configuration files, build commands, hash of the code baseline |
| Analysis reports | Findings per release, with resolution status |
| Deviation register | Approved deviations with justification, scope, approver and expiry |
| Compliance summary | Statement per guideline: compliant, deviated, disapplied or not applicable |
| Traceability | Links to the verification plan, requirements and safety case |
| Review records | Manual review results for guidelines that tools cannot decide |

### Limitations

- Static analysis does not replace testing. It does not check that the software does what the requirements specify, and it does not measure timing on the real target (unless a WCET tool is used with a valid hardware model).
- Sound results hold only under the analysis assumptions: language semantics, compiler behaviour, memory model, the configuration of the analysis and the modelled environment. Assumptions that are not valid for the target invalidate the result.
- Results at source level do not automatically transfer to the compiled binary if the compiler can introduce or remove behaviour. Compiler qualification or object-level verification covers that gap.
- Some tools check different language dialects or extensions, so check that the dialect and compiler-specific extensions used in the project are modelled correctly.
- Numbers of rules checked automatically do not equal compliance, because some guidelines remain a review responsibility.

### Common Pitfalls

- Running the analyzer on a different build configuration than the one that ships.
- Treating tool silence as proof for a heuristic tool that was not designed to be sound.
- Suppressing findings in bulk without per-case justification, or letting suppressions outlive the code they described.
- Changing tool versions or checker settings without re-running the baseline and recording the impact.
- Claiming MISRA compliance without a Guideline Enforcement Plan, a deviation process and a compliance summary.
- Ignoring whole-program (system) rules by only analysing files individually.
- Relying on open source defaults and assuming they map to a standard's rule set.
- Not accounting for generated code, third-party code and libraries (for example, auto-generated message code) in the policy. They need an explicit stance: analyse, wrap or isolate.
- Forgetting AI-assisted or auto-generated code. [Inference] Compliance expectations apply to the code regardless of its origin, and vendors of MISRA tooling state the same position for MISRA C:2025.
- Over-tuning the tool to reduce noise until it also hides true defects.

**Key Points**

- Static analysis delivers both defect detection and compliance evidence, and safety standards expect a coding standard, enforcement evidence, justified deviations and confidence in the tools.
- Choose techniques according to the claim: rule checkers for coding standard conformance, sound abstract interpretation for absence of runtime errors, formal methods for functional contracts, and WCET and stack tools for resource bounds.
- MISRA C:2025 (published March 2025) is an incremental update to MISRA C:2023, and MISRA C++:2023 consolidates the earlier MISRA and AUTOSAR C++ guidance. Always state the exact edition in the plan.
- Mandatory guidelines cannot be deviated. Required guidelines need a formal deviation. Reproducibility depends on recording tool versions, configuration and build settings.
- Tool qualification (TI, TD and TCL, or T1 to T3) follows from how the analysis output is used in the safety argument.
- Static analysis complements, and does not replace, requirements-based testing, coverage analysis, reviews and system-level safety analysis.

**Sources Consulted**

- Perforce documentation and blog posts on MISRA C:2025 and MISRA C guideline history
- Qt Group / Axivion material on MISRA C:2025 and MISRA C++:2023 checker coverage
- LDRA article on changes in MISRA C:2025
- MathWorks Polyspace documentation on supported coding standards and release dates
- Parasoft material on the MISRA C 2025 update

### Next Steps

**Related Topics**

- MISRA Compliance: Guideline Enforcement Plan, deviations and compliance summaries
- Abstract interpretation tools and configuring sound analyzers
- Formal verification with SPARK, Frama-C and bounded model checking
- Software tool qualification under ISO 26262-8, IEC 61508 and DO-330
- Unit testing, structural coverage (statement, branch, MC/DC) and how it complements static analysis
- Worst-case execution time and stack usage analysis
- Concurrency analysis for RTOS and multicore safety software
- Secure coding standards (CERT, CWE) and taint analysis
- Safe Rust and qualified Rust toolchains for safety-critical systems
- Static analysis of ROS 2 C++ and Python code
- Handling generated code and third-party code in safety projects
- Safety case construction with Goal Structuring Notation