## Symbolic Execution

### Position Relative to Prior Static Analysis Coverage

Symbolic execution occupies a distinctive position among the static verification techniques covered in this chapter: it shares data-flow and control-flow analysis's foundation in the control-flow graph (per Control Flow and Data Flow Analysis), shares abstract interpretation's goal of reasoning about program behavior across all possible inputs rather than sampled test cases (per Static Code Analysis Tools and Techniques), but employs a distinct mechanism — executing the program's logic symbolically, with unknown input variables represented as symbolic expressions rather than concrete values, and systematically exploring the resulting space of execution paths. This item treats it as a technique in its own right, since its mechanism, output (path conditions and generated test inputs rather than defect reports), and characteristic strengths/limitations differ meaningfully from every other static technique covered so far in this chapter.

### Core Mechanism

Where concrete execution runs a program with specific input values (e.g., `sensor_value = 47`), symbolic execution runs the program with symbolic placeholders (e.g., `sensor_value = α`, an unconstrained symbolic variable) and tracks, at every point in execution, the accumulated set of constraints on the symbolic variables required to reach that point — called the **path condition**.

```mermaid
flowchart TD
    A["Entry: sensor_value = α (symbolic)"] --> B{"sensor_value > 100?"}
    B -->|"Path 1: assume α > 100"| C["fault_flag = true<br/>Path condition: α > 100"]
    B -->|"Path 2: assume α <= 100"| D{"sensor_value < 0?"}
    D -->|"Path 3: assume α <= 100 AND α < 0"| E["fault_flag = true<br/>Path condition: α < 0"]
    D -->|"Path 4: assume α <= 100 AND α >= 0"| F["control_output = compute(α)<br/>Path condition: 0 <= α <= 100"]
```

At each conditional branch, symbolic execution forks: one branch proceeds assuming the condition is true (adding that constraint to the path condition), the other proceeds assuming it is false (adding the negated constraint) — systematically exploring every reachable combination of branch outcomes as a distinct symbolic path, each characterized by its own accumulated path condition, a logical formula over the symbolic input variables.

### From Path Conditions to Concrete Test Inputs

The path condition for each explored path is a satisfiability problem: a **constraint solver** (typically an SMT — Satisfiability Modulo Theories — solver) is invoked to determine whether the accumulated constraints are satisfiable, and if so, to produce a concrete satisfying assignment — a specific input value that, when concretely executed, is *guaranteed* to follow exactly that symbolic path.

For the CFG above, an SMT solver given the path condition `α > 100` might return `α = 101` as a satisfying assignment; given `0 <= α <= 100` it might return `α = 50`. This is symbolic execution's most distinctive practical output: **automatically generated, path-targeted concrete test inputs**, each guaranteed by construction to exercise a specific, distinct execution path — directly relevant to the requirements-based test derivation techniques covered under Requirements-Based Test Case Derivation, but generated through automated path exploration and constraint solving rather than through the equivalence-partitioning and boundary-value reasoning a human test designer applies manually.

### Symbolic Execution as Automated Structural Coverage Achievement

A direct practical application connects symbolic execution to the structural coverage criteria from Integrity Levels and Rigor Allocation: since symbolic execution systematically enumerates paths through the CFG, and each explored path's satisfiable condition yields a concrete input guaranteed to exercise that specific path, symbolic execution can be used to **automatically generate a test suite achieving a target structural coverage criterion** — for branch coverage, generating one input per branch-condition outcome; for a path-sensitive criterion, generating one input per distinct path condition. This is a meaningfully different approach from the manual boundary-value and equivalence-partitioning derivation covered under Requirements-Based Test Case Derivation: that technique derives test cases from the *requirement's* stated input-output behavior (a black-box approach), while symbolic-execution-based coverage generation derives test cases from the *code's* actual branch structure (a white-box approach) — the two are complementary rather than substitutable, since a symbolically-generated test suite achieving full branch coverage says nothing about whether the code's behavior is *correct* relative to requirements (a test oracle problem — symbolic execution generates inputs that reach specific paths, but determining the *expected* output for those inputs still requires a specification-derived oracle, connecting back to the black-box derivation techniques from earlier in this curriculum).

