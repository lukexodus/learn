## Decision Table and Cause-Effect Testing

### Definition and Purpose

Decision Table Testing and Cause-Effect Testing are black-box test design techniques for systematically deriving test cases from software logic governed by multiple interacting conditions (causes) that determine one or more resulting actions (effects). They are the primary structured techniques for validating business-rule-like logic — combinations of Boolean or discrete conditions where the correct action depends on the specific combination of conditions holding simultaneously, rather than any single condition in isolation.

**Refresher:** *Black-box testing* derives test cases from specification/observable behavior without reference to source code internals.

### Decision Tables

#### Structure

A decision table has four quadrants:

|  |  |
| --- | --- |
| **Conditions** (rows, top-left) | **Rules** (columns, top-right) — combinations of condition values |
| **Actions** (rows, bottom-left) | **Rule outcomes** (bottom-right) — which actions fire for each rule |

Each column ("rule") represents one specific combination of condition truth values and specifies the resulting action(s). A **limited-entry decision table** restricts conditions to Boolean (Y/N) values; an **extended-entry decision table** permits conditions to take multiple discrete values (e.g., a mode variable with three states).

#### Worked Example: Robotic Arm Motion Authorization Logic

Specification: "The robotic arm may execute a commanded motion only if: (C1) the safety interlock is engaged, (C2) no fault is currently active, and (C3) the commanded motion is within the calibrated workspace. If the interlock is not engaged, the motion is always rejected regardless of other conditions."

| Conditions | R1 | R2 | R3 | R4 | R5 | R6 | R7 | R8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| C1: Interlock engaged | Y | Y | Y | Y | N | N | N | N |
| C2: No active fault | Y | Y | N | N | Y | Y | N | N |
| C3: Within workspace | Y | N | Y | N | Y | N | Y | N |
| **Action: Execute motion** | X |  |  |  |  |  |  |  |
| **Action: Reject - fault** |  |  | X | X |  |  | X | X |
| **Action: Reject - workspace** |  | X |  |  |  | X |  |  |
| **Action: Reject - interlock** |  |  |  |  | X | X | X | X |

A full limited-entry table for 3 Boolean conditions has $2^3 = 8$ rules, each requiring exactly one determined outcome — this exhaustiveness is a defining strength of the technique, since every possible condition combination is explicitly enumerated rather than implicitly assumed.

#### Rule Consolidation ("Don't Care" Entries)

Where the specification states a condition's value is irrelevant once another condition determines the outcome (as with C1=N above, where C2 and C3 become irrelevant), rules can be consolidated using a "don't care" symbol (often `-`), collapsing R5–R8 into a single rule:

| Conditions | R1 | R2 | R3 | R4 | R5' |
| --- | --- | --- | --- | --- | --- |
| C1: Interlock engaged | Y | Y | Y | Y | N |
| C2: No active fault | Y | Y | N | N | - |
| C3: Within workspace | Y | N | Y | N | - |
| **Action** | Execute | Reject-workspace | Reject-fault | Reject-fault | Reject-interlock |

This reduces the test-case count from 8 to 5 while preserving full logical coverage, provided the "don't care" collapsing is verified against the specification to ensure it does not mask an actual dependency.

```mermaid
flowchart TD
    A["C1: Interlock engaged?"] -- N --> R5["Reject: interlock (R5')"]
    A -- Y --> B["C2: No active fault?"]
    B -- N --> R34["Reject: fault (R3/R4)"]
    B -- Y --> C["C3: Within workspace?"]
    C -- Y --> R1["Execute motion (R1)"]
    C -- N --> R2["Reject: workspace (R2)"]
```

#### Test Case Derivation

Each rule (column) in the finalized table maps directly to one test case: the condition values become test inputs, and the specified action becomes the expected result. Test-case count therefore equals the number of consolidated rules, not the raw $2^n$ combinatorial count, when consolidation is applicable.

### Cause-Effect Graphing

#### Purpose and Relationship to Decision Tables

Cause-Effect Graphing is a complementary technique that models the logical relationships between causes (input conditions) and effects (output actions/results) as a Boolean graph using standard logic-gate notation (AND, OR, NOT), then systematically converts that graph into a decision table. It is particularly valuable when the specification is expressed in natural-language prose describing complex conditional relationships, since the graphing step provides a disciplined intermediate representation that reduces the risk of misinterpreting compound conditions directly into ad hoc test cases.

#### Graph Notation

- **Causes** (C1, C2, ...): distinct input conditions, drawn as graph nodes on the left.
- **Effects** (E1, E2, ...): distinct output actions/results, drawn as graph nodes on the right.
- **Logical relationships**: standard Boolean connectives linking causes to intermediate nodes and ultimately to effects — AND (∧), OR (∨), NOT (¬).
- **Constraints**: additional annotations expressing relationships the graph's pure Boolean logic cannot capture alone, such as:
  - **Exclusive (E)**: at most one of a set of causes can be true simultaneously.
  - **Inclusive (I)**: at least one of a set of causes must be true.
  - **One-and-only-one (O)**: exactly one of a set of causes must be true.
  - **Requires (R)**: one cause being true requires another cause to also be true.
  - **Mask (M)**: one effect being true forces another effect to be false, regardless of underlying causes.

