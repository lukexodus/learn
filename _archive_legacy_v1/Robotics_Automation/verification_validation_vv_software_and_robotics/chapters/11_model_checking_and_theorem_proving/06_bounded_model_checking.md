## Bounded Model Checking

### Overview

Bounded Model Checking (BMC) is a model checking technique that searches for property violations only within executions of a fixed, bounded length $k$, encoding the entire bounded verification problem as a single large Boolean satisfiability (or SMT) formula and delegating the search to a SAT/SMT solver rather than performing explicit or BDD-based state-space traversal. Introduced by Biere, Cimatti, Clarke, and Zhu in the late 1990s, BMC represented a significant practical shift in model checking: rather than exhaustively exploring the full (potentially explosively large) state space as covered under Principles of Model Checking, BMC deliberately bounds the search depth in exchange for leveraging the dramatic performance advances in CDCL-based SAT solving covered under SAT and SMT Solving Foundations. Within V&V, BMC occupies a specific, well-defined point on the lightweight-to-heavyweight spectrum introduced under Lightweight versus Heavyweight Formal Methods: it sacrifices the unbounded completeness guarantee of full model checking in exchange for substantially improved scalability and a highly effective bug-finding capability.

### The Bounded Verification Problem

Given a system model $M$, a property $\phi$, and a bound $k$, BMC asks: does there exist an execution of $M$, of length at most $k$, that violates $\phi$? This is formulated as a single satisfiability query:

$$\exists \pi \; : \; |\pi| \leq k \; \land \; \pi \models M \; \land \; \pi \text{ violates } \phi$$

If the resulting formula is **satisfiable**, the satisfying assignment directly yields a concrete counterexample trace of length at most $k$ — a genuine violating execution. If the formula is **unsatisfiable**, this means no violation exists *within the bound $k$* — critically, this does **not** prove the property holds unboundedly, only that no counterexample exists at depths $0$ through $k$.

```mermaid
flowchart TD
    A["System Model M, Property φ, Bound k"] --> B["Unroll transition relation<br/>k times: I(s0) ∧ T(s0,s1) ∧ ... ∧ T(s_k-1, s_k)"]
    B --> C["Encode negated property:<br/>violation occurs at some step ≤ k"]
    C --> D["Combined SAT/SMT Formula"]
    D --> E[SAT/SMT Solver]
    E --> F{Satisfiable?}
    F -- Yes --> G["Extract satisfying assignment<br/>= concrete counterexample trace"]
    F -- No --> H["No violation within depth k<br/>— NOT a full correctness proof"]
```

### Formula Construction: Unrolling the Transition Relation

BMC constructs its SAT/SMT formula by **unrolling** the system's transition relation $k$ times, creating $k+1$ copies of the state variables (one per time step $0$ through $k$), and conjoining:

1. The **initial state constraint** $I(s_0)$ — the formula encoding which values of the step-0 state variables are valid initial states.
2. The **transition relation**, applied at each step: $T(s_0, s_1) \land T(s_1, s_2) \land \ldots \land T(s_{k-1}, s_k)$ — each conjunct encoding that consecutive state copies are related by a valid system transition.
3. The **negated property**, encoding that a violation occurs at *some* step within the unrolled trace — for a simple safety property $G(\lnot \text{bad})$ (introduced under Temporal Logic), this becomes $\bigvee_{i=0}^{k} \text{bad}(s_i)$: the bad condition holds at step 0, or step 1, ..., or step $k$.

**Example — conceptual SMT-LIB-style encoding for a bounded safety check**:

```smt
; Verify: obstacle_distance never drops below safe_threshold within 5 steps
; Unroll state variables for steps 0 through 5
(declare-const dist_0 Real) (declare-const dist_1 Real)
(declare-const dist_2 Real) (declare-const dist_3 Real)
(declare-const dist_4 Real) (declare-const dist_5 Real)

; Initial state constraint
(assert (= dist_0 10.0))

; Transition relation unrolled (simplified deceleration model)
(assert (= dist_1 (- dist_0 (velocity_at 0))))
(assert (= dist_2 (- dist_1 (velocity_at 1))))
; ... continued through step 5

; Negated property: violation (distance below threshold) at ANY step 0..5
(assert (or (< dist_0 0.5) (< dist_1 0.5) (< dist_2 0.5)
            (< dist_3 0.5) (< dist_4 0.5) (< dist_5 0.5)))

(check-sat)
; SAT: a violating trace within 5 steps exists — solver returns concrete values
; UNSAT: no violation found within 5 steps (not a proof for step 6+)
```

