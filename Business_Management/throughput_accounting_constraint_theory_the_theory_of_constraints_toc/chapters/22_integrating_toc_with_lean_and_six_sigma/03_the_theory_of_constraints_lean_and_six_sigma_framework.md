## The Theory of Constraints Lean and Six Sigma Framework


### Definition and Origin

The Theory of Constraints Lean and Six Sigma Framework — commonly abbreviated **TOC-LSS** or **TLS** — is a structured integration methodology that uses TOC's Five Focusing Steps as the project-selection and sequencing logic governing when and where Lean and Six Sigma tools are deployed. The framework is most formally documented in the published work of **H. William Dettmer**, particularly *The Logical Thinking Process* and his dedicated TLS writings, and in **Bob Sproull**'s books on combining the three disciplines in manufacturing environments (*The Ultimate Improvement Cycle*, among others).

The framework's foundational premise is that Lean and Six Sigma, while individually powerful, lack an inherent system-level prioritization mechanism: both are typically applied via distributed, plant-wide or process-wide improvement programs (kaizen events, DMAIC project portfolios) that do not, on their own, guarantee improvement effort is directed at the resource whose output governs system throughput. TOC supplies that missing prioritization layer without requiring the replacement of either toolkit.

### Structural Architecture of the Framework

TLS is organized as a **three-layer architecture**: a strategic/prioritization layer (TOC), a flow/waste-elimination layer (Lean), and a variation/capability layer (Six Sigma), sequenced according to the Five Focusing Steps.

```mermaid
flowchart TD
    subgraph L1["Layer 1 — TOC: Prioritization and Focus"]
        FS1["Identify the Constraint"]
        FS2["Exploit the Constraint"]
        FS3["Subordinate Everything Else"]
        FS4["Elevate the Constraint"]
        FS5["Repeat — Prevent Inertia"]
        FS1 --> FS2 --> FS3 --> FS4 --> FS5
    end

    subgraph L2["Layer 2 — Lean: Flow and Waste Elimination"]
        VSM["Value Stream Mapping"]
        SMED["Single-Minute Exchange of Die"]
        Kanban["Kanban / Pull Sizing"]
        FiveS["5S / Standard Work"]
    end

    subgraph L3["Layer 3 — Six Sigma: Variation and Capability"]
        DMAIC["DMAIC Cycle"]
        SPC["Statistical Process Control"]
        DOE["Design of Experiments"]
    end

    FS1 -->|scopes| VSM
    FS2 -->|applies| SMED
    FS2 -->|applies| DMAIC
    FS3 -->|applies| Kanban
    FS3 -->|applies| SPC
    FS4 -->|applies| DOE
    FS4 -->|applies| VSM
```

The architecture is deliberately **non-symmetric**: TOC governs *where and when*, while Lean and Six Sigma supply the *how*. This is the framework's core departure from treating the three methodologies as three independent, competing improvement programs.

### Mapping the Five Focusing Steps to Toolsets

**Step 1 — Identify the Constraint**

TOC contributes constraint-identification logic (throughput accounting, capacity-constrained resource analysis, or Current Reality Tree diagnostics for policy constraints). Lean's Value Stream Mapping is scoped and applied *after* the constraint is identified, focused specifically on the value stream segment surrounding the constraint rather than the entire end-to-end process — reducing mapping effort and concentrating analysis where it affects system throughput.

**Step 2 — Exploit the Constraint**

This step is the primary integration point for Six Sigma. Any defect, scrap, or rework occurring at the constraint represents an unrecoverable loss of system throughput (unlike losses at non-constraints, which excess capacity can absorb), making constraint-resource quality problems the highest-leverage target for DMAIC. Lean's Single-Minute Exchange of Die (SMED) is applied concurrently to reduce constraint changeover time, directly increasing available constraint capacity without capital investment.

**Step 3 — Subordinate Everything Else**

Non-constraint resources are paced to the constraint's output rate. Lean's Kanban and pull-system sizing are recalibrated so that non-constraint pull signals are sized to the constraint's takt rather than to each station's local optimum. Six Sigma's Statistical Process Control is applied at feeding operations specifically to reduce the variability that would otherwise force a larger protective buffer in front of the constraint — tighter upstream variation allows a smaller Drum-Buffer-Rope buffer while maintaining the same constraint protection.

**Step 4 — Elevate the Constraint**

Where exploitation and subordination are insufficient to meet demand, capacity is added. Design of Experiments (Six Sigma) is used to identify the most cost-effective capacity-increasing changes to constraint-resource parameters before capital is committed. Value Stream Mapping is reapplied at this stage to validate that elevating this resource does not simply relocate the constraint to an unaddressed downstream or upstream resource without warning.

**Step 5 — Repeat, Preventing Inertia**

The cycle restarts from Step 1 once the constraint has moved (typically as a result of successful elevation), preventing organizational policies, Lean standard work, or Six Sigma control plans calibrated to the old constraint location from persisting as unexamined "local optima" after the constraint has shifted — a failure mode TOC literature terms **policy constraint drift**.

### Measurement Reconciliation

A significant technical contribution of the TLS framework is reconciling TOC's throughput-based financial measures with Lean's flow-time measures and Six Sigma's process-capability measures, since each methodology's native metrics can be locally optimized without moving the others:

$$T = \text{Throughput (revenue rate net of totally variable cost)}, \quad I = \text{Inventory/Investment}, \quad OE = \text{Operating Expense}$$



$$\text{Net Profit} = T - OE, \qquad \text{ROI} = \frac{T - OE}{I}$$

