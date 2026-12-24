## Structural Coverage Requirements


Structural coverage measures how much of a program's structure (statements, branches, Boolean conditions, function calls) is exercised by a test suite. In safety-critical development it is used as a **completeness check on requirements-based testing**. The tests are derived from requirements. Coverage is then measured to show that the tests also exercised the code, and that any code left unexercised is understood: untested, undocumented, dead, deactivated or defensive. Safety standards specify which coverage metric is expected at each integrity level, and assessors expect evidence that the target was met or that each gap was justified.

> This material is technical education, not a substitute for the applicable standards, certification authority guidance or an assessor's judgement. Recommendation levels, objective numbers and tool behaviour differ by edition and version, so verify them against current documents.

### Purpose and Limits

**What structural coverage shows**

- Which code was executed by the tests, and which was not.
- Evidence that unexpected code (dead code, unintended functionality, leftover debug code) is identified.
- A reproducible, quantitative completeness criterion for verification.

**What it does not show**

- That the software meets its requirements. A test can execute a line without checking its result.
- That all input combinations, timing, interleavings or data-dependent faults were tested.
- That the code is free of defects, even at 100% coverage.

Coverage is therefore a necessary quality gate, not a sufficient one. It is combined with requirements-based testing, reviews, static analysis and, where needed, fault injection and formal methods.

### Coverage Criteria

| Criterion | Requirement for 100% | Typical use |
| --- | --- | --- |
| Function (entry point) coverage | Every function is entered at least once | Architecture-level checks, lower integrity levels |
| Call coverage | Every function call site is executed at least once | Architecture-level checks |
| Statement coverage | Every executable statement is executed at least once | Lower integrity levels |
| Decision (branch) coverage | Every decision has taken both true and false outcomes, and every entry and exit point has been invoked. Branch coverage counts control-flow edges and in practice behaves the same for most code | Medium integrity levels |
| Condition coverage | Every condition in every decision has taken both true and false values | Rarely a standalone requirement, as it can leave decision outcomes untested |
| Condition/decision coverage | Condition coverage and decision coverage together | Intermediate, seldom specified |
| Modified condition/decision coverage (MC/DC) | In addition to decision coverage, each condition has been shown to independently affect the decision outcome | Highest integrity levels |
| Multiple condition coverage (MCC) | Every combination of condition values in each decision | Exhaustive, impractical for decisions with many conditions |
| Loop coverage | Loops are executed zero, one and multiple times (and at their bound where relevant) | Complement to the above |
| Path coverage | Every distinct path through a function | Usually infeasible because the number of paths grows exponentially with branches |
| Data-flow coverage | Definition-use pairs of variables are exercised | Supplementary |

**Subsumption**

A criterion subsumes another if achieving 100% of the stronger one guarantees 100% of the weaker one (assuming the code has no unreachable parts or special constructs such as exception handlers):

```mermaid
flowchart TD
    MCC["Multiple condition coverage"] -->|"subsumes"| MCDC["MC/DC"]
    MCDC -->|"subsumes"| CDC["Condition/decision coverage"]
    CDC -->|"subsumes"| DC["Decision (branch) coverage"]
    CDC -->|"subsumes"| CC["Condition coverage"]
    DC -->|"subsumes"| SC["Statement coverage"]
```

Condition coverage alone does not subsume decision coverage. For $(A \land B) \lor C$, two tests with $(A,B,C) = (1,1,0)$ and $(0,0,1)$ give every condition both values, yet the decision is true in both tests.

**Coverage ratios**

$$\text{Statement coverage} = \frac{\text{statements executed}}{\text{statements total}} \times 100\%$$



$$\text{Decision coverage} = \frac{\text{decision outcomes exercised}}{2 \times \text{decisions}} \times 100\%$$



$$\text{MC/DC} = \frac{\text{conditions with independence demonstrated}}{\text{conditions total}} \times 100\%$$

### MC/DC in Detail

A decision with $n$ conditions needs at least $n+1$ test vectors for MC/DC (when each condition can be shown independent with shared vectors) and at most $2n$. Multiple condition coverage needs up to $2^n$:

$$n + 1 \le N_{MC/DC} \le 2n \qquad N_{MCC} = 2^n$$

For $n = 8$ conditions, MC/DC needs between 9 and 16 tests, while MCC could need 256.