**Key Points**

- This unrolling directly parallels the LTL automata-theoretic approach's "search for a counterexample" philosophy covered under Principles of Model Checking, but replaces explicit-state or BDD-based state-space traversal with a single, flat SAT/SMT formula solved via the CDCL and DPLL(T) algorithms covered under SAT and SMT Solving Foundations — BMC is, structurally, a direct practical application of SAT/SMT solving to the model checking problem, scoped to bounded depth specifically to keep the resulting formula finite and tractably sized.
- Because the formula size grows with $k$ (both in the number of unrolled copies and, for complex transition relations, potentially in formula complexity per step), larger bounds produce larger and generally harder-to-solve SAT/SMT instances — this is the direct mechanism by which BMC trades completeness (larger $k$, closer to exhaustive) against computational tractability (larger $k$, harder solving), a tunable trade-off rather than a fixed limitation.

### Completeness Thresholds: When BMC Becomes a Full Proof

**Key Points**

- BMC's fundamental caveat — "UNSAT at bound $k$" does not prove the property holds for all execution lengths — can be overcome in specific cases via a **completeness threshold**: a bound $k^*$ such that, if no counterexample of length $\leq k^*$ exists, none exists at *any* length, converting the bounded result into a genuine unbounded proof.
- For finite-state systems, a computable completeness threshold exists — related to the **diameter** of the system (the longest shortest-path distance between any two reachable states) — since if the transition relation cannot produce a violation within a number of steps equal to the diameter, no longer execution can introduce a genuinely new violating state that shorter executions could not already reach. In practice, however, computing a tight diameter bound is often itself as computationally expensive as the original verification problem, limiting how often this theoretical completeness route is practically exploited.
- Because a true completeness threshold is often impractical to compute or prohibitively large, BMC is used in practice predominantly as a **bug-finding technique** rather than a full-proof technique: engineers run BMC at successively increasing bounds, gaining increasing confidence as no violation is found at larger depths, without necessarily ever establishing formal, unbounded completeness — this practical usage pattern is precisely why BMC is characterized as a lightweight formal method under Lightweight versus Heavyweight Formal Methods, trading proof completeness for cost-effective, highly automated defect discovery.

### BMC vs. Full (Unbounded) Model Checking

| Aspect | Bounded Model Checking | Full Model Checking |
| --- | --- | --- |
| Search scope | Executions up to depth $k$ only | Entire reachable state space |
| Underlying algorithm | SAT/SMT solving on unrolled formula | Explicit-state search or BDD-based fixpoint computation |
| Completeness | Only with a computed completeness threshold (often impractical) | Exhaustive by construction |
| Typical strength | Highly effective, automated bug-finding | Genuine correctness proof, given tractable state space |
| Scalability driver | CDCL SAT/SMT solver performance | State space size / effective abstraction |
| Counterexample quality | Always produces a concrete, minimal-ish trace when found | Also produces counterexamples, via different mechanism |

**Key Points**

- BMC and full model checking are not competing alternatives so much as complementary techniques suited to different verification goals: BMC excels at *quickly finding* violations in large systems where full state-space exploration is intractable (directly benefiting from ongoing SAT/SMT solver performance improvements, as noted under SAT and SMT Solving Foundations), while full model checking (via BDD-based symbolic methods, as covered under Principles of Model Checking and Model Checking Tools) remains necessary when a genuine, unbounded correctness *proof* — not merely increased confidence — is required.
- Several practical model checking tools, including NuSMV (as noted under Model Checking Tools), expose both a BDD-based unbounded verification mode and a SAT-based BMC mode within the same tool, allowing an engineer to first apply BMC for rapid bug-finding at increasing bounds, and only invest in the more expensive full symbolic verification once BMC has failed to find violations at reasonably large depths — a practical, cost-effective verification workflow pattern.

### BMC and Abstraction: Relationship to CEGAR

**Key Points**

