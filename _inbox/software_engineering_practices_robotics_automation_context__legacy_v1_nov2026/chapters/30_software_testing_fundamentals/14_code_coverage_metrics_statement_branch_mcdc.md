## Code Coverage Metrics (Statement, Branch, MC/DC)


**Code coverage** measures which parts of a program's structure were executed while a test suite ran. Each coverage *criterion* defines a different notion of "part": a statement, a branch outcome, a condition outcome, or a pattern of condition changes that proves each condition independently affects a decision. **Statement coverage**, **branch (decision) coverage**, and **Modified Condition/Decision Coverage (MC/DC)** form a progression of increasing rigor. In robotics and automation, safety logic often consists of compound Boolean expressions such as "motion is permitted only if the emergency stop is released and either the scanner is clear or a supervised override is active." Weak criteria can report 100% on such logic while leaving the dangerous combinations untested. Coverage is evidence about the *test suite*, not about the correctness of the software: it shows what was exercised, not what was verified.

### Definitions and Terminology

- **Statement**: an executable unit of source code, such as an assignment, call, or return. Tools differ in whether they count lines or statements.
- **Basic block**: a straight-line sequence of instructions with one entry and one exit.
- **Control flow graph (CFG)**: a directed graph whose nodes are basic blocks and whose edges are possible control transfers.
- **Decision**: a Boolean expression that controls a branch (the expression of an `if`, `while`, `for` exit test, or ternary).
- **Condition**: an atomic Boolean sub-expression with no Boolean operators inside it (for example `scanner_clear`). A decision with $n$ conditions is combined with `and`, `or`, and `not`.
- **Branch outcome**: one of the possible results of a decision (true or false). Multi-way constructs such as `switch` have one outcome per case.
- **Coverage item**: the thing a criterion counts, such as a statement, a branch outcome, or a condition outcome.
- **Coverage percentage**: covered items divided by total items.
- **Test vector**: one assignment of values to all conditions of a decision, with the resulting decision outcome.
- **Independence pair**: for a condition $c$, two test vectors that differ in $c$ and produce different decision outcomes, with the other conditions arranged so that $c$ alone is responsible for the change.
- **Short-circuit evaluation**: the language rule that evaluation stops once the result is known (`False and X` never evaluates `X`). Python, C, and C++ short-circuit `and`/`or` (`&&`/`||`).
- **Structural (white-box) coverage**: coverage defined by the code's structure. It is distinct from *requirements coverage*, which measures how much of the specification the tests exercise.
- **Subsumption**: criterion X subsumes criterion Y if every test set satisfying X also satisfies Y.
- **Dead code / unreachable code**: code that no input can execute. It makes 100% coverage impossible and usually indicates a defect or redundancy.
- **Instrumentation**: code inserted by a compiler or tool to record execution, either at source, intermediate representation, or object level.
- **Mutation testing**: a technique that makes small deliberate changes to the code and checks whether the tests fail. It measures fault-detection strength rather than execution.

### Why Coverage Matters in Robotics and Automation

- **Safety logic is Boolean-heavy.** Interlocks, permissives, mode selection, and fault-handling conditions combine many signals, and the *combination* matters.
- **Rare paths are the dangerous ones.** Sensor dropout, communication timeout, and fault states are exactly the branches that normal operation never reaches.
- **Hardware testing is slow and limited.** Structural coverage shows which branches simulation and unit tests never exercised, directing scarce effort to the gaps.
- **Regulation and standards.** Safety standards in aviation, automotive, rail, and industrial domains set structural coverage expectations that scale with criticality (see the standards section).
- **Dead code detection.** Unreachable code in a controller is a maintenance and certification liability.

### Running Example: A Motion Permissive

All criteria in this reference are illustrated on one function: a velocity command gate. Motion is allowed only when the emergency stop is released **and** either the safety scanner reports a clear zone **or** a supervised override is active.

Let the three conditions be:

| Symbol | Condition |
| --- | --- |
| A | `estop_released` |
| B | `scanner_clear` |
| C | `override_active` |

The decision is $A \land (B \lor C)$.

```python
# robot_core/motion.py
MAX_SPEED = 1.5


def command_velocity(requested, estop_released, scanner_clear, override_active):
    cmd = 0.0
    if estop_released and (scanner_clear or override_active):
        cmd = min(requested, MAX_SPEED)
    return cmd
```

The same logic in C++:

```cpp
// motion.hpp
#pragma once
#include <algorithm>

constexpr double kMaxSpeed = 1.5;

inline double command_velocity(double requested, bool estop_released,
                               bool scanner_clear, bool override_active) {
  double cmd = 0.0;
  if (estop_released && (scanner_clear || override_active)) {
    cmd = std::min(requested, kMaxSpeed);
  }
  return cmd;
}
```

#### Control Flow Graph

```mermaid
flowchart TD
    S1["S1: cmd = 0.0"] --> D1{"Decision: A and (B or C)"}
    D1 -->|"true"| S2["S2: cmd = min(requested, MAX_SPEED)"]
    D1 -->|"false"| S3["S3: return cmd"]
    S2 --> S3
```