**Variants**

| Variant | Meaning |
| --- | --- |
| Unique-cause MC/DC | In an independence pair, only the target condition changes. All other conditions keep the same values |
| Masking MC/DC | Other conditions may differ between the two tests as long as their effect on the outcome is masked (they cannot influence the decision in that test). This accommodates short-circuit evaluation and coupled conditions |
| Unique-cause plus masking | Unique-cause where possible, masking only for strongly coupled conditions |

DO-178C-related guidance accepts masking MC/DC. Check what the project's certification authority or assessor accepts.

**Short-circuit evaluation**

In C and C++, `&&` and `||` do not evaluate the right operand when the left operand already determines the result. For `A && (B || C)` with `A = 0`, neither `B` nor `C` is evaluated. A strict unique-cause approach would then be hard to satisfy for some conditions. Masking MC/DC treats `B` and `C` as masked in that test, which is why tools commonly implement masking.

**Worked example: `A && (B || C)`**

This decision could correspond to a motion permission check: emergency stop healthy (`A`), position in range (`B`) or override active (`C`).

| A | B | C | Decision |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 |

A minimal MC/DC set with $n+1 = 4$ tests is:

| Test | A | B | C | Decision | Independence role |
| --- | --- | --- | --- | --- | --- |
| T1 | 1 | 0 | 0 | 0 | Pairs with T2 for B, and with T3 for C |
| T2 | 1 | 1 | 0 | 1 | Pairs with T1 for B, and with T4 for A |
| T3 | 1 | 0 | 1 | 1 | Pairs with T1 for C |
| T4 | 0 | 1 | 0 | 0 | Pairs with T2 for A |

T4 shows the masking effect: with `A = 0`, a short-circuit evaluator never evaluates `B` and `C`, but they cannot affect the result, so the pair (T4, T2) still shows that `A` independently affects the decision.

**Example: computing independence pairs and minimal sets**

The script enumerates the truth table of $(A \land B) \lor C$, finds unique-cause independence pairs for each condition and searches for the smallest covering test set.

```python
from itertools import combinations, product

CONDS = ("A", "B", "C")

def decision(a, b, c):
    return (a and b) or c

rows = list(product([0, 1], repeat=3))          # row index k: A is the most significant bit
outcome = [int(decision(*r)) for r in rows]

def independence_pairs(cond_idx):
    pairs = []
    for i, j in combinations(range(len(rows)), 2):
        diff = [k for k in range(3) if rows[i][k] != rows[j][k]]
        if diff == [cond_idx] and outcome[i] != outcome[j]:
            pairs.append((i, j))
    return pairs

def covers(subset):
    return all(
        any(i in subset and j in subset for i, j in independence_pairs(c))
        for c in range(len(CONDS))
    )

print("Row  A B C  D")
for k, (r, d) in enumerate(zip(rows, outcome)):
    print(f"{k:>3}  {r[0]} {r[1]} {r[2]}  {d}")

print()
for c, name in enumerate(CONDS):
    print(f"{name}: {independence_pairs(c)}")

n = len(CONDS)
print(f"\nConditions n = {n}, theoretical minimum n+1 = {n + 1}")
for size in range(n + 1, len(rows) + 1):
    found = [s for s in combinations(range(len(rows)), size) if covers(set(s))]
    if found:
        print(f"Minimal MC/DC sets (size {size}): {found}")
        break
```

**Output**

```text
Row  A B C  D
  0  0 0 0  0
  1  0 0 1  1
  2  0 1 0  0
  3  0 1 1  1
  4  1 0 0  0
  5  1 0 1  1
  6  1 1 0  1
  7  1 1 1  1

A: [(2, 6)]
B: [(4, 6)]
C: [(0, 1), (2, 3), (4, 5)]

Conditions n = 3, theoretical minimum n+1 = 4
Minimal MC/DC sets (size 4): [(2, 3, 4, 6), (2, 4, 5, 6)]
```

For this decision, `A` and `B` have exactly one independence pair each, and `C` has three, so there are two minimal sets of four rows.

### Requirements in Standards

Recommendation levels and wording vary by edition. The table gives the typical structure, so quote the exact table and edition in the project's verification plan.

