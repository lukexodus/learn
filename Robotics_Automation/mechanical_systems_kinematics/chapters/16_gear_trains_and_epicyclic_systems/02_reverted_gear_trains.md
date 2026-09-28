## Reverted Gear Trains

### Overview

A reverted gear train is a compound gear train arranged so that the input and output shafts are **coaxial** — sharing the same centerline — despite the motion passing through one or more intermediate shafts offset from that centerline. This is a geometric constraint layered on top of the ratio behavior already established for compound gear trains (see simple and compound gear trains), and it is the configuration used whenever a design requires large speed reduction while keeping the input and output shaft aligned, such as in-line speed reducers, clocks, and coaxial gearboxes.

### Defining Geometric Constraint

**Key Points**

- In a standard (non-reverted) compound train, the input and output shafts are generally **not** coaxial, since each stage's center distance is set independently by its own pair of pitch radii, and these center distances do not need to align to any common axis.
- A reverted train imposes the requirement that the **sum of pitch radii (or center distance) of the first stage equals the sum of pitch radii (or center distance) of the second stage**, so that the input shaft axis and output shaft axis coincide:

$$R_1 + R_2 = R_3 + R_4$$

where $R_1, R_2$ are the pitch radii of the first meshing pair (input stage) and $R_3, R_4$ are the pitch radii of the second meshing pair (output stage), with gears 2 and 3 rigidly mounted on the same intermediate shaft.

- Equivalently, expressed in module and tooth count (assuming both stages share the same module $m$, a common but not universal simplification):

$$N_1 + N_2 = N_3 + N_4$$

- This coaxiality constraint is purely geometric and does not by itself determine the ratio; the ratio is still governed by the standard compound-train product-of-stage-ratios relationship. The constraint instead restricts *which combinations of tooth counts are physically permissible* for a given target ratio while maintaining coaxial input/output shafts.

### Ratio Relationship

For a two-stage reverted train (the most common configuration), with driver gears $N_1$ (input stage) and $N_3$ (output stage) on the intermediate shaft, meshing with driven gears $N_2$ and $N_4$ respectively:

$$\frac{\omega_{out}}{\omega_{in}} = \frac{N_1}{N_2} \times \frac{N_3}{N_4}$$

subject to the coaxiality constraint $N_1 + N_2 = N_3 + N_4$ (equal module case).

**Key Points**

- Because both the ratio equation and the coaxiality constraint must be satisfied simultaneously, designing a reverted gear train is a **constrained tooth-count selection problem**: not every combination of tooth counts achieving the desired ratio will also satisfy coaxiality, so tooth counts must be solved for (or iterated) to satisfy both conditions at once.
- If the two stages are permitted to use **different modules**, the coaxiality constraint becomes $m_1(N_1 + N_2) = m_2(N_3 + N_4)$, which relaxes the tooth-count-only constraint and gives designers an additional degree of freedom to hit both the target ratio and coaxiality simultaneously — a technique commonly used when equal-module tooth-count solutions do not exist or produce impractical tooth counts (e.g., too small to avoid interference, per interference and its avoidance).

### Design Procedure

1. Determine the required overall ratio $\dfrac{\omega_{out}}{\omega_{in}}$.
2. Select a target split of the overall ratio between the two stages (commonly chosen close to equal, i.e., each stage handling roughly the square root of the overall ratio, to balance tooth counts and stress between stages, though this is a design heuristic rather than a strict requirement).
3. Propose tentative tooth counts $N_1, N_2$ for the input stage achieving its target sub-ratio.
4. Check the coaxiality constraint: compute $N_1 + N_2$, then search for $N_3, N_4$ satisfying both the required output-stage sub-ratio **and** $N_3 + N_4 = N_1 + N_2$ (equal-module case).
5. If no integer solution exists for equal module, consider differing modules between stages, or adjust the stage ratio split and retry from step 2.
6. Verify each stage individually against interference/undercutting minimum tooth count criteria (see interference and its avoidance), since satisfying coaxiality does not guarantee either stage's tooth counts are individually free of interference.
7. Verify contact ratio for each stage per standard procedure (see contact ratio calculations).

### Worked Example

Given: A reverted gear train is required with an overall ratio of $\dfrac{\omega_{out}}{\omega_{in}} = \dfrac{1}{9}$ (a $9:1$ reduction), using equal module on both stages, with each stage handling an equal $3:1$ sub-ratio ($3 \times 3 = 9$).

**Step 1 — Input stage ($3:1$):** Try $N_1 = 20$, $N_2 = 60$ (ratio $20/60 = 1/3$). Sum: $N_1 + N_2 = 80$.

**Step 2 — Output stage ($3:1$), constrained to sum to 80:** Need $N_3 + N_4 = 80$ with $N_3/N_4 = 1/3$. Setting $N_4 = 3N_3$: $N_3 + 3N_3 = 80 \Rightarrow 4N_3 = 80 \Rightarrow N_3 = 20$, $N_4 = 60$.

**Output:** $N_1 = 20$, $N_2 = 60$, $N_3 = 20$, $N_4 = 60$ — in this particular symmetric case, both stages turn out identical, which satisfies coaxiality trivially ($80 = 80$) and gives the required overall ratio: $\dfrac{1}{3}\times\dfrac{1}{3} = \dfrac{1}{9}$.