### The Path Explosion Problem

**Key Points**

Symbolic execution's central practical limitation is **path explosion**: the number of distinct execution paths through a program grows exponentially with the number of branch points, particularly for programs containing loops (where the number of paths depends on the number of loop iterations, potentially unbounded) or deeply nested conditional structure. This connects directly to the cyclomatic complexity metric from Cyclomatic Complexity and Code Metrics: a function's cyclomatic complexity provides a lower bound on the number of independent paths symbolic execution must potentially explore, and functions flagged as high-complexity by that metric are precisely the functions most likely to suffer severe path explosion during symbolic execution — the two techniques' outputs are directly, quantitatively related.

**Mitigation strategies**:

- **Bounded/depth-limited exploration**: Limiting loop-unrolling depth or overall path exploration to a fixed bound, trading completeness (some paths beyond the bound are never explored) for tractability — a common practical compromise, but one that means symbolic execution results under bounding are not a complete, exhaustive guarantee, an important caveat distinguishing bounded symbolic execution from the exhaustive claims associated with fully-explored abstract interpretation per Static Code Analysis Tools and Techniques.
- **Path merging / state merging**: Combining symbolic states from different paths that reconverge at the same program point into a single merged symbolic state (using conditional expressions to represent the different possible values), reducing the total number of distinct paths tracked at the cost of more complex individual symbolic states and correspondingly more complex constraint-solving queries.
- **Concolic execution (concrete + symbolic)**: A hybrid technique (also called dynamic symbolic execution) that combines concrete execution with symbolic tracking — running the program on a concrete input while simultaneously tracking symbolic constraints, then using the constraint solver to systematically generate a *new* concrete input that would flow down a different, previously-unexplored branch at each decision point, guiding exploration toward new paths incrementally rather than attempting exhaustive symbolic exploration from the outset. This approach, exemplified by tools in the tradition of DART/CUTE and widely used in practice (including in fuzzing-adjacent security testing contexts), often scales better in practice than pure symbolic execution specifically because concrete execution sidesteps some of the constraint-solving complexity that arises from fully symbolic state, at the cost of losing pure symbolic execution's ability to reason about a path independent of any specific starting concrete input.
- **Targeted/selective symbolic execution**: Rather than symbolically executing an entire program, restricting symbolic execution to a specific, bounded region of interest (e.g., a single high-complexity, high-criticality function identified via the complexity-metric triage discussed under Cyclomatic Complexity and Code Metrics) — directly applying the rigor-allocation principle from Integrity Levels and Rigor Allocation to determine where the computationally expensive full symbolic exploration is actually worth its cost.

### Symbolic Execution and Defect Detection

Beyond test-input generation, symbolic execution can directly detect certain defect classes by checking, at each program point, whether the current path condition combined with a defect-triggering condition (e.g., a division-by-zero condition, an array-index-out-of-bounds condition) is satisfiable — if the solver finds a satisfying assignment, that assignment is a concrete input *proven* to trigger the defect, not merely a suspected pattern match as with pattern-based static analysis from Static Code Analysis Tools and Techniques.

**Example — division-by-zero detection**: At a program point computing `result = numerator / sensor_value`, symbolic execution checks whether the current path condition is satisfiable when conjoined with `sensor_value == 0`. If the accumulated path condition up to that point does not already exclude `sensor_value == 0` (e.g., no prior validation branch has constrained `sensor_value` away from zero along this specific path), the solver returns a concrete satisfying input demonstrating the division-by-zero is reachable — providing not just a flagged concern but a concrete, reproducible witness input, a notably stronger form of evidence than a static pattern-matcher's generic "division operation detected, verify divisor cannot be zero" warning, since the symbolic-execution-generated witness can be directly executed to concretely reproduce the defect.

### Comparison with Related Static Techniques