| Standard | Structural coverage expectation |
| --- | --- |
| DO-178C / ED-12C (airborne software) | Level A: MC/DC, decision and statement coverage. Level B: decision and statement coverage. Level C: statement coverage. Levels D and E: no structural coverage objective. Levels A to C also require data coupling and control coupling coverage analysis. Coverage must be achieved from requirements-based tests, and gaps are analysed |
| ISO 26262-6 (road vehicles) | Software unit level metrics are statement, branch and MC/DC coverage, with recommendation strength rising with ASIL. A commonly cited summary is statement coverage strongly recommended at ASIL A and B, branch coverage strongly recommended from ASIL B, and MC/DC strongly recommended at ASIL D. Software architectural level metrics include function and call coverage. [Unverified] Confirm the exact ++ and + assignments in the edition used |
| IEC 61508-3 (generic functional safety) | Structural test coverage appears among dynamic analysis and testing measures, with rigor increasing with SIL, from entry points and statements at lower SIL toward branch and MC/DC coverage at the highest SIL. [Unverified] Confirm the table entries for the edition used |
| EN 50128 and EN 50657 (rail) | Coverage metrics tied to SIL, with branch and condition coverage expected at the higher levels. Verify the table |
| IEC 62304 (medical device software) | Requires software unit verification against acceptance criteria. [Inference] Specific coverage metrics are usually set by the manufacturer's plan, with statement or branch coverage typical for higher safety classes |
| ISO 13849-1, IEC 62061, ISO 10218 | Do not prescribe a single structural coverage metric for software. [Inference] Projects usually define one in the safety plan, often borrowing from IEC 61508 |

**Typical project-level mapping (illustrative, to be defined in the verification plan)**

| Integrity level | Target metrics |
| --- | --- |
| DAL A, ASIL D, SIL 4 | Statement, branch and MC/DC at 100%, plus function and call coverage at architecture level |
| DAL B, ASIL C, SIL 3 | Statement and branch at 100%, MC/DC where required by the plan |
| DAL C, ASIL A and B, SIL 1 and 2 | Statement coverage at 100% and branch coverage where required |

A target of 100% with justified exceptions is the common pattern. Standards that accept less than 100% require a documented rationale for the remainder.

### Where and How Coverage Is Measured

**Test levels**

- **Unit level:** Isolated tests with stubs and mocks give fine control over inputs and make branch and condition coverage practical.
- **Integration and system level:** Hardware-in-the-loop and software-in-the-loop runs add realism but make it hard to reach corner cases. Coverage can be combined across levels, provided the plan allows it and the tests are requirements-based.
- **Architecture level:** Function and call coverage check that all modules and interfaces were exercised.

**Source level versus object level**

- Most tools instrument at source level, which maps results to lines and conditions.
- The compiler may add, remove or merge branches (inlining, optimisation, jump tables, bounds checks, vectorisation). At the highest levels, DO-178C requires additional verification when source coverage is used, to show that object code not traceable to source is also verified (or measurement is done on object code).
- Measuring at low optimisation levels (typically `-O0`) reduces the mismatch but may differ from the shipped build. The plan should explain how equivalence is argued.

**Instrumentation approaches**

| Approach | Description | Considerations |
| --- | --- | --- |
| Source instrumentation | Tool inserts probes in source before compilation | Alters code size and timing, needs RAM for counters |
| Compiler instrumentation | Compiler flags add counters (for example gcov and LLVM source-based coverage) | Simple and widely available, with limits on conditions per decision in MC/DC |
| Object code instrumentation | Probes inserted into binary | Closer to the shipped binary, tool-specific |
| Hardware trace | Debug trace (ETM, Nexus or similar) captured by a probe | Non-intrusive, requires trace-capable hardware and tools |
| Emulation or simulation | Instruction set simulator records execution | Needs a validated simulator and equivalence argument |

Instrumentation changes the program under test. Safety releases are normally not instrumented, so coverage is collected in a separate verification build, and the plan argues that the same source, compiler and flags (except instrumentation) were used and that the test results match the uninstrumented build.

### Toolchain Support (as of the time of writing)