#### Worked Example: Cause-Effect Graph

Specification: "A telemetry packet is flagged VALID if it has a correct checksum (C1) AND either the sequence number is in expected order (C2) OR a resynchronization flag is set (C3). If checksum fails, the packet is always flagged CORRUPT regardless of C2/C3."

```mermaid
flowchart LR
    C1["C1: Checksum correct"] --> AND1["AND gate"]
    C2["C2: Sequence in order"] --> OR1["OR gate"]
    C3["C3: Resync flag set"] --> OR1
    OR1 --> AND1
    AND1 --> E1["E1: Packet VALID"]
    C1 -- "NOT" --> NOT1["NOT gate"]
    NOT1 --> E2["E2: Packet CORRUPT"]
```

This graph is then mechanically converted into a decision table (tracing each combination of C1, C2, C3 through the gate logic to determine E1/E2), from which test cases are derived exactly as in direct decision table construction. The graphing step's value lies in disciplined derivation from prose specification rather than in producing a fundamentally different final artifact.

### Comparative Positioning: Decision Table vs. Cause-Effect Graphing

| Aspect | Decision Table Testing | Cause-Effect Graphing |
| --- | --- | --- |
| Starting point | Conditions/actions already identified in tabular form | Natural-language specification prose |
| Intermediate artifact | None — table is the direct artifact | Boolean graph, later converted to a table |
| Best suited for | Specifications already expressed as rules/conditions | Complex prose specifications with implicit compound logic |
| Constraint handling | Implicit within table rows | Explicit constraint annotations (E, I, O, R, M) |
| Resulting test cases | One per table rule/column | One per rule in the graph-derived table |

In practice, cause-effect graphing is often used as a front-end derivation method feeding into a decision table as the final test-case artifact, rather than as a wholly separate output format.

### Coverage Considerations

- **Full combinatorial coverage** ($2^n$ rules for $n$ Boolean conditions) guarantees every logical combination is tested but grows exponentially, becoming impractical beyond roughly 5–6 independent Boolean conditions without consolidation.
- **Modified Condition/Decision Coverage (MC/DC)**-style reduction (distinct from decision-table rule consolidation, but conceptually related) can be applied to select a subset of rules demonstrating each condition's independent effect on the outcome, when full combinatorial testing is infeasible and a white-box structural coverage argument is acceptable in place of full black-box rule enumeration.

**Refresher:** *MC/DC* requires showing each atomic condition independently affects a decision's outcome while holding other conditions fixed; it originates as a white-box structural coverage criterion but is conceptually related to selective decision-table rule coverage strategies.

### Advantages and Limitations

**Key Points:**

- Provides systematic, exhaustive-by-construction coverage of condition combinations, eliminating the ad hoc gaps common when test cases are derived informally from prose requirements.
- Naturally surfaces specification ambiguities and gaps during table construction — an unspecified combination of conditions with no defined action is immediately visible as a missing table cell, providing early specification-review value independent of eventual test execution.
- Scales poorly without consolidation: raw combinatorial table size grows exponentially with condition count, requiring disciplined "don't care" identification or reduction to pairwise/selective coverage for specifications with many independent conditions.
- Assumes conditions and actions are correctly and completely identified from the specification; an unidentified hidden condition (e.g., an undocumented internal mode affecting behavior) will not appear in the table and will consequently be untested by this technique alone.
- Extended-entry tables (multi-valued rather than Boolean conditions) increase per-condition combinatorics further, compounding the scalability concern.

### Application to Robotics and Safety-Critical Systems

- **Safety interlock logic**: motion-authorization, emergency-stop override, and multi-condition arming sequences (as in the worked example) are naturally expressed and exhaustively validated via decision tables, directly supporting safety-case evidence requirements.
- **Fault-handling and mode-arbitration logic**: robotic systems frequently arbitrate among multiple simultaneous fault conditions to determine a single resulting safe-state action; decision tables provide a systematic, auditable representation of this arbitration logic for both design review and test derivation.
- **Sensor-fusion voting/consensus logic**: redundant sensor systems using voting logic (e.g., 2-out-of-3 sensor agreement to trigger a fault response) map directly onto decision-table structure, with conditions representing individual sensor states and actions representing the voted outcome.
- **Regulatory test evidence**: decision tables provide directly auditable traceability from specification-stated conditional logic to specific test cases, valued in DO-178C/ISO 26262-style certification processes for demonstrating requirements-based test completeness over conditional logic.

**Related Topics:**

- Modified Condition/Decision Coverage (MC/DC) and Structural Coverage Reduction Strategies
- Equivalence Partitioning and Boundary Value Analysis for Condition-Value Selection
- State Transition Testing for Sequential (Order-Dependent) Logic
- Pairwise and Orthogonal Array Combinatorial Test Design
- Requirements-Based Test Design and Traceability Matrices
- Safety Interlock and Fault-Arbitration Logic Verification in Robotics