| Aspect | Symbolic Execution | Abstract Interpretation | Structural Test Derivation (manual) |
| --- | --- | --- | --- |
| Exploration basis | Path-by-path, with precise per-path constraints | Sound over-approximation across all paths simultaneously | Requirement-driven (black-box), not code-structure-driven |
| Output | Concrete test inputs + path conditions; concrete defect witnesses | Proof of property absence/presence (or "unknown") | Test cases derived from requirement specification |
| Precision vs. scalability | High precision per-path; scalability limited by path explosion | Scalable (single pass over abstracted state); precision limited by approximation | Scalability independent of code structure; limited by requirement coverage completeness |
| Soundness/completeness posture | Can be complete for explored paths (subject to bounding); unexplored paths are simply not analyzed | Generally sound (no missed defects within its modeled property) but may over-approximate (false positives) | Neither — coverage depends entirely on requirement-derivation thoroughness, independent of code paths |
| Typical certification role | Automated test generation supporting structural coverage; targeted defect-witness generation | DO-333-recognized evidence for specific runtime-error-absence properties | Primary DO-178C requirements-based testing evidence |

### Symbolic Execution for Robotics Control Software

**Key Points**

- **State-machine path exploration**: Given robotics control software's prevalence of explicit state-machine logic (as discussed repeatedly across Design-Phase Verification Activities and Requirements-Based Test Case Derivation), symbolic execution is well-suited to systematically exploring state-transition combinations, complementing the manual state-transition test derivation technique from that earlier item by automatically discovering transition sequences a human test designer might not have manually enumerated, particularly for state machines with a larger number of states/events than the illustrative examples used earlier in this curriculum.
- **Sensor-input boundary discovery**: Symbolic execution's constraint-solving approach can automatically discover boundary values relevant to a function's actual implemented logic (as opposed to the requirement-stated boundaries used in manual boundary value analysis per Requirements-Based Test Case Derivation) — useful specifically for catching implementation-introduced boundaries that do not correspond to any stated requirement boundary (e.g., an off-by-one comparison operator error that shifts the code's actual behavioral boundary away from the requirement's intended boundary, precisely the class of defect the original IV&V worked example illustrated).
- **Path-explosion risk in real-time control loops**: Robotics control functions with many independent fault-condition checks and state-dependent branches (exactly the functions flagged as high-complexity under Cyclomatic Complexity and Code Metrics) are simultaneously the functions most valuable to symbolically analyze (given their safety relevance) and the functions most likely to suffer severe path explosion — making the bounding and targeted-exploration mitigation strategies discussed above particularly practically relevant for this domain rather than a purely theoretical concern.

### Example: Symbolic Execution Discovering an Unanticipated Path

**Scenario**: Symbolic execution applied to the corrected `compute_joint_trajectory()` function from the static-analysis example in Static Code Analysis Tools and Techniques, following the addition of the defensive bounds check.

**Exploration finding**: Symbolic execution, exploring all reachable paths through the now-defended function, generates a path condition corresponding to the newly-added bounds-check's failure branch — and the solver-generated concrete witness input for this path is a `joint_count` value the defensive check correctly rejects, confirming the defensive code is reachable and behaves as intended under the previously-flagged (architecturally assumed impossible, but not structurally prevented) condition.

**Value beyond the original static analysis finding**: Where the original abstract-interpretation-based finding flagged the theoretical possibility of an out-of-bounds access, symbolic execution's concrete witness input provides a directly executable test case exercising the newly-added defensive path — closing the loop from "static analyzer flagged a theoretical concern" through "defensive code added" to "concrete, automatically-generated test evidence confirms the defensive code correctly handles the flagged condition," illustrating how symbolic execution's concrete-test-generation output complements, rather than duplicates, the proof-oriented abstract interpretation technique covered earlier in this chapter.

### Related Topics

- Control Flow and Data Flow Analysis — Control-Flow Graph Foundations
- Static Code Analysis Tools and Techniques — Abstract Interpretation Comparison
- Cyclomatic Complexity and Code Metrics — Path Explosion Relationship
- Requirements-Based Test Case Derivation — Black-Box vs. White-Box Test Generation
- Integrity Levels and Rigor Allocation — Structural Coverage via Automated Generation
- Design-Phase Verification Activities — State Machine Path Exploration
- Formal and Semi-Formal Requirements Notations — Constraint Solving and SMT