| Tool or feature | Capability |
| --- | --- |
| gcov (GCC) | Line and branch coverage with `--coverage` |
| GCC 14 and later | MC/DC support through `-fcondition-coverage`, with condition results viewed using `gcov --conditions`. The implementation is described as masking MC/DC and reports a limit of 64 conditions per Boolean expression |
| Clang and LLVM 18 and later | MC/DC with `-fcoverage-mcdc` alongside `-fprofile-instr-generate -fcoverage-mapping`, viewed with `llvm-cov show --show-mcdc`. Early versions limited decisions to six conditions, and later versions made the limit configurable (default still six in some configurations) |
| Commercial toolchains | Examples include VectorCAST, LDRA, Cantata, RapiCover, Parasoft C/C++test, BullseyeCoverage and Testwell CTC++. Many offer qualification kits for specific standards |
| Model-level tools | Simulink Coverage and SCADE tooling provide decision, condition and MC/DC at model level |
| Rust | Source-based coverage via LLVM instrumentation. [Unverified] MC/DC support is toolchain and version dependent |

Compilers' MC/DC implementations differ in their definitions and limits, and public bug reports show that results from different tools on the same code can disagree. Confirm the definition, limits and qualification evidence of the specific tool and version before relying on it.

### Example: Measuring MC/DC for a Safety Check

Code under test:

```c
#include <stdbool.h>

bool motion_permitted(bool estop_ok, bool in_range, bool override_active)
{
    return estop_ok && (in_range || override_active);
}
```

Test driver using the four MC/DC vectors from the worked example:

```c
#include <assert.h>
#include <stdbool.h>

bool motion_permitted(bool, bool, bool);

int main(void)
{
    assert(motion_permitted(true,  false, false) == false); /* T1 */
    assert(motion_permitted(true,  true,  false) == true);  /* T2 */
    assert(motion_permitted(true,  false, true)  == true);  /* T3 */
    assert(motion_permitted(false, true,  false) == false); /* T4 */
    return 0;
}
```

Each test must be traceable to a requirement (for example "motion shall be inhibited when the emergency stop is not healthy"). The vectors above are chosen to satisfy MC/DC, but their purpose is to verify requirements.

**Measuring with LLVM**

```bash
clang -O0 -g -fprofile-instr-generate -fcoverage-mapping -fcoverage-mcdc \
      motion.c test_motion.c -o test_motion
LLVM_PROFILE_FILE=test_motion.profraw ./test_motion
llvm-profdata merge -sparse test_motion.profraw -o test_motion.profdata
llvm-cov show ./test_motion -instr-profile=test_motion.profdata \
      --show-mcdc --show-branches=count
llvm-cov report ./test_motion -instr-profile=test_motion.profdata
```

**Measuring with GCC 14 or later**

```bash
gcc -O0 -g --coverage -fcondition-coverage motion.c test_motion.c -o test_motion
./test_motion
gcov -b --conditions motion.c
```

The report lists, for each decision, which conditions have demonstrated independence and which test vectors are still missing. Exact output formats depend on the tool version.

### Coverage Gap Analysis

Coverage below target is not just a testing problem. DO-178C-style analysis classifies each uncovered item by cause:

```mermaid
flowchart TD
    A["Requirements-based tests executed"] --> B["Collect coverage on verification build"]
    B --> C{"Required metric at 100%?"}
    C -- "Yes" --> D["Archive evidence with baseline and tool versions"]
    C -- "No" --> E["Analyse each uncovered item"]
    E --> F{"Root cause"}
    F -- "Missing test" --> G["Add requirements-based test"]
    F -- "Missing or incorrect requirement" --> H["Update requirements, then add tests"]
    F -- "Dead code" --> I["Remove code and re-verify"]
    F -- "Deactivated or configuration-specific code" --> J["Verify per configuration and document"]
    F -- "Defensive code or unreachable by design" --> K["Fault injection test, or documented justification"]
    G --> B
    H --> B
    I --> B
    J --> D
    K --> D
```

| Cause | Typical resolution |
| --- | --- |
| Test gap | Add requirements-based tests, or extend existing ones |
| Requirements gap | Code implements behaviour not in the requirements, so add or correct the requirement, then test it |
| Dead code | Code that can never execute is a defect in the design or implementation. Remove it |
| Deactivated code | Code not used in this configuration (for example feature flags). Verify in each configuration where it is active, and show it cannot activate unintentionally in the others |
| Defensive code | Checks for impossible conditions or hardware faults. Exercise with fault injection, hardware manipulation or test hooks where feasible, otherwise justify with analysis |
| Compiler-introduced structure | Branches that exist only in object code (bounds checks, inlined library code). Handle through object code analysis or equivalence arguments |
| Third-party or library code | Verify to the same level, or isolate and treat by qualification, depending on the plan |