#### Full Truth Table

| Row | A | B | C | A and (B or C) |
| --- | --- | --- | --- | --- |
| 1 | F | F | F | F |
| 2 | F | F | T | F |
| 3 | F | T | F | F |
| 4 | F | T | T | F |
| 5 | T | F | F | F |
| 6 | T | F | T | T |
| 7 | T | T | F | T |
| 8 | T | T | T | T |

**Key Points**

- The function has 4 executable lines inside the body, two outcomes for its single decision, and three conditions.
- Exhaustive testing of the decision needs $2^3 = 8$ vectors. The criteria below demand far fewer.
- The example contains no defect. A realistic defect is introduced in the comparison section to show how criteria differ in what they detect.

### Statement Coverage

#### Definition

Statement coverage (also *line coverage* or *C0 coverage*) requires that every executable statement runs at least once.

$$C_{stmt} = \frac{N_{executed}}{N_{total}} \times 100\%$$

#### Worked Example

One test, with all three conditions true and a requested speed of 1.0, executes every statement:

| Statement | Executed? |
| --- | --- |
| `cmd = 0.0` | Yes |
| `if ...` (evaluation) | Yes |
| `cmd = min(requested, MAX_SPEED)` | Yes |
| `return cmd` | Yes |

Statement coverage is 100% after a **single** test. The false outcome of the decision was never taken, and nothing about conditions B or C was verified. Statement coverage cannot distinguish "the guard works" from "the guard is always true."

#### Characteristics

| Property | Detail |
| --- | --- |
| Strength | Cheap, easy to measure, finds completely unexecuted code |
| Weakness | Ignores the *outcomes* of decisions; an `if` without `else` is satisfied by the true outcome alone |
| Blind spots | Missing `else` handling, loop never skipped, short-circuited conditions, wrong operators |
| Typical use | Baseline hygiene metric; minimum bar for low-criticality code |

**Key Points**

- 100% statement coverage means every statement ran, not that every decision was tested in both directions.
- Statement coverage depends on how code is formatted if the tool counts physical lines. Prefer a tool that counts statements or basic blocks.

### Branch (Decision) Coverage

#### Definition

Branch coverage requires that every branch outcome is taken at least once. For a two-way decision, both the true and the false outcome must occur. *Decision coverage* is the closely related criterion defined on Boolean decisions; for ordinary `if`/`while` code the two are effectively the same, and the terms are often used interchangeably. Be aware that some tools count branches at the object-code level, where short-circuit operators create additional branches.

$$C_{branch} = \frac{B_{taken}}{B_{total}} \times 100\%$$

where $B_{total}$ is the number of branch outcomes (2 per two-way decision).

#### Worked Example

Two tests achieve 100% branch coverage of the running example:

| Test | A | B | C | Outcome |
| --- | --- | --- | --- | --- |
| T-a | T | T | T | true |
| T-b | F | F | F | false |

Both outcomes occur, so branch coverage is 100%. Condition B and condition C were each only observed with one value in the sense of their effect (B was never the deciding factor, and C was never *needed*). The decision's internal structure remains untested.

#### Relationship to Statement Coverage

Branch coverage subsumes statement coverage in the usual formal sense: if every branch outcome is taken, every statement reachable through those branches executes. Caveats include unreachable code, exception handlers, and statements that execute only through non-branching mechanisms.

#### Cyclomatic Complexity Link

For a CFG with $E$ edges, $N$ nodes, and $P$ connected components, McCabe's cyclomatic complexity is:

$$V(G) = E - N + 2P$$

For a function with $D$ binary decision points, $V(G) = D + 1$ (when each decision is counted once, not per condition). The value is the number of linearly independent paths and an upper-bound-style guide for the number of tests needed for basis path testing. For the running example, $V(G) = 2$, so two tests suffice for branch coverage, consistent with the table above. Counting conventions differ on whether compound conditions add to $D$.

#### Characteristics

| Property | Detail |
| --- | --- |
| Strength | Forces both outcomes of every decision; catches missing `else` handling |
| Weakness | Treats a compound decision as a single unit; conditions can be wrong without detection |
| Typical use | Common default target for production code; frequently demanded for higher-integrity software |

### Condition Coverage and Related Criteria

Between branch coverage and MC/DC sit several criteria that explain *why* MC/DC was defined.

#### Condition Coverage

Every condition takes both true and false at least once.

$$C_{cond} = \frac{O_{exercised}}{2n}$$

where $n$ is the number of conditions and $O_{exercised}$ is the count of distinct condition outcomes observed.

Condition coverage alone does **not** guarantee decision coverage. For the decision $A \land B$, the tests $(A{=}T, B{=}F)$ and $(A{=}F, B{=}T)$ give every condition both values, yet the decision is false in both tests.

#### Condition/Decision Coverage (C/DC)

Both condition coverage and decision coverage hold. The two-test set $(T,T,T)$ and $(F,F,F)$ satisfies C/DC for the running example, but it never shows that B or C individually influences the result.

#### Multiple Condition Coverage (MCC)

