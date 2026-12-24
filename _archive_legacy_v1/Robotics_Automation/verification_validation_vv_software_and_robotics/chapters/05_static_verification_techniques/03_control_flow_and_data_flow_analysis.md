## Control Flow and Data Flow Analysis

### Position Relative to the Prior Static Analysis Overview

Static Code Analysis Tools and Techniques introduced control-flow and data-flow analysis at a survey level, alongside pattern-based linting, abstract interpretation, and formal verification, as two of several static analysis categories. This item goes deep specifically on these two techniques — their underlying representations, the concrete algorithms that operate on those representations, and the specific defect classes and structural metrics each produces — since both are foundational analyses that many higher-level static analysis techniques (including abstract interpretation) are built on top of, making them worth understanding at the mechanism level rather than only as named categories in a survey.

### The Control-Flow Graph as Foundation

Both control-flow and data-flow analysis operate on a shared underlying representation: the **Control-Flow Graph (CFG)**, a directed graph where nodes represent basic blocks (straight-line code sequences with no internal branching) and edges represent possible execution transitions between them (sequential flow, conditional branches, loop back-edges).

```mermaid
flowchart TD
    A["Entry"] --> B["Read sensor_value"]
    B --> C{"sensor_value valid?"}
    C -->|Yes| D["Compute control_output"]
    C -->|No| E["Set fault_flag = true"]
    D --> F["Apply control_output"]
    E --> F
    F --> G{"Loop condition"}
    G -->|Continue| B
    G -->|Exit| H["Exit"]
```

This CFG directly represents the structure a control-flow analysis operates on: node reachability, branch structure, and loop back-edges are all visible as graph properties. Every control-flow and data-flow analysis technique described below is, at its core, an algorithm that traverses or propagates information across this graph structure — understanding the CFG as the shared substrate clarifies why these two analysis categories, though targeting different defect classes, are typically implemented as closely related passes within the same static analysis tool.

### Control-Flow Analysis: Techniques and Outputs

**Key Points**

