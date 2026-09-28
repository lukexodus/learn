## Series and Parallel Rung Logic

### Overview

Series and parallel configurations are the two fundamental structural patterns for combining contacts within a ladder rung, directly mirroring the physical arrangement of switches in an electromechanical relay circuit. Series connections implement logical AND behavior; parallel connections implement logical OR behavior. Any Boolean expression, however complex, can be constructed from nested combinations of series and parallel contact groups, making these two patterns the structural building blocks of all combinational ladder logic.

### Series Logic (AND)

**Definition**

Contacts arranged sequentially along a single horizontal path, one after another, between the left rail (or a branch point) and the coil (or another branch point). Logical power must pass through every contact in the series path for the rung to energize its coil — if any single contact is open (false), the entire path is blocked.

**Diagram**



```
—| |——| |——| |——( )—
   A      B      C     Output
```

**Boolean Equivalent**

$Output = A \land B \land C$

**Key Points**

- Adding more contacts in series makes the overall condition more restrictive — the rung becomes true under a narrower set of circumstances, since every additional contact adds another requirement that must simultaneously hold.
- Series logic is the natural representation for permissive and interlocking conditions, where an action should only occur when *all* prerequisite conditions are satisfied (e.g., safety guards closed AND no fault present AND operator command given).
- The order of contacts within a series path has no effect on the logical result (AND is commutative), though ordering is sometimes chosen for readability, matching a physical signal flow, or for minor scan-time optimization on some platforms (placing contacts likely to be false earliest can shorten evaluation on some legacy processors, though this is generally negligible on modern hardware). [Inference — platform/architecture dependent]

### Parallel Logic (OR)

**Definition**

Contacts arranged on separate horizontal branches that split from a common point and reconverge at a common point further along the rung. Logical power flows through the rung if *at least one* of the parallel branches is true — the branches are independent alternative paths.

**Diagram**



```
—| |—————————————( )—
   A                   Output
—| |—————————————
   B
```

**Boolean Equivalent**

$Output = A \lor B$

**Key Points**

- Adding more branches in parallel makes the overall condition less restrictive — the rung becomes true under a broader set of circumstances, since any single satisfied branch is sufficient.
- Parallel logic is the natural representation for alternative or redundant permissions, such as allowing a machine to be started from either a local panel or a remote station, or allowing a stop command from any of several independent stop stations.
- Each parallel branch may itself contain multiple contacts in series, allowing OR-of-ANDs expressions to be built directly (see Combined Logic below).

### Combined (Nested) Series-Parallel Logic

Because series groups can be placed within parallel branches, and parallel groups can appear within a series path, arbitrarily complex Boolean expressions in sum-of-products or product-of-sums form can be constructed graphically.

**Example: OR-of-ANDs (Sum of Products)**



```
—| |——| |—————————————( )—
   A      B                    Output
—| |——| |—————————————
   C      D
```

$Output = (A \land B) \lor (C \land D)$

**Example: AND-of-ORs (Product of Sums)**



```
     ┌—| |———┐     ┌—| |———┐
—————┤   A   ├—————┤   C   ├————( )—
     └—| |———┘     └—| |———┘   Output
         B                D
```

$Output = (A \lor B) \land (C \lor D)$

**Key Points**

- The graphical layout of nested series-parallel logic directly parallels how the equivalent Boolean expression would be written using parentheses in Structured Text — a series group corresponds to a parenthesized `AND` term, and a parallel group corresponds to a parenthesized `OR` term.
- Deeply nested branch structures can become visually difficult to trace on the printed or on-screen rung; many practitioners use intermediate internal memory bits to break a very complex condition into two or more simpler, named rungs (e.g., `PermissiveA := (Guard1 AND Guard2)`, then a subsequent rung `Output := PermissiveA OR ManualOverride`), improving readability at a small cost of additional program elements. [Inference — style recommendation]

### Branch Convergence Points

**Key Points**

- A parallel branch must both diverge from a defined point and reconverge to a defined point before the rung logic continues; most graphical ladder editors enforce this structurally, preventing "dangling" branches that never rejoin the main rung path.
- When a series group appears within one parallel branch, the branch as a whole is treated as a single logical unit at the point of convergence — the reconvergence point does not need to "know" the internal structure of each branch, only its resulting true/false value.
- Some platforms visually distinguish or restrict certain nested structures (e.g., limiting the depth of nested branches per rung, or requiring branches to fully close before starting a new nested branch) — consult the specific programming environment's editor rules when designing deeply nested logic. [Unverified — varies by vendor/IDE]

### Worked Example: Two-Hand Safety Control Concept

A simplified illustrative pattern (not a substitute for a certified safety-rated two-hand control device) showing combined series/parallel logic:



```
—| |——| |——|/|———————————( )—
 Button1  Button2   EStop         PressCycle
```

$PressCycle = Button1 \land Button2 \land \lnot EStop$

Both buttons (series, AND) must be pressed simultaneously, and no E-stop condition (NC contact reading the fail-safe-wired E-stop input) may be active, for the rung to energize `PressCycle`.

**Key Points**

- Genuine two-hand anti-tie-down safety control requires certified safety relays or a safety-rated PLC/logic solver meeting the applicable machinery safety standard (e.g., ISO 13851 / EN 574), not simply an ordinary ladder rung — this example illustrates series/AND structure only, not a compliant safety implementation. [Inference — safety compliance caveat]

### Diagram: Series-Parallel Signal Flow

```mermaid
flowchart LR
    Rail[Left Rail: TRUE] --> A[Contact A]
    Rail --> C[Contact C]
    A --> B[Contact B]
    C --> D[Contact D]
    B --> OR{OR Junction}
    D --> OR
    OR --> Coil((Output Coil))
```

### Common Errors and Pitfalls

**Key Points**

- **Confusing series and parallel intent**: Placing contacts in series when an OR relationship was intended (or vice versa) silently produces the opposite restrictiveness of the intended logic — a series arrangement makes the rung harder to satisfy, a parallel arrangement makes it easier, and mixing them up is a common source of logic errors for beginners.
- **Unclosed or malformed branches**: In graphical ladder editors, failing to properly close a parallel branch before continuing the rung can produce a compile error or, in less strict editors, an unintended logic structure.
- **Excessive nesting depth**: Rungs with many levels of nested series-within-parallel-within-series become difficult to audit visually; decomposing into multiple named rungs with intermediate Boolean variables is generally preferable for maintainability once nesting exceeds two or three levels. [Inference — style recommendation]

**Next Steps**

- Seal-In (Latching) Circuits and Start/Stop Logic
- Branch Instructions and Ladder Editor Conventions
- Boolean Algebra Simplification for Ladder Logic
- Structured Text Equivalents of Series/Parallel Rungs
- Interlocking and Permissive Logic Design Patterns
- Safety-Rated Logic Solvers and Certified Safety Functions