- BMC is a natural complement to the abstraction-refinement techniques covered under State Space Explosion and Abstraction Techniques: rather than reducing state space size via predicate abstraction and CEGAR, BMC reduces the *effective search depth* while retaining the full concrete state representation — the two strategies (state-space abstraction versus depth-bounding) address the same underlying explosion problem via structurally different mechanisms, and can be combined (e.g., applying BMC to an already-abstracted model for additional tractability gains).
- BMC's SAT/SMT-based formula-solving foundation also directly underlies its close technical relationship to symbolic execution and constraint-based test generation, as noted under SAT and SMT Solving Foundations — both techniques encode "does a path/trace with property X exist" as a satisfiability query and rely on the same underlying solver technology, though BMC specifically targets property *violation* search against a formal model, while symbolic execution targets *coverage-oriented* concrete test-input generation against actual code.

### BMC for Timed and Hybrid Systems

**Key Points**

- BMC's basic unrolling technique extends naturally to timed automata verification (covered under Hybrid Systems and Timed Automata Verification) by additionally encoding clock constraints and time-passage steps within the unrolled SMT formula — this provides an alternative to UPPAAL's native zone/DBM-based approach for bounded-depth timed reachability queries, and is the technique underlying several SMT-based timed-system bounded verification tools.
- For general hybrid systems with nontrivial continuous dynamics (also covered under Hybrid Systems and Timed Automata Verification), bounded verification techniques analogous to BMC exist but require substantially more complex encodings (often via nonlinear arithmetic theories in the underlying SMT solver, or discretized/sampled approximations of continuous dynamics) — [Inference] given the general undecidability of hybrid system reachability, BMC-style techniques applied to hybrid systems typically retain the same "bug-finding rather than proof" characterization as standard BMC, but with generally higher per-step encoding cost and correspondingly tighter practical bound limits than purely discrete or timed-automaton BMC, though the specific tractable bound depends heavily on the complexity of the dynamics being encoded.

### BMC in Robotics V&V

**Key Points**

- Given the scalability challenges repeatedly identified across this chapter for verifying realistically-sized robotic node graphs and supervisory logic (under Formal Methods Adoption Challenges and Scalability, Principles of Model Checking, and State Space Explosion and Abstraction Techniques), BMC's favorable cost-to-bug-finding-value ratio makes it a practically attractive technique for discovering violations in discrete robotic supervisory/coordination logic without the full investment required for exhaustive proof, particularly during earlier design iteration phases where finding bugs quickly is more valuable than establishing final unbounded correctness.
- BMC's close relationship to symbolic-execution-style constraint solving (noted above) also connects it to constraint-based automated test-input generation techniques (covered under SAT and SMT Solving Foundations) — a robotics team might use BMC-style bounded search both to find formal-model-level violations in supervisory logic, and, via the same underlying SMT machinery, to generate targeted test inputs that exercise specific coverage-relevant scenarios in the corresponding implementation code, illustrating the practical overlap between formal verification and automated test generation discussed throughout this curriculum.

### Common Pitfalls

- Treating a BMC "UNSAT at bound $k$" result as a full correctness proof without either computing a genuine completeness threshold or explicitly acknowledging the result only establishes bounded confidence, not unbounded correctness
- Choosing a bound $k$ too small relative to the system's actual behavior (e.g., missing violations that only manifest after a longer sequence of events), producing false confidence from a BMC run that never had the depth to find the actual violation
- Assuming BMC formula solving time scales linearly with bound $k$ — in practice, both formula size and solving difficulty can grow substantially faster, making very large bounds impractical even with modern CDCL/SMT solver performance
- Using BMC in isolation as the sole verification technique for a property genuinely requiring an unbounded guarantee (e.g., a true safety-critical invariant needed for certification), rather than combining it with full model checking, abstraction techniques, or theorem proving where a genuine completeness guarantee is actually required, consistent with the layered verification strategy discussed under Lightweight versus Heavyweight Formal Methods

### Related Topics

- SAT and SMT Solving Foundations
- Principles of Model Checking
- State Space Explosion and Abstraction Techniques
- Lightweight versus Heavyweight Formal Methods
- Hybrid Systems and Timed Automata Verification
- Model Checking Tools (SPIN, NuSMV, UPPAAL)