**Reachability / dead code analysis**: Traverses the CFG from the entry node, identifying any node with no path from Entry — such nodes represent code that can never execute under any input, typically arising from logic errors (a condition that can never be true), code left behind after refactoring, or defensive code guarding against a condition the surrounding logic already structurally excludes. Dead code is not merely wasted effort; in safety-critical contexts it is a specific, named concern (DO-178C explicitly requires dead-code analysis and generally requires either its removal or documented justification, since unreachable code cannot be verified as correct through any execution-based technique and its presence undermines confidence that the verified code paths represent the code's true behavior).

**Unreachable branch analysis**: A refinement of dead code detection specifically targeting conditional branches where one side can be statically proven never taken (e.g., a condition that is a compile-time constant, or a comparison that is always true/false given the value's statically-known range) — this connects directly to the structural coverage criteria from Integrity Levels and Rigor Allocation: an unreachable branch can never achieve decision coverage or MC/DC regardless of test effort, so identifying it during static analysis (rather than discovering, expensively, that a coverage target is structurally unachievable during test-phase coverage analysis) is a specific, high-value early-detection use case.

**Cyclomatic complexity**: A quantitative control-flow metric, computed as $M = E - N + 2P$ where $E$ is the number of CFG edges, $N$ is the number of nodes, and $P$ is the number of connected components (typically 1 for a single function) — equivalently, and more intuitively, one plus the number of independent decision points in the function. Cyclomatic complexity correlates with both testing effort (it provides a lower bound on the number of test cases needed to achieve full decision coverage) and, per substantial software engineering literature, with defect-proneness and maintainability risk, making it a common input to risk-based prioritization of which functions warrant the highest review and testing rigor.

$$M = E - N + 2P$$

For the CFG diagrammed above: 9 edges, 8 nodes, 1 connected component, yielding $M = 9 - 8 + 2 = 3$ — corresponding to the three independent decision points visible in the graph (the sensor-validity branch and the loop-continuation branch, plus the baseline path), and indicating a minimum of 3 test cases would be needed to achieve full decision coverage of this function.

**Infinite loop / non-termination risk analysis**: Examines loop structures for the presence of a well-defined, provably-decreasing termination condition — flagging loops where no statically-verifiable bound on iteration count exists, a particularly consequential check for real-time control software where an unbounded loop directly threatens the timing requirements discussed under Functional versus Non-Functional Requirements, since a control loop that fails to terminate within its allotted cycle time can cascade into missed deadlines for the entire real-time system.

### Data-Flow Analysis: Techniques and Outputs

Data-flow analysis tracks how variable values and their properties (defined, used, potentially null, potentially out-of-range) propagate across the CFG's edges, typically formulated as a fixed-point computation: information is propagated along CFG edges and merged at join points (where multiple control-flow paths converge) until the computed information stabilizes (reaches a fixed point) across the entire graph.

**Key Points**

**Reaching definitions analysis**: For each program point, determines which variable assignments ("definitions") may reach that point without being overwritten along some execution path — the foundational analysis underlying several higher-level defect checks, since knowing which definition of a variable is live at a given use is a prerequisite for reasoning about that use's correctness.

**Live variable analysis**: Determines, for each program point, which variables' current values may be used along some subsequent execution path before being overwritten — the complementary direction to reaching definitions (live variable analysis propagates information backward through the CFG, from uses back toward definitions, while reaching definitions propagates forward). A variable assigned a value that is never live at any subsequent point (a value computed but never used along any path) indicates either dead code or a logic error where an intended use was omitted.

**Use-before-definition (uninitialized variable) detection**: A direct application of reaching-definitions analysis — if a program point uses a variable for which no definition reaches that point along some execution path, the variable may be read before being initialized on that path, a defect class with especially severe and often silent consequences in languages without guaranteed default-zero initialization (reading whatever indeterminate value happened to occupy that memory location previously).

**Null/invalid pointer propagation analysis**: Tracks, along each CFG path, whether a pointer or reference value is known to be non-null, known to be potentially null, or unknown, propagating this property through assignments, function calls, and conditional null-checks — flagging any dereference occurring on a path where the pointer's null-safety property is not established, directly connecting to the reliability-focused defect categories discussed under Static Code Analysis Tools and Techniques.

**Taint analysis**: A specialized data-flow analysis tracking whether a value originating from an untrusted or external source (sensor input, network data, user input) propagates, without adequate validation, into a security- or safety-sensitive operation (a buffer size calculation, a privileged system call, an actuator command) — this is the data-flow analysis technique most directly underlying the SAST (Static Application Security Testing) category introduced under DevOps, DevSecOps, and Continuous V&V, and is also directly relevant to robotics safety: an unvalidated sensor value propagating into an actuator control computation is structurally the same analysis pattern as an unvalidated network input propagating into a SQL query, differing only in the sensitive-sink category being protected.

### Worked Example: Data-Flow Analysis Catching a Use-Before-Definition Defect

Consider a simplified control path corresponding to the earlier CFG's fault-handling branch:

```mermaid
flowchart TD
    A["sensor_value = read_sensor()"] --> B{"sensor_value valid?"}
    B -->|Yes| C["control_output = compute(sensor_value)"]
    B -->|No| D["fault_flag = true<br/>(control_output NOT assigned on this path)"]
    C --> E["apply(control_output)"]
    D --> E
```

**Data-flow analysis finding**: Reaching-definitions analysis propagated along both branches shows that on the `No` (invalid sensor) path, `control_output` has no reaching definition when node E (`apply(control_output)`) is reached — the variable is used at E without having been defined along that specific path, even though it *is* defined along the `Yes` path. A purely local, single-path reading of the code might miss this, since each individual branch, read in isolation, looks superficially reasonable; the defect is only visible when the analysis correctly merges information at the join point before node E and recognizes that not every incoming path guarantees the definition. This is precisely the class of defect control-flow-and-data-flow analysis is structurally well-suited to catch and human code review (per Code Reviews, Walkthroughs, and Inspections), reading sequentially, is comparatively prone to missing — since a human reader tracking the "no fault" path and the "fault" path as separate mental narratives may not naturally cross-check what value `control_output` holds at their convergence point.

**Disposition**: The fix requires either assigning a safe default to `control_output` on the fault path, or restructuring the fault path to bypass the `apply()` call entirely (e.g., branching directly to a dedicated fault-handling routine) — the correct choice depends on the requirement governing fault behavior (connecting back to the failure-mode completeness concerns raised under Requirements-Phase Verification Activities), illustrating that a data-flow-analysis finding, while precisely locating the defect mechanically, still requires requirements-grounded judgment to resolve correctly rather than an arbitrary code patch.

### Control-Flow/Data-Flow Analysis and Structural Coverage: A Direct Relationship

Control-flow and data-flow analysis have a structural relationship to the coverage criteria introduced under Integrity Levels and Rigor Allocation worth making explicit: the CFG that control-flow analysis operates on is the *same* underlying structure that structural coverage criteria (statement, branch, MC/DC) are defined against — statement coverage requires exercising every CFG node, decision/branch coverage requires exercising every CFG edge, and MC/DC requires exercising specific combinations of edges related to compound conditions within a node. This means control-flow analysis tooling frequently shares implementation infrastructure with structural coverage measurement tooling, and control-flow analysis's dead-code/unreachable-branch findings directly predict which coverage targets will prove structurally unachievable — a static analysis finding of "this branch is unreachable" is, in effect, an advance explanation for why a later coverage report will show that branch as never exercised, regardless of test suite quality.

### Robotics-Specific Applications

**Key Points**

- **Worst-Case Execution Time (WCET) analysis dependency on control-flow analysis**: The timing-verification techniques referenced under Functional versus Non-Functional Requirements for real-time control loops depend directly on control-flow analysis — WCET analysis must enumerate all possible execution paths through a function (via the CFG) and determine the longest-duration path, making accurate control-flow analysis (correctly identifying all reachable paths and correctly excluding unreachable ones, since including a spurious unreachable path would produce an overly pessimistic WCET bound) a direct prerequisite for reliable timing verification.
- **Stack usage analysis via control-flow path enumeration**: For embedded robotics targets with fixed, limited stack memory, static stack-usage analysis enumerates the CFG's call-graph paths (a generalization of intra-function control-flow analysis to the inter-function call structure) to compute worst-case stack depth, catching potential stack-overflow risk before it manifests as an intermittent, hard-to-reproduce field failure.
- **Sensor-to-actuator taint tracking**: As introduced above, taint analysis tracking sensor-input data flow into actuator-command computation is a directly applicable robotics safety technique, verifying that appropriate validation/bounds-checking logic (per the requirements-based boundary testing discussed under Requirements-Based Test Case Derivation) is actually present along every data-flow path from sensor input to actuator output, not merely along the paths a human reviewer or test designer happened to consider.

### Related Topics

- Static Code Analysis Tools and Techniques
- Integrity Levels and Rigor Allocation — Structural Coverage Criteria (MC/DC and the CFG)
- Code Reviews, Walkthroughs, and Inspections
- Functional versus Non-Functional Requirements — Timing and WCET Verification
- Requirements-Based Test Case Derivation — Boundary Value Analysis
- DevOps, DevSecOps, and Continuous V&V — SAST and Taint Analysis
- Design-Phase Verification Activities — State Machine Completeness Checking