Every combination of condition values is exercised: $2^n$ test vectors for $n$ independent conditions. For the running example that is 8. It is complete but grows exponentially.

| $n$ conditions | MCC vectors $2^n$ |
| --- | --- |
| 3 | 8 |
| 5 | 32 |
| 10 | 1,024 |
| 20 | 1,048,576 |

#### Why Not Always Use MCC?

Exhaustive combinations are impractical for realistic decisions, and many combinations are infeasible (coupled conditions) or redundant. MC/DC was designed to retain most of MCC's fault-detection power with a number of tests that grows linearly.

### Modified Condition/Decision Coverage (MC/DC)

#### Definition

MC/DC requires that:

1. Every decision takes each possible outcome at least once.
2. Every condition takes each possible outcome at least once.
3. Every condition has been shown to **independently affect the decision's outcome**: there is a pair of tests in which only that condition changes (in the sense defined below) and the decision outcome changes.

MC/DC originated in avionics practice (Chilenski and Miller, 1994) and is defined for aviation software in the DO-178 family of standards.

#### Independence Pairs for the Running Example

For $A \land (B \lor C)$, the independence pairs come directly from the truth table:

| Condition | Independence pairs (rows) | Explanation |
| --- | --- | --- |
| A | (2, 6), (3, 7), (4, 8) | A changes, B and C fixed with $B \lor C$ true, outcome flips F to T |
| B | (5, 7) | B changes with A true and C false, outcome flips F to T |
| C | (5, 6) | C changes with A true and B false, outcome flips F to T |

For B and C there is exactly one pair each, because the pair only works when A is true and the *other* of B or C is false. For A there are three alternative pairs.

#### A Minimal MC/DC Test Set

Choose rows 2, 5, 6, and 7:

| Test | A | B | C | Outcome | Used for |
| --- | --- | --- | --- | --- | --- |
| T1 (row 2) | F | F | T | F | A with T3 |
| T2 (row 5) | T | F | F | F | B with T4, C with T3 |
| T3 (row 6) | T | F | T | T | A with T1, C with T2 |
| T4 (row 7) | T | T | F | T | B with T2 |

That is $n + 1 = 4$ tests instead of 8. Check the criteria:

- **Decision outcomes**: false (T1, T2), true (T3, T4). Covered.
- **Condition outcomes**: A is false (T1) and true (others); B is true (T4) and false (others); C is true (T1, T3) and false (T2, T4). Covered.
- **Independence**: A via (T1, T3), B via (T2, T4), C via (T2, T3). Covered.

#### Test Count Bounds

For a decision with $n$ conditions, achieving MC/DC requires at least $n + 1$ tests and, with unique-cause independence, at most $2n$ tests (one pair per condition):

$$n + 1 \le N_{\text{MC/DC}} \le 2n$$

| $n$ | Exhaustive $2^n$ | MC/DC minimum $n+1$ | MC/DC upper bound $2n$ |
| --- | --- | --- | --- |
| 2 | 4 | 3 | 4 |
| 3 | 8 | 4 | 6 |
| 4 | 16 | 5 | 8 |
| 6 | 64 | 7 | 12 |
| 10 | 1,024 | 11 | 20 |

The minimum $n+1$ is achievable for many but not all decisions. Decisions with repeated or coupled conditions may need more.

#### Variants of MC/DC

| Variant | Rule for the "other conditions" in an independence pair | Notes |
| --- | --- | --- |
| **Unique-cause** | All other conditions have identical values in both vectors | Strictest; may be impossible when conditions are coupled |
| **Unique-cause + masking** | Unique-cause where possible, masking allowed for coupled conditions | Commonly used to handle repeated conditions |
| **Masking** | Other conditions may differ if their change cannot affect the outcome (they are *masked*) | Most flexible; natural fit with short-circuit evaluation |

A **masking** example on $A \land B$: the pair $(A{=}T, B{=}T) \to T$ and $(A{=}F, B{=}F) \to F$ shows A's independence under masking, because with $A = F$ the value of B cannot influence an `and`. Under unique-cause this pair is not acceptable, since B also changed.

Authoritative definitions and accepted interpretations come from the applicable standard and certification guidance, so projects usually record which variant they use.

#### Short-Circuit Evaluation

In `A and (B or C)`, if A is false, B and C are never evaluated. Consequently:

- A test vector like $(F, F, T)$ is effectively recorded as $(F, -, -)$, where `-` means "not evaluated."
- Masking MC/DC aligns naturally with this: the unevaluated conditions are masked by definition.
- Tools instrumenting at the source or IR level (Clang) can record which conditions were actually evaluated per run. Object-code-level analysis sees extra branches introduced by short-circuit code generation.

#### Coupled and Repeated Conditions

In `(A and B) or (A and C)`, condition A appears twice. Changing "A" in one position while holding the other copy fixed is impossible, since they are the same variable, so unique-cause independence for A cannot be shown. Masking MC/DC or an algebraic simplification (here, `A and (B or C)`) is needed. Simplifying such expressions often improves both testability and readability.

#### Source vs. Object Code

