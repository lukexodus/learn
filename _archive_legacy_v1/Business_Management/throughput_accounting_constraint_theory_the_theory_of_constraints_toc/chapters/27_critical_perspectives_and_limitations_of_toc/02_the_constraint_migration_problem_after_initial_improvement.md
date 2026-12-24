## The Constraint Migration Problem After Initial Improvement

### Definition

Constraint migration refers to the phenomenon in which, after a system's binding constraint is successfully elevated or broken, the system's limiting factor relocates to a different resource, policy, or market condition. In Theory of Constraints (TOC) terms, this is the expected and designed-for consequence of completing the Five Focusing Steps: once a constraint is exploited and elevated to the point where it no longer limits throughput, "the constraint may move" is not a bug in the methodology but Step 5 itself ("If in the previous steps a constraint has been broken, go back to step 1"). The *problem* framed in critical literature is not that migration happens, but that organizations frequently mismanage the transition — misidentifying the new constraint, failing to re-exploit before re-elevating, or experiencing organizational whiplash from repeated re-optimization cycles.

### The Five Focusing Steps as Context

A brief refresher on the mechanism that produces migration:

1. **Identify** the system constraint.
2. **Exploit** the constraint (maximize output without capital investment).
3. **Subordinate** all other resources to the constraint's rhythm.
4. **Elevate** the constraint (invest capital/capacity if needed).
5. **Repeat** — if the constraint has moved, return to Step 1; prevent inertia from becoming a new constraint.

Migration is the direct, mechanical outcome of Step 4 succeeding. If capacity at the binding resource is increased sufficiently, by definition some other resource in the flow now has the lowest effective capacity relative to demand, and it becomes the new binding constraint.

### Why This Is Treated as a "Critical Perspective"

Critics of TOC (and pragmatic practitioners) raise several distinct sub-problems bundled under "constraint migration," which are worth separating:

**1. Detection lag**

Between the old constraint being broken and the new one being correctly identified, the organization is operating on stale information. Buffers, work-in-process (WIP) caps, and subordination rules were tuned to the old constraint's drum rhythm. If management doesn't re-run constraint identification promptly, the system behaves as though ungoverned — WIP can balloon at the former bottleneck (now non-constraint) while the new bottleneck silently starves or overflows.

**2. Migration to a non-physical constraint**

The most commonly cited failure mode: after eliminating a physical/capacity constraint (a machine, a workstation), the constraint often migrates to:

- **Market demand** (the system can now produce more than the market will absorb)
- **A policy constraint** (an internal rule, batch-size convention, or approval process that limits flow but isn't a "resource" in the traditional sense)
- **Managerial attention or a Level-3 resource** (a decision-maker's own capacity)

Detecting a *policy* or *market* constraint is qualitatively harder than detecting a machine constraint, because there is no queue of physical inventory piling up in front of a policy to serve as a visible signal. [Inference] This asymmetry — physical constraints are visually self-announcing via WIP accumulation, while policy constraints are not — is a commonly cited reason critics consider late-stage TOC implementations harder to sustain than early-stage ones.

**3. Oscillation and thrashing**

If the organization treats every local slowdown as "the constraint has moved" and reflexively re-subordinates the whole system, the result is oscillation: buffers reset, priorities re-shuffle, and staff experience whiplash. This is sometimes called "chasing the bottleneck." The correct TOC response (per Goldratt's own writing) is to verify migration through sustained data (buffer penetration trends, not single-day anomalies) before re-subordinating — but this discipline is frequently skipped in practice.

**4. Sunk organizational and cultural investment**

Elevating a constraint typically requires capital investment, retraining, or process redesign concentrated on the (former) bottleneck resource. When the constraint migrates, that investment's *marginal* value to system-wide throughput drops sharply, even though the resource itself is still "improved." Critics argue this creates a perception of wasted effort even though, from a throughput-accounting standpoint, the investment was correctly justified at the time it was made (it satisfied Step 4's exploitation-before-elevation discipline).

### Throughput Accounting View of Migration

From a throughput accounting (TA) perspective, migration is visible as a discontinuity in the marginal value of local efficiency improvements:

$$\Delta T \approx 0 \text{ when improvement is applied to a non-constraint}$$

Before migration, improving the constrained resource's output rate directly raises system Throughput ($T$), because $T$ is capped by that resource's capacity relative to market demand $D$. Formally, for a constraint resource $c$ with capacity $Cap_c$:

$$T_{max} = \min(D, Cap_c \times (\text{Price} - \text{Totally Variable Cost per unit}))$$

Once $Cap_c$ is elevated past the point where $Cap_c \geq D$ (or past the capacity of the next-most-limited resource), further investment in resource $c$ yields $\Delta T \to 0$, because the system-wide cap has shifted to the new binding resource $c'$. Any Operating Expense ($OE$) spent improving $c$ further after migration reduces Net Profit ($NP = T - OE$) without a corresponding throughput gain — this is the throughput-accounting formalization of "improving a non-constraint is a waste of investment."

### Illustration: Migration Sequence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400">
<title>Constraint Migration Sequence (svg_diagram)</title>
<text x="130" y="30" font-size="14" font-weight="bold" text-anchor="middle">Stage 1: Original Constraint</text>

<rect x="30" y="50" width="60" height="40" fill="#cde" stroke="#333" />

<text x="60" y="75" font-size="11" text-anchor="middle">Station A</text>

<rect x="110" y="50" width="60" height="40" fill="#f66" stroke="#333" />

<text x="140" y="75" font-size="11" text-anchor="middle">Station B</text>

<text x="140" y="105" font-size="10" text-anchor="middle" fill="#900">Constraint</text>

<rect x="190" y="50" width="60" height="40" fill="#cde" stroke="#333" />

<text x="220" y="75" font-size="11" text-anchor="middle">Station C</text>

<line x1="90" y1="70" x2="108" y2="70" stroke="#333" marker-end="url(#arrow)" />

<line x1="170" y1="70" x2="188" y2="70" stroke="#333" marker-end="url(#arrow)" />


<line x1="140" y1="120" x2="140" y2="160" stroke="#333" marker-end="url(#arrow)" />
<text x="230" y="140" font-size="10" text-anchor="middle">Elevate B</text>


<text x="130" y="180" font-size="14" font-weight="bold" text-anchor="middle">Stage 2: B Elevated</text>

<rect x="30" y="200" width="60" height="40" fill="#cde" stroke="#333" />

<text x="60" y="225" font-size="11" text-anchor="middle">Station A</text>

<rect x="110" y="200" width="60" height="40" fill="#cde" stroke="#333" />

<text x="140" y="225" font-size="11" text-anchor="middle">Station B</text>

<rect x="190" y="200" width="60" height="40" fill="#f66" stroke="#333" />

<text x="220" y="225" font-size="11" text-anchor="middle">Station C</text>

<text x="220" y="255" font-size="10" text-anchor="middle" fill="#900">New Constraint</text>

<line x1="90" y1="220" x2="108" y2="220" stroke="#333" marker-end="url(#arrow)" />

<line x1="170" y1="220" x2="188" y2="220" stroke="#333" marker-end="url(#arrow)" />


<line x1="220" y1="270" x2="220" y2="310" stroke="#333" marker-end="url(#arrow)" />
<text x="330" y="290" font-size="10" text-anchor="middle">Elevate C</text>


<text x="150" y="330" font-size="14" font-weight="bold" text-anchor="middle">Stage 3: Migrates to Market/Policy</text>

<rect x="30" y="350" width="60" height="40" fill="#cde" stroke="#333" />

<text x="60" y="375" font-size="11" text-anchor="middle">Station A</text>

<rect x="110" y="350" width="60" height="40" fill="#cde" stroke="#333" />

<text x="140" y="375" font-size="11" text-anchor="middle">Station B</text>

<rect x="190" y="350" width="60" height="40" fill="#cde" stroke="#333" />

<text x="220" y="375" font-size="11" text-anchor="middle">Station C</text>

<rect x="280" y="350" width="90" height="40" fill="#fa6" stroke="#333" />

<text x="325" y="375" font-size="10" text-anchor="middle">Market Demand</text>

<line x1="90" y1="370" x2="108" y2="370" stroke="#333" marker-end="url(#arrow)" />

<line x1="170" y1="370" x2="188" y2="370" stroke="#333" marker-end="url(#arrow)" />

<line x1="250" y1="370" x2="278" y2="370" stroke="#333" marker-end="url(#arrow)" />

</svg>

### Migration Detection Workflow

```mermaid
flowchart TD
    A[Constraint C1 elevated successfully] --> B{Is throughput T still capped?}
    B -- No, T rising freely --> C[Check buffer penetration data]
    C --> D{Sustained penetration at new resource C2?}
    D -- Yes, over multiple cycles --> E[Confirm C2 as new constraint]
    D -- No, transient/noisy --> F[Do NOT re-subordinate yet]
    F --> C
    E --> G[Restart Five Focusing Steps at C2]
    B -- Yes, still capped --> H[C1 not fully elevated; continue Step 4]
```

### Practical Symptoms of Undetected Migration

| Symptom | Likely Meaning |
| --- | --- |
| WIP inventory builds up at a station downstream of the old constraint | Constraint has migrated downstream; old subordination rules still throttling upstream flow incorrectly |
| Old constraint resource is now frequently idle | Old constraint has been successfully broken; system is not yet subordinated to the new one |
| Finished-goods inventory grows without corresponding sales growth | Constraint may have migrated to the market (demand constraint) |
| Approval delays or batch-size rules become the visible chokepoint | Constraint has migrated to a policy constraint, not a physical resource |
| Throughput plateaus despite elevated capacity everywhere in the physical flow | Strong signal of a non-physical (market or policy) constraint |

### Critique: Structural Limitations Raised in the Literature

- **Static snapshot bias**: TOC's identification step is often applied as a point-in-time diagnostic, but production systems are dynamic; demand mix, product routing, and machine degradation shift the constraint continuously in some environments (particularly high product-mix, low-volume manufacturing). Critics argue the Five Focusing Steps model assumes a slower cadence of change than some industries exhibit. [Inference] This criticism appears most applicable to environments with frequent product-mix changes and is less relevant to stable, high-volume flow lines.
- **Organizational fatigue**: Repeated re-subordination cycles (updating drum-buffer-rope schedules, retraining staff on new priority rules) impose a real change-management cost that pure throughput-accounting models do not capture in $T$, $I$, or $OE$ directly, since these are typically transitional costs rather than steady-state figures.
- **Ambiguity at the market-constraint boundary**: When a constraint migrates to the market, TOC's prescribed response shifts from operational (exploit/elevate a resource) to commercial (create new market segments, adjust pricing per market segmentation rules). This requires capabilities (marketing, segmentation strategy) outside the operational scope where TOC was originally developed, and critics note the methodology offers comparatively less concrete tooling for this case than for physical-resource constraints.
- **False elevation claims**: In practice, a resource may only be *partially* elevated — appearing to break the constraint under current demand and mix, but reverting to binding status under a different demand mix. Migration analysis conducted without stress-testing across demand scenarios can misidentify a temporarily-slack resource as permanently non-constraining.

### Mitigation Practices

- Maintain buffer-penetration monitoring (via Buffer Management) continuously rather than only during formal constraint-identification reviews, so migration is detected from trend data rather than anecdote.
- Before re-subordinating the whole system, verify migration persists across multiple planning cycles or demand scenarios, not a single day's data.
- Explicitly check whether the new limiting factor is a physical resource, a policy, or market demand, since the appropriate next step (Steps 2-4 of the Five Focusing Steps vs. a market/policy-specific response) differs by category.
- Preserve institutional documentation of the prior constraint's exploitation rules so they can be relaxed deliberately rather than left in place by inertia, since inertia becoming the new constraint is explicitly warned against in Goldratt's formulation of Step 5.

**Related Topics**

- Buffer Management and Buffer Penetration Analysis
- Policy Constraints vs. Physical Constraints
- Drum-Buffer-Rope Rescheduling After Elevation
- Market Constraints and Segmented Pricing under TOC
- The Five Focusing Steps in Dynamic, High-Mix Environments
- Throughput Accounting Formulas ($T$, $I$, $OE$) in Multi-Constraint Transitions