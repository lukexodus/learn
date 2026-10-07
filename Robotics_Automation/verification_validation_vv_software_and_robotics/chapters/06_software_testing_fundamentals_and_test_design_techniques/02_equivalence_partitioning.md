## Equivalence Partitioning

### Definition and Theoretical Basis

Equivalence Partitioning (EP) is a black-box test design technique that divides an input domain (or, less commonly, an output domain) into a finite set of subsets — **equivalence classes** or **equivalence partitions** — such that the software under test (SUT) is assumed to behave uniformly across all values within a given partition. The underlying assumption, termed the **uniformity hypothesis**, holds that if one representative value from a partition reveals (or fails to reveal) a defect, every other value in that partition will produce the same result. This allows a tester to select one (or a small number of) representative values per partition rather than exhaustively testing every possible input value, achieving substantial test-case reduction while retaining meaningful behavioral coverage.

**Refresher:** *Black-box testing* derives test cases purely from specifications or observable input/output behavior, without reference to source code structure.

### Valid and Invalid Equivalence Classes

Every partitioned input variable yields at least one **valid equivalence class** (input values the specification defines as acceptable, expected to be processed normally) and typically one or more **invalid equivalence classes** (values expected to be rejected, trigger error handling, or fall outside specified behavior).

For an input variable constrained to a specification such as "integer between 1 and 100 inclusive":

| Partition | Range | Classification |
| --- | --- | --- |
| P1 | $x < 1$ | Invalid |
| P2 | $1 \le x \le 100$ | Valid |
| P3 | $x > 100$ | Invalid |

A single representative value is selected from each partition — e.g., $x = -5$ (P1), $x = 50$ (P2), $x = 150$ (P3) — yielding three test cases instead of testing all 100+ possible values.

### Partitioning Strategies

- **Range-based partitioning**: contiguous numeric ranges, as in the table above.
- **Discrete-value partitioning**: for enumerated/categorical inputs (e.g., a robot operating-mode input with values `{IDLE, MANUAL, AUTONOMOUS, FAULT}`), each discrete valid value may itself form a partition, plus one invalid partition for any value outside the enumeration.
- **Boolean partitioning**: for a Boolean input, two partitions naturally arise (`true`, `false`); an invalid partition may exist if non-Boolean values are possible at the input interface (e.g., a raw integer flag where only 0/1 are valid).
- **Set-membership partitioning**: for inputs constrained to a specified set (e.g., valid CAN bus message IDs), one partition for members of the set and one for non-members.
- **Structural/format partitioning**: for structured inputs (e.g., a configuration string), partitions may be defined by conformance to a required format versus violations of that format (wrong delimiter, missing field, malformed encoding).

### Relationship to Boundary Value Analysis

Equivalence Partitioning is frequently applied together with **Boundary Value Analysis (BVA)**, since defects statistically cluster at partition boundaries due to off-by-one errors, incorrect relational operators (`<` vs `<=`), or incorrect boundary constants. EP identifies *which* partitions exist; BVA refines test-value selection *within and at the edges of* each partition. EP alone selects an arbitrary interior value per partition (the uniformity hypothesis nominally permits any representative); combining it with BVA specifically targets the boundary values as the representative points, since these carry disproportionately higher fault-detection value than arbitrary interior points. [Inference: the degree of fault clustering at boundaries is a widely observed empirical tendency in software defect literature rather than a guaranteed property of any specific codebase.]

```mermaid
flowchart LR
    A["Input Domain"] --> B["Invalid Partition: x < 1"]
    A --> C["Valid Partition: 1 <= x <= 100"]
    A --> D["Invalid Partition: x > 100"]
    B --> E["Representative + boundary: -5, 0"]
    C --> F["Representative + boundaries: 1, 50, 100"]
    D --> G["Representative + boundary: 101, 150"]
```

### Worked Example: Robotic Joint-Angle Command Input

Consider a robotic arm joint accepting an angle command with specification: "accepts a floating-point angle in degrees, valid range $[-90.0, 90.0]$; values outside this range must be rejected with an error code; the special sentinel value $\text{NaN}$ must be rejected as an invalid-format error distinct from an out-of-range error."