Compilers may transform Boolean logic (reordering, inlining, constant folding, branch-free code), so source-level MC/DC does not guarantee equivalent coverage at the machine level. Aviation certification practice includes additional analysis of object code that does not trace to source-level structures at the highest software level. [Inference] Teams targeting certification typically disable or constrain optimizations that obscure the mapping, and use qualified tools. Consult the applicable guidance for specifics.

### Subsumption Hierarchy

```mermaid
flowchart TD
    MCC["Multiple Condition Coverage: 2^n vectors"] --> MCDC["MC/DC: n+1 to 2n vectors"]
    MCDC --> CDC["Condition/Decision Coverage"]
    CDC --> DEC["Decision (Branch) Coverage"]
    CDC --> COND["Condition Coverage"]
    DEC --> STMT["Statement Coverage"]
```

An arrow means "subsumes": a test set satisfying the upper criterion also satisfies the lower one. Condition coverage by itself does not subsume decision coverage, which is why C/DC combines the two.

| Criterion | Items to cover | Tests for the running example (minimum) | Detects untested individual conditions? |
| --- | --- | --- | --- |
| Statement | Each statement | 1 | No |
| Branch / Decision | Each decision outcome | 2 | No |
| Condition | Each condition outcome | 2 | No (not necessarily decision outcomes) |
| Condition/Decision | Both of the above | 2 | No |
| MC/DC | Plus independent effect of each condition | 4 | Yes |
| Multiple Condition | All combinations | 8 | Yes (exhaustively) |

### Test Count Growth Compared

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="Tests needed for exhaustive versus MC/DC coverage as the number of conditions grows">
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Tests Needed: Exhaustive vs MC/DC (svg_diagram)</text>
<line x1="50" y1="310" x2="610" y2="310" stroke="#444444" stroke-width="2" />
<rect x="70" y="294" width="32" height="16" fill="#1f6feb" />
<rect x="106" y="298" width="32" height="12" fill="#d9730d" />
<text x="86" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">4</text>
<text x="122" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">3</text>
<text x="104" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">n = 2</text>
<rect x="180" y="278" width="32" height="32" fill="#1f6feb" />
<rect x="216" y="294" width="32" height="16" fill="#d9730d" />
<text x="196" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">8</text>
<text x="232" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">4</text>
<text x="214" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">n = 3</text>
<rect x="290" y="246" width="32" height="64" fill="#1f6feb" />
<rect x="326" y="290" width="32" height="20" fill="#d9730d" />
<text x="306" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">16</text>
<text x="342" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">5</text>
<text x="324" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">n = 4</text>
<rect x="400" y="182" width="32" height="128" fill="#1f6feb" />
<rect x="436" y="286" width="32" height="24" fill="#d9730d" />
<text x="416" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">32</text>
<text x="452" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">6</text>
<text x="434" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">n = 5</text>
<rect x="510" y="54" width="32" height="256" fill="#1f6feb" />
<rect x="546" y="282" width="32" height="28" fill="#d9730d" />
<text x="526" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">64</text>
<text x="562" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">7</text>
<text x="544" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">n = 6</text>
<rect x="70" y="50" width="14" height="14" fill="#1f6feb" />
<text x="92" y="62" font-family="Arial, sans-serif" font-size="12" fill="#222222">Exhaustive (2^n)</text>
<rect x="70" y="72" width="14" height="14" fill="#d9730d" />
<text x="92" y="84" font-family="Arial, sans-serif" font-size="12" fill="#222222">MC/DC minimum (n + 1)</text>
<text x="320" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Number of conditions in one decision</text>
</svg>

### Which Criteria Catch a Realistic Defect?

Consider a plausible maintenance mistake: a developer rewrites the guard and drops the parentheses.

```python
# Correct:   if estop_released and (scanner_clear or override_active):
# Defective: if estop_released and scanner_clear or override_active:
```

Because `and` binds tighter than `or`, the defective expression means $(A \land B) \lor C$. **The override now bypasses the emergency stop**, a serious safety defect.

Compare the correct and defective outcomes on every row:

| Row | A | B | C | Correct $A \land (B \lor C)$ | Defective $(A \land B) \lor C$ | Differ? |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | F | F | F | F | F |  |
| 2 | F | F | T | F | **T** | Yes |
| 3 | F | T | F | F | F |  |
| 4 | F | T | T | F | **T** | Yes |
| 5 | T | F | F | F | F |  |
| 6 | T | F | T | T | T |  |
| 7 | T | T | F | T | T |  |
| 8 | T | T | T | T | T |  |

The two versions differ only on rows 2 and 4, where the emergency stop is engaged and the override is active.

| Test strategy | Example test set (rows) | Detects the defect? |
| --- | --- | --- |
| Statement coverage | {7} | No |
| Branch coverage | {1, 8} or {7, 1} | No |
| Condition/Decision coverage | {1, 8} | No |
| MC/DC (this set) | {2, 5, 6, 7} | **Yes** (row 2) |
| MC/DC (another valid set) | {3, 5, 6, 7} | **No** |
| Multiple condition coverage | {1, ..., 8} | Yes |