**Illustrating the general (asymmetric) case:** Suppose instead the input stage uses $N_1 = 15$, $N_2 = 45$ (ratio $1/3$, sum $= 60$). The output stage must also sum to $60$ while achieving the remaining $1/3$ ratio needed for the overall $1/9$: setting $N_4 = 3N_3$, then $N_3 + 3N_3 = 60 \Rightarrow N_3 = 15$, $N_4 = 45$ — again symmetric in this case because both stages were assigned equal sub-ratios. [Inference] A genuinely asymmetric stage-ratio split (e.g., input stage $1:2$, output stage $1:4.5$ to still total $1:9$) will generally require solving the coaxiality equation with unequal $N_1+N_2$ and $N_3+N_4$ targets reconciled via differing module, since equal-module solutions do not always exist for arbitrary asymmetric ratio splits — this should be verified numerically for the specific asymmetric split chosen rather than assumed to resolve to integers automatically.

### Diagram: Reverted Train Coaxial Arrangement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 320">
<text x="340" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Reverted Gear Train — Coaxial Input/Output (svg_diagram)</text>

<line x1="80" y1="160" x2="600" y2="160" stroke="#999" stroke-width="1" stroke-dasharray="5,3" />
<text x="340" y="300" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#555">Common centerline: input and output shafts coaxial</text>

<circle cx="120" cy="160" r="28" fill="none" stroke="#2266cc" stroke-width="2" />
<text x="120" y="165" font-size="9" text-anchor="middle" font-family="sans-serif">N1 (input)</text>
<text x="120" y="120" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#2266cc">Input shaft</text>

<circle cx="270" cy="160" r="80" fill="none" stroke="#333" stroke-width="2" />
<text x="270" y="105" font-size="9" text-anchor="middle" font-family="sans-serif">N2</text>
<circle cx="270" cy="160" r="30" fill="none" stroke="#333" stroke-width="2" stroke-dasharray="3,2" />
<text x="270" y="185" font-size="9" text-anchor="middle" font-family="sans-serif">N3</text>
<text x="270" y="260" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#555">Intermediate (offset) shaft</text>

<circle cx="480" cy="160" r="100" fill="none" stroke="#cc4422" stroke-width="2" />
<text x="480" y="80" font-size="9" text-anchor="middle" font-family="sans-serif">N4 (output)</text>
<text x="480" y="120" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#cc4422">Output shaft — same centerline as input</text>

<path d="M 120,60 Q 300,20 480,60" fill="none" stroke="#118844" stroke-width="1.5" />
<text x="300" y="45" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#118844">R1+R2 = R3+R4 → axes align</text>
</svg>

### Reverted Train Design Flow

```mermaid
flowchart TD
    A[Define overall required ratio] --> B[Select stage ratio split between input and output stages]
    B --> C[Propose N1, N2 for input stage achieving its sub-ratio]
    C --> D[Compute sum N1 + N2]
    D --> E[Search N3, N4 for output stage achieving its sub-ratio with N3+N4 = N1+N2]
    E --> F{Integer solution found with equal module?}
    F -->|Yes| G[Check each stage for interference/undercutting minimum tooth count]
    F -->|No| H[Consider differing module between stages, or revise stage ratio split]
    H --> C
    G --> I[Check contact ratio for each stage]
    I --> J{All checks satisfied?}
    J -->|Yes| K[Reverted train design complete]
    J -->|No| C
```

### Applications

**Key Points**

- **In-line speed reducers:** Reverted trains are the standard configuration wherever a gearbox must present a coaxial input and output shaft in a compact housing, such as many industrial gear reducers and gearmotors.
- **Clockwork and instrument gearing:** Historically, reverted trains allowed clock movements to place hour, minute, and (where present) second hands on a common coaxial arbor despite the underlying gear train requiring multiple stages to achieve the necessary large ratio (e.g., $12:1$ or $60:1$ reductions between hand shafts).
- **Automotive and machine tool coaxial gearboxes:** Wherever packaging requires the output to emerge along the same line as the input (rather than offset), reverted train geometry is the direct solution, as an alternative to epicyclic (planetary) arrangements which achieve coaxiality through a different mechanism (see epicyclic (planetary) gear train kinematics).

**Conclusion**

Reverted gear trains extend the compound gear train's multiplicative ratio behavior with an added geometric constraint — equal center distance (or pitch-radius sum) between the input and output stages — to achieve a coaxial input/output shaft arrangement; satisfying both the ratio requirement and the coaxiality constraint simultaneously is a constrained design problem that may require iterating tooth counts, adjusting the stage ratio split, or introducing differing modules between stages when an equal-module integer solution does not exist.

**Next Steps**

- Epicyclic (planetary) gear trains as an alternative method of achieving coaxial input/output with different kinematic and packaging trade-offs
- Differing-module reverted train design when equal-module coaxiality solutions do not exist
- Gear train efficiency losses across multiple stages in reverted configurations
- Torque and load distribution on the intermediate (offset) shaft in a reverted train
- Clock and instrument gear train design conventions for reverted arrangements