| Partition | Description | Representative Value | Expected Behavior |
| --- | --- | --- | --- |
| P1 (invalid, low) | $x < -90.0$ | $-95.0$ | Reject, out-of-range error |
| P2 (valid) | $-90.0 \le x \le 90.0$ | $0.0$ | Accept, command executed |
| P3 (invalid, high) | $x > 90.0$ | $95.0$ | Reject, out-of-range error |
| P4 (invalid, format) | $x = \text{NaN}$ | $\text{NaN}$ | Reject, invalid-format error |

Note that P4 is a distinct equivalence class from P1/P3 despite all being "invalid," because the specification defines a semantically different expected system response (invalid-format error vs. out-of-range error). This illustrates a core EP design principle: **partitions are defined by distinct expected behaviors, not merely by a valid/invalid binary split.**

### Multi-Variable Equivalence Partitioning

When a function accepts multiple input variables, partitions are defined per variable, and the combinatorial question of *which combinations* of partitions to test arises. Two common strategies:

- **Weak (single-fault) equivalence class testing**: selects one test case per partition, pairing each partition of interest with default/nominal values of other variables — total test cases equal the sum of partition counts across variables (assuming independence).
- **Strong (multi-fault) equivalence class testing**: constructs the Cartesian product of all partitions across all variables, testing every combination — total test cases equal the product of partition counts, which grows combinatorially and is often infeasible beyond a small number of variables.

**Refresher:** *Combinatorial/pairwise testing* techniques (e.g., orthogonal arrays, pairwise/all-pairs test generation) are commonly applied to reduce the strong-EP combination space to a tractable subset while retaining coverage of all pairwise partition interactions, trading exhaustive combination coverage for practical test-suite size.

### Advantages and Limitations

**Key Points:**

- Substantially reduces test-case count relative to exhaustive input-value testing while retaining meaningful behavioral coverage, making it foundational to systematic (rather than ad hoc) black-box test design.
- Directly traceable to specification statements, easing requirements-based test documentation required in regulated domains (e.g., DO-178C, ISO 26262 test evidence).
- Relies entirely on the uniformity hypothesis — a false hypothesis (e.g., an off-by-one defect affecting only one specific value inside an otherwise "uniform" partition) can cause EP to miss the defect entirely unless combined with boundary value analysis.
- Partition identification quality depends directly on specification quality and tester domain judgment; an incompletely or ambiguously specified input can lead to incorrect or incomplete partitioning, silently under-testing the SUT.
- Does not account for internal implementation structure: two inputs the specification treats as equivalent may nonetheless be handled by different internal code paths (e.g., an internal lookup table with irregular entries), a risk equivalence partitioning cannot detect since it is purely specification-driven.

### Application to Robotics and Safety-Critical Systems

Equivalence Partitioning is applied extensively to validate the input-handling boundaries of robotic control interfaces, sensor-value ingestion, and command-message validation layers:

- **Sensor range validation**: partitioning raw sensor ADC readings into valid physical range, invalid-but-in-range-of-datatype, and invalid-format/corrupted partitions.
- **Command message field validation**: partitioning each field of an incoming control message (velocity command, mode-select field) according to specification-defined valid/invalid ranges, feeding directly into requirements-based test traceability matrices mandated by safety standards.
- **Configuration parameter validation at startup**: partitioning configuration file parameter values (e.g., PID gain constants) into physically plausible vs. implausible ranges to test startup validation logic that must reject unsafe configurations before a robot is armed.

### Comparative Position Among Test Design Techniques

| Technique | Basis | Primary Strength | Primary Weakness |
| --- | --- | --- | --- |
| Equivalence Partitioning | Specification-defined behavioral classes | Efficient input-space reduction | Assumes uniformity within partition |
| Boundary Value Analysis | Partition edges | High fault-detection density at boundaries | Does not address interior-partition defects |
| Decision Table Testing | Combinations of conditions/rules | Systematic multi-condition coverage | Table size grows with condition count |
| Pairwise/Combinatorial Testing | Interaction coverage across parameters | Tractable multi-variable coverage | May miss higher-order (3+ way) interactions |

**Related Topics:**

- Boundary Value Analysis: Detailed Boundary Selection Strategies
- Decision Table Testing for Multi-Condition Business Rules
- Pairwise and Orthogonal Array Combinatorial Test Design
- Requirements-Based Test Design and Traceability Matrices
- State Transition Testing for Mode-Dependent Input Validation