The table makes two points:

1. Statement, branch, and condition/decision coverage can all report 100% while missing this defect.
2. **MC/DC is a minimum structural criterion, not a guarantee.** Two different valid MC/DC sets give different fault detection, because the independence pair for A may be (2, 6), (3, 7), or (4, 8). Tests should be derived from *requirements* ("the override must never allow motion while the emergency stop is engaged"), with MC/DC used to check that those tests were thorough. The requirement-based test with the emergency stop engaged and the override active (row 2) catches the defect directly.

### Tests for the Running Example

#### Statement and Branch Tests

```python
# tests/test_motion_coverage_levels.py
from robot_core.motion import command_velocity


def test_moves_when_all_clear():
    # Statement coverage: 100% with this single test.
    assert command_velocity(1.0, True, True, False) == 1.0


def test_stops_when_estop_engaged():
    # Together with the test above: 100% branch coverage.
    assert command_velocity(1.0, False, False, False) == 0.0
```

#### MC/DC Tests

```python
# tests/test_motion_mcdc.py
import pytest

from robot_core.motion import command_velocity

# Columns: estop_released (A), scanner_clear (B), override_active (C), expected speed.
MCDC_VECTORS = [
    (False, False, True, 0.0),  # T1: with T3 shows A is independent
    (True, False, False, 0.0),  # T2: with T4 shows B, with T3 shows C
    (True, False, True, 1.0),   # T3
    (True, True, False, 1.0),   # T4
]


@pytest.mark.parametrize("a, b, c, expected", MCDC_VECTORS)
def test_motion_permissive_mcdc(a, b, c, expected):
    assert command_velocity(1.0, a, b, c) == expected
```

Requested speed 1.0 is below `MAX_SPEED`, so the permitted output is exactly 1.0. Comments on each vector record which independence pair it supports, which makes the test intent reviewable.

### Checking MC/DC Mechanically

Tooling for MC/DC is uneven across languages, so a small checker for the *test vectors* is useful for documentation and review. It verifies unique-cause MC/DC for a decision function given a set of vectors.

```python
# tools/mcdc_check.py
from itertools import combinations


def decision(a, b, c):
    return a and (b or c)


def independence_pairs(func, vectors, names):
    """Return, per condition, the pairs of vectors showing unique-cause independence."""
    n = len(names)
    result = {name: [] for name in names}
    for v1, v2 in combinations(vectors, 2):
        differing = [i for i in range(n) if v1[i] != v2[i]]
        if len(differing) == 1 and bool(func(*v1)) != bool(func(*v2)):
            result[names[differing[0]]].append((v1, v2))
    return result


if __name__ == "__main__":
    names = ["A", "B", "C"]
    vectors = [
        (False, False, True),
        (True, False, False),
        (True, False, True),
        (True, True, False),
    ]
    pairs = independence_pairs(decision, vectors, names)
    for name in names:
        status = "OK" if pairs[name] else "MISSING"
        print(f"{name}: {status} {pairs[name]}")
    outcomes = {bool(decision(*v)) for v in vectors}
    print("decision outcomes covered:", sorted(outcomes))
```

**Output**

```text
A: OK [((False, False, True), (True, False, True))]
B: OK [((True, False, False), (True, True, False))]
C: OK [((True, False, False), (True, False, True))]
decision outcomes covered: [False, True]
```

This checker implements the strict unique-cause form. Masking MC/DC requires analysis of which sub-expressions were evaluated, which is better done by an instrumenting compiler or a dedicated tool.

### Measuring Coverage in Python with coverage.py

```bash
pip install coverage pytest
coverage run --branch -m pytest
coverage report -m
coverage html
```

With only the single `test_moves_when_all_clear` test, the report is of the following form. Formatting and rounding vary by version.

**Output**

```text
Name                     Stmts   Miss Branch BrPart  Cover   Missing
--------------------------------------------------------------------
robot_core/motion.py         6      0      2      1    88%   6->8
--------------------------------------------------------------------
TOTAL                        6      0      2      1    88%
```

How to read it:

- `Stmts 6, Miss 0`: all statements ran, so statement coverage is 100%.
- `Branch 2, BrPart 1`: there are two branch outcomes and one decision is only *partially* covered.
- `Missing 6->8`: the jump from the `if` on line 6 to line 8 (the false outcome) never occurred.
- The combined percentage is $(6 + 1) / (6 + 2) = 87.5\%$, displayed as 88%. coverage.py combines statements and branches in one number when branch measurement is enabled, which differs from the pure branch-coverage percentage.

coverage.py measures **line-to-line transitions** (arcs). It does not see inside a compound expression, so `estop_released and (scanner_clear or override_active)` on one line counts as a single decision. To my knowledge, coverage.py does not report condition coverage or MC/DC. [Inference] For Python code that needs condition-level evidence, test vectors can be documented and checked with a script like the one above, or analyzed with a separate tool.

A useful configuration:

```toml
# pyproject.toml
[tool.coverage.run]
branch = true
source = ["robot_core"]
omit = ["*/tests/*", "*/generated/*"]

[tool.coverage.report]
show_missing = true
fail_under = 85
exclude_also = [
    "if __name__ == .__main__.:",
    "raise NotImplementedError",
]
```

Option names vary slightly across coverage.py versions, so check the documentation of the installed release.

### Measuring Coverage in C++

#### GCC and gcov

```bash
g++ -std=c++17 -O0 -g --coverage test_motion.cpp -o test_motion
./test_motion
gcov -b test_motion.cpp      # -b adds branch probabilities
```

Or with `gcovr` for HTML and XML reports:

```bash
gcovr -r . --branches --html-details -o coverage.html
```

GCC's branch counts are at the object-code level, so a single `&&` or `||` expression produces several branches, and compiler optimization levels change the counts. Coverage builds should use `-O0` for predictability. Recent GCC releases (the GCC 14 series, to my knowledge) added a `-fcondition-coverage` option with matching `gcov` reporting for condition-level (MC/DC-style) results. Verify availability and exact semantics for the installed version.

#### Clang and llvm-cov (Source-Based Coverage with MC/DC)

Clang's source-based coverage maps counters to source regions, which keeps results aligned with the source text. MC/DC instrumentation was added in LLVM 18 [Inference: the exact version and limits depend on the release].

```bash
clang++ -std=c++17 -O0 -g \
  -fprofile-instr-generate -fcoverage-mapping -fcoverage-mcdc \
  test_motion.cpp -o test_motion

LLVM_PROFILE_FILE="motion.profraw" ./test_motion
llvm-profdata merge -sparse motion.profraw -o motion.profdata

llvm-cov show ./test_motion -instr-profile=motion.profdata \
  --show-branches=count --show-mcdc
llvm-cov report ./test_motion -instr-profile=motion.profdata \
  --show-branch-summary --show-mcdc-summary
```

Test driver for the example:

```cpp
// test_motion.cpp
#include <cstdio>
#include <cstdlib>
#include "motion.hpp"

static void check(double got, double want, const char* label) {
  if (got != want) {
    std::printf("FAIL %s: got %f, want %f\n", label, got, want);
    std::exit(1);
  }
}

int main() {
  check(command_velocity(1.0, false, false, true),  0.0, "T1");
  check(command_velocity(1.0, true,  false, false), 0.0, "T2");
  check(command_velocity(1.0, true,  false, true),  1.0, "T3");
  check(command_velocity(1.0, true,  true,  false), 1.0, "T4");
  std::puts("all tests passed");
  return 0;
}
```

**Output**

Illustrative only; layout, numbering, and columns vary by LLVM version.

```text
|  MC/DC Decision Region (line 7)
|
|  Number of Conditions: 3
|     Condition C1 --> (A: estop_released)
|     Condition C2 --> (B: scanner_clear)
|     Condition C3 --> (C: override_active)
|
|  Executed MC/DC Test Vectors:
|
|     C1, C2, C3    Result
|  1 { F,  -,  -  = F      }
|  2 { T,  F,  F  = F      }
|  3 { T,  F,  T  = T      }
|  4 { T,  T,  -  = T      }
|
|  C1-Pair: covered: (1,3)
|  C2-Pair: covered: (2,4)
|  C3-Pair: covered: (2,3)
|  MC/DC Coverage for Decision: 100.00%
```

The dashes show short-circuiting: in the first vector, A is false and the other conditions were never evaluated, and in the fourth, B is true so C was skipped. The pair (1, 3) establishes A's independence under the masking interpretation, since B and C are masked in vector 1. LLVM's documentation describes its approach in terms of masking MC/DC [Unverified: confirm against the documentation for your version], and decisions with many conditions may exceed a configured limit and be skipped, so check warnings in the build log.

Coverage-instrumented builds are different builds from production. Instrumentation changes timing and code size, so coverage runs say nothing about real-time behavior.

#### Coverage in a ROS 2 Workspace

A common pattern builds with coverage flags, runs the package tests, and aggregates with `lcov`:

```bash
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Debug \
  -DCMAKE_C_FLAGS="--coverage" -DCMAKE_CXX_FLAGS="--coverage"
colcon test
lcov --capture --directory build --output-file coverage.info --rc branch_coverage=1
lcov --remove coverage.info '/usr/*' '/opt/ros/*' '*/test/*' \
  --output-file coverage.filtered.info
genhtml coverage.filtered.info --output-directory coverage_html --branch-coverage
```

`lcov` option names differ between 1.x and 2.x releases, and workspace layouts differ, so verify the flags. Exclude system headers, middleware, generated message code, and test code from the report, or the numbers will be dominated by code the team does not own.

### Coverage Across Test Levels in Robotics

```mermaid
flowchart LR
    U["Unit tests: fast, high branch and MC/DC yield"] --> M["Merge coverage data"]
    I["Integration tests: nodes and message flows"] --> M
    S["Simulation scenarios: fault injection, rare modes"] --> M
    H["Hardware-in-the-loop runs"] --> M
    M --> R["Merged report: what is still unexecuted?"]
    R --> G["Add tests for gaps or justify them"]
```

