## Testing Injections Against the Current Reality Tree

### Overview

Testing injections against the Current Reality Tree is the validation practice of tracing a proposed injection — the concrete action derived from invalidating an assumption within the Evaporating Cloud — back into the causal structure already documented in the Current Reality Tree (CRT), to confirm that the injection genuinely intercepts and neutralizes the causal pathways producing the original Undesirable Effects (UDEs). Where the Future Reality Tree is the tool most commonly associated with forward-looking injection validation, cross-referencing an injection directly against the *existing* CRT serves a complementary and earlier-stage purpose: confirming that the injection actually engages with the real, previously-mapped causal mechanics of the organization's current reality, rather than addressing a plausible-sounding but structurally disconnected problem.

This step matters because an Evaporating Cloud can be built and logically resolved in relative isolation from the broader causal map, and an injection can appear internally consistent within the cloud's own five-entity structure while still failing to connect meaningfully to the actual chains of cause and effect that produced the organization's observed symptoms in the first place.

### Why This Step Is Distinct From Future Reality Tree Validation

**Key Points**

- The Future Reality Tree validates an injection by projecting *forward*: does the injection, combined with existing reality, produce the desired future effects and avoid new negative branches? Testing against the CRT instead validates *backward and laterally*: does the injection actually sit on, or causally intercept, the specific chains already documented as producing the current UDEs?
- A core problem identified via the Current Reality Tree is, by construction, a root cause shown to explain a large majority of the organization's UDEs through validated causal chains; testing an injection against that same tree confirms the injection is aimed at a genuine link in those chains rather than at a tangential or superficially related issue.
- This cross-referencing step is particularly valuable when the Evaporating Cloud was built somewhat independently of a full CRT exercise — for example, when a conflict was identified directly by stakeholders without first mapping the complete UDE structure — since it provides a check against solving a conflict that, while real, may not be the one most connected to the organization's most consequential symptoms.

### The Structural Relationship Between CRT and Injection

$$\text{CRT: } \text{Core Problem} \rightarrow \text{Intermediate Causes} \rightarrow \text{UDEs}$$



$$\text{Injection tested by asking: does it break the arrow(s) between Core Problem and its downstream Intermediate Causes?}$$

```mermaid
flowchart BT
    CP[Core Problem, as validated in CRT] --> IC1[Intermediate Cause 1]
    CP --> IC2[Intermediate Cause 2]
    IC1 --> U1[UDE 1]
    IC1 --> U2[UDE 2]
    IC2 --> U3[UDE 3]
    IC2 --> U4[UDE 4]
    INJ[Proposed Injection] -.->|intercepts and neutralizes| CP
    INJ -.->|or intercepts a specific arrow| IC1
```

**Key Points**

- An injection that intercepts the core problem itself (severing its ability to produce the intermediate causes below it) is generally the highest-leverage form of validation, since it implies the injection addresses the root of the causal structure rather than a symptom partway down the tree.
- An injection may instead intercept a specific intermediate arrow rather than the core problem directly — this is still a legitimate and useful outcome, but it typically resolves a narrower subset of the UDE list than an injection striking at the core problem itself, and this narrower scope should be explicitly acknowledged rather than assumed away.
- If a proposed injection cannot be located anywhere within the existing CRT's causal structure — neither at the core problem nor at any intermediate arrow — this is a signal worth investigating: either the CRT is incomplete and needs extension, or the injection is addressing a genuinely separate issue not connected to the mapped UDEs.

### Step-by-Step Testing Procedure

```mermaid
flowchart TD
    A[Start with completed Current Reality Tree and proposed injection] --> B[Locate the core problem and its causal arrows within the CRT]
    B --> C[Identify which specific arrow or entity the injection is intended to neutralize]
    C --> D{Is that arrow or entity actually present in the CRT?}
    D -->|No| E[Investigate: CRT incomplete, or injection targets unrelated issue]
    D -->|Yes| F[Trace forward: if this arrow is broken, which UDEs no longer follow logically?]
    F --> G{Does removing this arrow disconnect a large majority of the UDE list?}
    G -->|No, only a small subset| H[Injection has narrower scope than hoped; consider additional injections]
    G -->|Yes, most/all UDEs disconnect| I[Injection confirmed as high-leverage against documented current reality]
    E --> J[Revise injection or extend CRT before proceeding]
    H --> K[Proceed to Future Reality Tree with adjusted scope expectations]
    I --> K
```

**Key Points**

- The critical test at each step is a counterfactual: "if this specific causal arrow no longer held true because of the injection, would the UDEs that depended on it still logically follow?" If the downstream UDE can still be explained through an alternate, unaffected causal path, the injection has not fully neutralized that UDE.
- This tracing exercise often reveals that an injection successfully addresses some UDEs but not others — particularly when the CRT contains an **Additional Cause** relationship (a Category of Legitimate Reservation test) where a UDE has more than one independent causal path feeding it, only one of which the injection interrupts.
- Where a CRT documents multiple root causes converging into a smaller number of intermediate causes via an ellipse (a **Cause Insufficiency** relationship), an injection targeting only one of the jointly-required causes may not be sufficient on its own to prevent the downstream effect, since the remaining co-cause could still produce it.