TLS practice ties Lean cycle-time reduction and Six Sigma defect-rate reduction back to $T$, $I$, and $OE$ explicitly, rather than reporting them as independent local metrics: a cycle-time reduction at a non-constraint resource is reported as an $I$ reduction (less work-in-process) rather than a throughput gain, since it does not increase the constraint's output rate, while the same cycle-time reduction *at the constraint* is reported as a direct $T$ gain. This reconciliation step is what allows a TLS-governed improvement program to avoid reporting locally-optimized Lean or Six Sigma project results as bottom-line wins when they have not actually increased system throughput.

### Comparison with Dettmer's and Sproull's Variants

| Aspect | Dettmer's TLS Formulation | Sproull's Ultimate Improvement Cycle (UIC) |
| --- | --- | --- |
| Primary sequencing logic | Five Focusing Steps as the master sequence, with Thinking Processes tools (CRT, FRT) used for policy-constraint diagnosis | Five Focusing Steps combined with an explicit DMAIC-style Measure-Analyze-Improve-Control loop wrapped around Steps 2 and 4 |
| Emphasis | Logical/policy constraint resolution using TOC Thinking Processes alongside physical constraint management | Physical (capacity) constraint improvement in discrete manufacturing, with heavier statistical tooling |
| Typical domain | Cross-functional/organizational change, including non-manufacturing settings | Shop-floor manufacturing improvement |

[Inference] Both formulations agree on the core sequencing principle — TOC identifies and prioritizes, Lean and Six Sigma execute at the identified location — but differ in how much Thinking Processes apparatus (CRT/FRT/PRT) versus direct DMAIC statistical tooling is emphasized; this reflects differing target domains (organizational/policy change versus shop-floor manufacturing) rather than a disagreement on the underlying integration logic.

### Common Implementation Pattern

A typical TLS rollout in a manufacturing or service delivery context follows this sequence:

1. **Baseline throughput accounting** — Establish current $T$, $I$, $OE$ at the system level to create a pre-improvement benchmark that all subsequent Lean and Six Sigma project results will be reconciled against.
2. **Constraint identification** — Use capacity-constrained-resource analysis (physical constraint) or Current Reality Tree analysis (policy constraint) to locate the binding constraint.
3. **Constraint-scoped Value Stream Mapping** — Map only the constraint and its immediately adjacent upstream/downstream segments.
4. **DMAIC chartering at the constraint** — Open Six Sigma projects specifically targeting constraint-resource defect rate, scrap rate, or changeover variability.
5. **SMED and standard work at the constraint** — Apply Lean changeover-reduction and standardization tools to the constraint resource before rolling them out plant-wide.
6. **Buffer sizing and Kanban recalibration** — Implement Drum-Buffer-Rope with buffer sizes informed by the variability data gathered in the DMAIC Measure phase; resize non-constraint Kanban signals to the constraint's pace.
7. **Buffer Management as ongoing control** — Use buffer-zone penetration (green/yellow/red) as the trigger for reopening DMAIC Analyze-phase investigation when buffer consumption deviates from plan.
8. **Elevation decision gate** — Once exploitation and subordination are exhausted, use DOE-informed capacity analysis to evaluate elevation investment options.
9. **Re-baseline and repeat** — After elevation, re-run constraint identification to confirm the constraint's new location before recalibrating Lean and Six Sigma tooling to it.

### Known Limitations and Points of Practitioner Disagreement

- **Statistical rigor versus speed of iteration**: Six Sigma's DMAIC cycle, with its emphasis on statistical significance and control-phase validation, can be slower to execute than TOC's focusing-step cadence expects, creating tension when a constraint's location shifts before a DMAIC project targeting the prior constraint has reached its Control phase.
- **Organizational ownership conflicts**: Lean and Six Sigma programs are frequently owned by separate continuous-improvement functions with their own project-selection criteria (cost-of-poor-quality for Six Sigma, waste-walk findings for Lean) that do not natively encode constraint location, requiring explicit governance changes to enforce TOC-driven project chartering rather than assuming the integration occurs automatically.
- **Metric reconciliation overhead**: Translating Lean cycle-time and Six Sigma DPMO improvements into throughput-accounting terms ($T$, $I$, $OE$) requires financial modeling capability that is not native to either Lean or Six Sigma practitioner training, and is frequently cited in TLS case studies as an implementation bottleneck in its own right.

[Unverified] The degree to which TLS is formally standardized (e.g., via a single certifying body analogous to ASQ for Six Sigma or the Lean Enterprise Institute for Lean) is limited; TOCICO provides TOC-specific certification, but integrated TLS practice is documented primarily through Dettmer's and Sproull's published methodologies and case studies rather than a single unified certifying standard.

**Key Points**

- TLS uses the Five Focusing Steps as the master sequencing logic, with Lean tools primarily governing flow/changeover at the constraint and Six Sigma tools primarily governing defect/variation reduction at the constraint.
- The framework's core technical contribution is reconciling all three methodologies' improvement results back to throughput accounting ($T$, $I$, $OE$) so that local Lean or Six Sigma gains are only counted as system wins when they demonstrably increase constraint throughput.
- Buffer Management functions as the shared real-time control signal linking TOC's constraint protection to Six Sigma's statistical investigation triggers.

**Related Topics**

- Five Focusing Steps as a Lean Six Sigma project-selection filter
- Drum-Buffer-Rope scheduling and Buffer Management zone-based control
- Throughput, Inventory, and Operating Expense (T, I, OE) as the reconciliation layer for cross-methodology metrics
- Sproull's Ultimate Improvement Cycle versus Dettmer's Logical Thinking Process-based TLS
- Policy constraints and the use of Current Reality Trees within a TLS diagnostic phase
- SMED and DOE as constraint-elevation tools prior to capital investment decisions