| Test level | Coverage strength | Typical gaps |
| --- | --- | --- |
| Unit tests | Best for exact decision and condition vectors | Interactions between modules |
| Integration | Message-handling paths, startup and shutdown | Specific Boolean combinations |
| Simulation | Mission-level behavior, fault injection | Slow, so low volume; non-determinism |
| Hardware-in-the-loop | Real timing and I/O | Expensive, low volume, instrumentation overhead |

Practical guidance:

- Use **unit tests** to hit specific MC/DC vectors, since they let you set each condition directly.
- Use **fault injection** in simulation (sensor dropout, stale data, communication loss) to reach error branches that nominal scenarios never exercise.
- **Merge** coverage from multiple runs, since no single level covers everything.
- On embedded targets, instrumentation overhead and memory limits may be prohibitive. Alternatives include running the same logic on a host, using trace hardware for non-intrusive measurement, or using tool vendors' target-side instrumentation. [Inference] The right choice depends on the platform and certification needs.

### Coverage and Safety Standards

Several safety standards connect structural coverage to criticality levels. The table gives the general pattern; requirements differ by edition, so consult the applicable standard for exact obligations.

| Domain / Standard | Typical pattern |
| --- | --- |
| Airborne software (DO-178C) | Software level A: statement, decision, and MC/DC coverage. Level B: statement and decision coverage. Level C: statement coverage. Level D: structural coverage is not required. |
| Automotive (ISO 26262, part 6) | Statement, branch, and MC/DC coverage at the unit level, with MC/DC increasingly recommended as integrity level rises to ASIL D (recommendation strength depends on ASIL and edition) |
| Industrial functional safety (IEC 61508) | Structural coverage measures recommended by safety integrity level, with the specific metrics listed in the standard's tables |
| Railway (EN 50128) | Structural coverage requirements that scale with software integrity level |
| Medical device software (IEC 62304) | Does not prescribe specific coverage percentages; risk-based verification is expected |

Important points about how standards use coverage:

- **Coverage is analysis of requirements-based testing.** In the aviation approach, tests are derived from requirements, and structural coverage then reveals code that the requirements-based tests did not exercise. That signals missing tests, missing requirements, or dead code. Writing tests *only* to raise a number is not the intent.
- **Tool qualification** may be required if a coverage tool's output is used as certification evidence without independent review.
- **Justified exclusions** (unreachable defensive code, for example) are normally documented individually, not ignored.

[Inference] Neither a coverage percentage nor a mutation score alone satisfies a standard. The assessor and the full set of lifecycle activities determine compliance.

### Using Coverage in CI

```mermaid
flowchart TD
    A["Pull request"] --> B["Build with coverage instrumentation"]
    B --> C["Run unit and integration tests"]
    C --> D["Generate coverage report"]
    D --> E{"Coverage on changed lines meets target?"}
    E -->|no| F["Fail or warn: list uncovered changed lines"]
    E -->|yes| G{"Overall coverage dropped below baseline?"}
    G -->|yes| F
    G -->|no| H["Merge allowed"]
    H --> I["Nightly: merge simulation and HIL coverage into full report"]
```

```yaml
name: coverage

on:
  pull_request:

jobs:
  coverage:
    runs-on: ubuntu-latest
    timeout-minutes: 20
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - run: pip install -e ".[test]" coverage pytest
      - run: coverage run --branch -m pytest -q
      - run: coverage report -m --fail-under=85
      - run: coverage xml
      - uses: actions/upload-artifact@v4
        with:
          name: coverage-xml
          path: coverage.xml
```

Action versions and flags change over time, so verify the syntax in current documentation. Two policies tend to work better than a single global threshold:

- **Diff coverage**: require high coverage on the lines changed in a pull request, so new code is tested without forcing a rewrite of legacy code.
- **Ratchet**: fail only if coverage *decreases* relative to the baseline, and raise the baseline as it improves.

### Interpreting Coverage Results

| Observation | Possible meaning | Action |
| --- | --- | --- |
| Uncovered error-handling branch | Missing fault test | Add a test or fault-injection scenario |
| Uncovered code, no way to reach it | Dead or defensive code | Remove it, or document a justified exclusion |
| 100% line coverage, weak assertions | Tests execute code without verifying it | Strengthen assertions; check with mutation testing |
| Branch partially covered (`6->8`) | One outcome never taken | Add a test for the missing outcome |
| High statement, low branch coverage | Happy-path-only testing | Add negative and boundary tests |
| MC/DC gaps on a safety decision | Some condition's independent effect unproven | Add the missing independence-pair vector |
| Coverage drops after a refactor | Moved code lost its tests, or new untested paths | Inspect the diff report |

**Key Points**