**Justification records**

Each accepted gap needs a record: location, cause, why no test is feasible or necessary, risk assessment, reviewer and approval. Reviewers should be independent of the author.

### Design for Testability and Coverage

- **Keep decisions small.** Limit the number of conditions per decision. Large Boolean expressions raise the test count and may exceed tool limits. Split complex logic into well-named steps while keeping the semantics clear.
- **Define what counts as a decision.** Many tools and authorities treat Boolean expressions in assignments, return statements, function arguments and ternary operators as decisions. State the interpretation in the plan.
- **Avoid coupled conditions where possible.** Conditions that depend on the same variable complicate unique-cause MC/DC.
- **Minimise macros with hidden branches.** Coverage tools report expanded macros differently. Prefer inline functions.
- **Handle `switch` statements explicitly.** Cover each case, a `default` branch and any fall-through behaviour.
- **Isolate hardware access.** A hardware abstraction layer with test doubles makes branches reachable on the host.
- **Make defensive code testable.** Provide fault injection points that exist only in the verification build, and show that they do not change the shipped behaviour.
- **Control build configurations.** Assertions that are compiled out in release builds change which code exists. Measure the configuration that ships, or show equivalence.
- **Account for generated code.** Auto-generated message serialisation or model-generated code needs a stance: measure it, exclude it with justification, or verify the generator.

### Gating Coverage in CI

The script below checks module-level results against a project policy. The numbers stand in for values extracted from a coverage report, and a real pipeline would parse the tool's export format, whose field names vary by version.

```python
import sys

POLICY = {                      # project policy from the verification plan
    "statement": 100.0,
    "branch": 100.0,
    "mcdc": 100.0,
}

MODULES = {                     # illustrative values from a coverage report
    "motion.c": {"statement": 100.0, "branch": 100.0, "mcdc": 100.0},
    "limits.c": {"statement": 100.0, "branch": 92.9,  "mcdc": 75.0},
    "estop.c":  {"statement": 96.2,  "branch": 100.0, "mcdc": 100.0},
}

failures = 0
for mod, vals in MODULES.items():
    gaps = [(m, vals[m], t) for m, t in POLICY.items() if vals[m] < t]
    if not gaps:
        print(f"PASS  {mod}")
    for m, v, t in gaps:
        print(f"FAIL  {mod}: {m} {v:.1f}% < {t:.1f}%")
        failures += 1

print(f"Result: {failures} gaps need tests, justification or rework")
sys.exit(1 if failures else 0)
```

**Output**

```text
PASS  motion.c
FAIL  limits.c: branch 92.9% < 100.0%
FAIL  limits.c: mcdc 75.0% < 100.0%
FAIL  estop.c: statement 96.2% < 100.0%
Result: 3 gaps need tests, justification or rework
```

A fuller gate also checks that each remaining gap has an approved justification record, that the tool version and configuration match the approved baseline, and that coverage was produced from the baseline commit under review.

### Embedded and Robotics Considerations

- **On-target limits.** Counters and trace buffers consume RAM, flash and CPU time. Typical approaches are host-based software-in-the-loop runs for most coverage, plus on-target runs with hardware trace or a reduced instrumentation set for target-specific code.
- **Interrupt and real-time code.** Coverage of interrupt handlers needs deterministic triggers. Coverage does not capture timing or interleaving defects, so it is complemented by timing analysis and concurrency review.
- **Model-based development.** Model coverage (decision, condition, MC/DC) is not automatically equivalent to code coverage. Generated code may contain branches that have no model counterpart, so many projects measure both and analyse the differences.
- **ROS 2 and non-safety code.** Standard C++ unit test and coverage tooling (for example GoogleTest with gcov or LLVM coverage) works for non-safety nodes. Keep the policy for non-safety code proportionate and separate from the safety partition's targets.
- **Safety-critical partitions.** Apply the full policy to the code that implements safety functions, and to any code in the same partition, since lower-integrity code sharing the partition takes on the same requirements.