### Handling Partial Coverage

It is common, and not necessarily a flaw, for a single injection to address only a subset of the documented UDEs when tested against the full CRT.

**Key Points**

- When an injection is found to disconnect only some UDEs, the remaining unaddressed UDEs should be explicitly identified and either accepted as out of scope for this particular change initiative, or used to prompt the search for a second, complementary injection targeting a different core problem or intermediate cause.
- This partial-coverage outcome is one of the more valuable results of testing against the CRT specifically, because it prevents the common error of assuming that resolving one visible conflict (the Evaporating Cloud) automatically resolves the full breadth of symptoms the organization originally reported.
- [Inference] Organizations that skip this cross-referencing step and rely solely on Future Reality Tree validation may be more prone to declaring a change initiative "complete" after implementing an injection that, while logically sound within its own cloud, only ever addressed a narrow slice of the original UDE list.

### Worked Example

Continuing a manufacturing scenario where the Current Reality Tree previously identified a core problem: "Engineering releases specifications before design is finalized," which was traced to two intermediate causes — frequent late-stage engineering change orders, and production rework of partially completed units — themselves connecting to five documented UDEs including on-time delivery below 75%, overtime costs up 30%, and doubled customer quality complaints.

Separately, an Evaporating Cloud built around a scheduling conflict (large batches to minimize changeover cost versus small batches to maintain lead time) produced an injection: implement Single-Minute Exchange of Die to reduce changeover time.

**Testing this injection against the existing CRT:** Tracing the changeover-reduction injection through the CRT's documented structure reveals that it does not intercept the core problem ("specifications released before design is finalized") or either of its two intermediate causes at all — the changeover conflict and the specification-timing core problem are causally unrelated within the mapped current reality. This does not mean the changeover injection is a bad idea; it means it is solving a genuinely different problem than the one responsible for the bulk of the organization's most severe UDEs.

**Resulting action:** The organization recognizes it needs a second, distinct injection specifically targeting the specification-release core problem (for example, instituting a formal design-freeze gate before specifications are released to production) if it wants to address the on-time delivery, overtime, and quality-complaint UDEs — the changeover injection, while valuable in its own right, should not be assumed to resolve those particular symptoms.

### Relationship to the Categories of Legitimate Reservation

**Key Points**

- The same logic-validation discipline used to construct the CRT in the first place should be reapplied when testing an injection against it — particularly **Causality Existence**, to confirm the injection genuinely breaks a real causal mechanism rather than merely appearing plausible, and **Predicted Effect Existence**, to check whether neutralizing the targeted arrow should produce other observable positive changes beyond the immediate UDE.
- If testing the injection against the CRT surfaces a previously undetected **Additional Cause** (a UDE that turns out to have another, unaffected causal path the injection doesn't touch), this is itself a valuable refinement of the CRT, since it means the original tree was incomplete and should be updated to reflect the newly surfaced causal path.
- This cross-referencing exercise functions as a two-way validation: it tests the injection's adequacy, but it can also expose gaps or refinements needed in the original CRT itself, strengthening both artifacts through the process.

### Common Pitfalls

- **Assuming Evaporating Cloud resolution automatically validates against the CRT:** A cloud can be internally logically sound while addressing a conflict only loosely connected, or entirely unconnected, to the core problem and UDEs mapped in the CRT; the two artifacts require explicit cross-referencing rather than assumed alignment.
- **Declaring full UDE resolution based on partial causal interception:** When an injection breaks only one of several causal paths feeding a UDE (due to an Additional Cause relationship), claiming the UDE is fully resolved overstates the injection's actual impact.
- **Overlooking Cause Insufficiency when testing interception:** Where a UDE depends on multiple jointly-required causes (connected via an ellipse), neutralizing only one of them may not be sufficient to prevent the effect; the co-cause must also be addressed.
- **Failing to update the CRT when new causal paths are surfaced during testing:** Testing an injection often reveals gaps or refinements needed in the original tree; treating the CRT as static and unchangeable after this discovery forfeits an opportunity to strengthen the underlying diagnostic model.
- **Skipping this step entirely and relying only on Future Reality Tree validation:** Forward-looking validation alone does not confirm that an injection engages with the specific, previously-documented current reality; both backward/lateral testing against the CRT and forward testing via the Future Reality Tree serve complementary and non-redundant validation purposes.

**Next Steps**

- Identifying the Core Problem Behind Multiple Effects
- Categories of Legitimate Reservation for logic checking
- Injections as Conflict-Breaking Solutions
- Future Reality Tree: validating injection consequences
- Negative Branch Reservation and trimming negative side-effects
- Prerequisite Tree: sequencing injection implementation
- Current Reality Tree construction methodology