- Uncovered code is *proof* of missing testing. Covered code is *not* proof of good testing.
- A coverage report is most valuable when read as a to-do list of untested behaviors.
- Assertions determine whether executed code was actually checked. Mutation testing (injecting small faults and checking that tests fail) is the standard way to assess that, and it complements structural coverage.

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| Treating a percentage as the goal | Goodhart's law: tests written to hit a number, often without assertions | Use coverage to find gaps, and review test quality |
| Assertion-free tests | Execute code and count as covered but verify nothing | Assert on outputs and side effects; run mutation testing |
| One global threshold for all code | Wrong incentives for both critical and trivial code | Risk-based targets: higher for safety logic, lower for glue code |
| Ignoring short-circuiting | Believing a condition was tested when it was never evaluated | Use tools that record evaluated conditions, or review vectors |
| Compound conditions in one expression | Hard to test, review, and measure | Split into named Boolean variables or small functions |
| Repeated or coupled conditions | Unique-cause MC/DC is impossible | Simplify the expression, or use masking MC/DC |
| Choosing an arbitrary valid MC/DC set | May miss defects that a different valid set would catch | Derive tests from requirements, then check MC/DC |
| Measuring with optimizations on | Counts and mapping become unreliable | Use unoptimized coverage builds |
| Counting generated or third-party code | Distorted percentages | Exclude it from the report scope |
| Blanket exclusion comments (`# pragma: no cover`) | Hide real gaps | Require a justification for each exclusion |
| Confusing line and statement coverage | Multi-statement lines or multi-line statements skew results | Know what the tool counts |
| Assuming coverage reflects timing coverage | Control loops fail from deadlines and jitter, not just logic | Add timing, load, and hardware tests |
| Coverage only from unit tests | Misses integration-level paths | Merge coverage across test levels |
| Instrumentation altering behavior | Coverage builds on target can change timing | Separate functional coverage runs from timing tests |
| Equating MC/DC with correctness | MC/DC shows condition independence, not that the logic matches the specification | Pair it with requirements-based testing and review |

### Benefits and Limitations

#### Benefits

- Reveals code that no test executes, including rarely used fault-handling paths.
- Gives an objective, automatable measure that can be tracked over time.
- Statement and branch coverage are cheap and widely supported.
- MC/DC provides strong evidence about Boolean logic using a number of tests that grows linearly with the number of conditions.
- Identifies dead code and over-complicated conditions.
- Supports certification arguments when combined with requirements-based testing.

#### Limitations

- Coverage measures *execution*, not *verification*: tests can reach code without checking results.
- It cannot detect missing functionality, wrong requirements, or faults of omission.
- It says nothing about timing, concurrency, numerical accuracy, hardware behavior, or physical effects.
- Different tools count differently, so percentages are not comparable across tools.
- MC/DC tooling is limited for many languages and has restrictions (condition count limits, optimization sensitivity).
- Source-level MC/DC does not guarantee object-code-level MC/DC.
- 100% coverage is often impractical because of unreachable code and platform-specific branches.
- Instrumentation overhead can be significant on resource-constrained targets.

### Best Practices Summary

- Use **statement** coverage as a baseline hygiene check and **branch** coverage as the default target for production logic.
- Apply **MC/DC** to safety-relevant and interlock decisions, and record which MC/DC variant is used.
- Derive tests from **requirements** first, then use coverage to find gaps. Do not write tests solely to raise numbers.
- Keep Boolean decisions **small**: name sub-expressions, avoid coupled conditions, and simplify repeated terms.
- Account for **short-circuit** evaluation when designing and reading MC/DC vectors.
- Use **unoptimized** builds for coverage measurement, and keep them separate from timing-sensitive tests.
- Combine unit, integration, **simulation with fault injection**, and hardware-level coverage, and merge the results.
- Apply **diff coverage** or a **ratchet** in CI instead of a rigid global threshold.
- Exclude generated and third-party code, and **justify** every remaining exclusion.
- Verify test strength with **mutation testing** so covered code is also checked.
- Review uncovered code regularly, and delete confirmed dead code.
- Never treat coverage as evidence of safety by itself. Combine it with hazard analysis, review, requirements-based testing, and system-level validation.

**Conclusion**

Statement, branch, and MC/DC coverage answer progressively sharper questions about a test suite: did every statement run, was every decision taken both ways, and did every condition independently influence a decision? On the running motion-permissive example, one test achieves 100% statement coverage, two achieve full branch coverage, and four, arranged as independence pairs, achieve MC/DC. Only the last level scrutinizes the individual conditions that a precedence error can silently corrupt. The same example also shows the limits of any structural criterion: different valid MC/DC sets differ in fault detection, so requirements-based test design remains the foundation, with coverage acting as the check. Used with realistic targets, merged across unit, simulation, and hardware testing, and paired with assertion-strength checks, coverage metrics give robotics teams an honest map of what their tests have and have not exercised.

**Related Topics**

- Mutation testing and assertion strength
- Requirements-based testing and traceability
- Path coverage, basis path testing, and cyclomatic complexity
- Data-flow coverage criteria (def-use coverage)
- Dead code analysis and unreachable code justification
- Tool qualification for coverage analyzers in safety certification
- Object code vs. source code structural coverage analysis
- Fault injection and robustness testing in simulation
- Diff coverage and coverage ratchets in CI
- Boolean expression simplification and testable condition design