### Qualification of Coverage Tools

A coverage tool can fail to report a gap (for example by miscounting a condition) and so hide untested code. Standards therefore treat it as a verification tool:

- **DO-178C and DO-330:** [Unverified] Coverage tools are generally verification tools needing qualification at a low tool qualification level, with details depending on the criteria and the software level. Check the current rules.
- **ISO 26262-8:** The tool confidence level follows from tool impact and tool error detection. A coverage tool whose misreport could go unnoticed typically ends up requiring qualification measures.
- **IEC 61508-3:** Such tools are generally classed T2 (they can fail to reveal an error).

Common measures include a vendor qualification kit, validation against test programs with known coverage outcomes (including edge cases such as short-circuit operators, `switch`, loops and macros), comparison of two independent tools, and manual review of a sample of reported results.

### Common Pitfalls

- **Treating coverage as the goal.** Tests written only to raise the number execute code without checking behaviour. Coverage must come from requirements-based tests with meaningful assertions.
- **Assuming 100% means correct.** Coverage says nothing about missing requirements, wrong requirements, timing or data-dependent faults.
- **Mixing definitions.** Tools and standards differ on what a decision is, whether masking is allowed and how short-circuit operators count. Define these in the plan.
- **Exceeding tool limits silently.** Decisions with more conditions than the tool supports may be skipped with only a warning, which makes the reported percentage misleading.
- **Measuring a different build.** Different compiler options, optimisation levels or preprocessor definitions produce a different structure from the shipped code.
- **Ignoring compiler effects at high integrity levels.** Source coverage may miss object-level branches.
- **Merging coverage from non-comparable runs.** Coverage from different code versions or configurations must not be merged.
- **Excluding files without records.** Exclusions need a documented reason and approval.
- **Leaving gaps undocumented.** An unexplained gap is a finding. A documented, approved justification is acceptable evidence.
- **Overlooking deactivated code.** Configuration-dependent code needs coverage in the configurations where it is active.
- **Skipping a mutation or fault-injection check.** A test suite can reach 100% coverage and still miss most seeded defects, so mutation testing or fault injection provide a useful complementary signal.

**Key Points**

- Structural coverage is a completeness measure for requirements-based testing. It reveals untested, dead, deactivated and unspecified code.
- The main criteria are statement, decision (branch), condition and MC/DC coverage, in a subsumption hierarchy where MC/DC is stronger than decision coverage, which is stronger than statement coverage.
- MC/DC requires at least $n+1$ tests for a decision with $n$ conditions, and masking MC/DC is commonly accepted for short-circuit evaluation.
- DO-178C requires MC/DC at Level A, decision coverage at Level B and statement coverage at Level C. ISO 26262 and IEC 61508 raise the expected rigor with ASIL and SIL. Quote exact table entries from the edition in use.
- Coverage is measured on a verification build, so the plan must justify its equivalence to the shipped build, including compiler effects.
- Every gap needs a classification and a resolution: add a test, fix a requirement, remove dead code, verify per configuration, or justify.
- GCC 14 and Clang 18 added MC/DC support, with differing definitions and condition limits, so confirm tool semantics and qualification before relying on them.
- Coverage complements, and does not replace, requirements coverage, static analysis, reviews, fault injection and system-level safety analysis.

**Sources Consulted**

- LLVM and Clang documentation: Source-based Code Coverage, including MC/DC instrumentation and condition limits
- GCC 14 condition coverage (MC/DC) patch series and the paper describing masking MC/DC support in GCC 14
- GCC and LLVM community discussions comparing MC/DC results between compilers
- Linux kernel gcov documentation patches describing GCC MC/DC limits

### Next Steps

**Related Topics**

- Requirements-based testing and traceability from requirements to tests
- Test case design: equivalence classes, boundary values and fault injection
- DO-178C verification objectives, data coupling and control coupling analysis
- Object code verification and compiler effects on coverage
- Tool qualification for verification tools (DO-330, ISO 26262-8, IEC 61508)
- Static analysis for safety compliance and its relation to coverage
- Mutation testing as a test-suite quality check
- Hardware trace-based on-target coverage
- Model coverage and generated code verification
- Hardware-in-the-loop testing for safety functions
- Software unit and integration verification planning
- Safety case construction with Goal Structuring Notation