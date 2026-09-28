## Variation of Tractive Effort

### Overview

Variation of tractive effort is the fluctuation, over each crank revolution, of the net driving (propulsive) force delivered to the rails by a locomotive's cylinders, arising from the same partial-balancing analysis used for hammer blow and the swaying couple. While hammer blow concerns the *vertical* component of the counterweight's force and the swaying couple concerns the *moment* produced by axially-separated residual horizontal forces, variation of tractive effort concerns the *net horizontal* force itself — specifically, how the combined residual unbalanced horizontal forces from all cylinders change in magnitude as the crank rotates, causing the effective pull on the train to surge and ease rhythmically rather than remain constant.

### Physical Origin

**Key Points**

- Each cylinder's reciprocating mass produces a primary inertia force $F_P = m\omega^2 r\cos\theta$ acting along the horizontal line of stroke.
- When a fraction $c$ of this mass is balanced by a rotating counterweight, the **residual, unbalanced horizontal force** per cylinder is:



  $$F_{H,i} = (1-c)\,m\omega^2 r\cos\theta_i$$
- This residual horizontal force acts in the **same direction as the locomotive's motion** (along the rails), and therefore adds to or subtracts from the effective driving force transmitted to the wheels at any instant — unlike the swaying couple, which depends on the axial separation between cylinders and produces a rocking moment, variation of tractive effort depends only on the **algebraic sum** of the residual horizontal forces, irrespective of their axial location.
- For a locomotive with two cylinders at crank angles $\theta$ and $\theta + 90°$ (the standard phase offset), the combined residual horizontal force at any instant is:



  $$F_{H,\text{total}} = (1-c)\,m\omega^2 r\left[\cos\theta + \cos(\theta+90°)\right] = (1-c)\,m\omega^2 r\left[\cos\theta - \sin\theta\right]$$

### Maximum Variation in Tractive Effort

**Key Points**

Using the trigonometric identity $\cos\theta - \sin\theta = \sqrt{2}\cos(\theta + 45°)$, the combined residual force can be rewritten as:

$$F_{H,\text{total}} = \sqrt{2}\,(1-c)\,m\omega^2 r\cos(\theta + 45°)$$

- The **maximum variation of tractive effort** (i.e., the peak magnitude of this fluctuating residual force, representing the greatest swing above or below the mean tractive effort) is therefore:



  $$\text{Maximum Variation of Tractive Effort} = \sqrt{2}\,(1-c)\,m\omega^2 r$$
- This maximum occurs when $\theta + 45° = 0°$ or $180°$, i.e., at specific crank positions offset by $45°$ from the reference line of stroke — reflecting the influence of the $90°$ phase difference between the two cylinders.
- The factor $\sqrt{2}$ arises directly from combining two sinusoidal contributions in exact quadrature ($90°$ phase difference), which is a standard trigonometric consequence of the two-cylinder, $90°$-crank locomotive arrangement rather than an independently chosen design constant.

### Relationship to the Balanced Fraction $c$

**Key Points**

- Variation of tractive effort is **directly proportional to $(1-c)$**, the *un*balanced fraction of the reciprocating mass — meaning that as more of the reciprocating mass is balanced (larger $c$), the fluctuation in tractive effort decreases proportionally.
- This creates the same fundamental trade-off seen with hammer blow, but in the **opposite direction**: increasing $c$ **reduces** variation of tractive effort (smoother, more consistent pulling force) while **increasing** hammer blow (greater vertical wheel-rail force fluctuation).
- Because variation of tractive effort, hammer blow, and the swaying couple all depend on the same single design parameter $c$, but two of them (hammer blow, tractive effort variation) move in opposite directions as $c$ changes, the selection of $c$ for an actual locomotive represents a **three-way compromise** among these effects, not merely the two-way hammer-blow-versus-swaying-couple trade-off considered in isolation.

### Worked Example

**Example**

A locomotive has two cylinders with reciprocating mass $m = 280$ kg each, crank radius $r = 0.32$ m, cranks at $90°$ to each other, running at $\omega = 20$ rad/s. The balanced fraction is $c = 0.4$.

**Step 1 — Unbalanced fraction:**

$$1 - c = 1 - 0.4 = 0.6$$

**Step 2 — Base force term:**

$$m\omega^2 r = 280 \times 20^2 \times 0.32 = 35{,}840 \text{ N}$$

**Step 3 — Maximum variation of tractive effort:**

$$\text{Max Variation} = \sqrt{2} \times 0.6 \times 35{,}840 \approx 30{,}409 \text{ N}$$

**Output**

With $c = 0.4$, the tractive effort delivered to the rails fluctuates by up to approximately **30.4 kN** above and below its mean value over each revolution of the driving wheels — a substantial swing that would be reduced by increasing $c$, at the cost of a correspondingly increased hammer blow.

### Comparison of the Three Locomotive Balancing Effects

| Effect | Depends on | Direction with increasing $c$ | Nature of effect |
| --- | --- | --- | --- |
| **Hammer blow** | Balanced fraction $c$ (vertical component of counterweight) | Increases | Vertical, wheel-rail load fluctuation |
| **Swaying couple** | Residual $(1-c)$ horizontal forces + axial cylinder spacing | Decreases | Lateral rocking moment |
| **Variation of tractive effort** | Residual $(1-c)$ horizontal forces, summed algebraically (no axial dependence) | Decreases | Longitudinal pulling-force fluctuation |

### Tractive Effort Fluctuation Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 280">
<text x="80" y="20" font-size="14" font-weight="bold">Variation of Tractive Effort vs Crank Angle (svg_diagram)</text>
<line x1="40" y1="150" x2="450" y2="150" stroke="#999" stroke-width="1" />
<text x="455" y="155" font-size="10">theta</text>
<line x1="40" y1="50" x2="40" y2="250" stroke="#999" stroke-width="1" />
<text x="10" y="55" font-size="10">F_H</text>


<path d="M 40,90 C 111,90 111,210 182,210 S 253,90 253,90 S 324,210 396,210 S 467,90 467,90" fill="none" stroke="`#1f77b4`" stroke-width="2.5" />

<line x1="40" y1="150" x2="467" y2="150" stroke="#2ca02c" stroke-width="1" stroke-dasharray="4,2" />
<text x="380" y="145" font-size="9" fill="#2ca02c">Mean tractive effort</text>

<text x="35" y="270" font-size="9">0</text>

<text x="240" y="270" font-size="9">180 deg</text>

<text x="440" y="270" font-size="9">360 deg</text>

<line x1="150" y1="150" x2="150" y2="210" stroke="#d62728" stroke-width="1.5" />
<text x="155" y="185" font-size="9" fill="#d62728">Max variation</text>
</svg>

### Analysis Flow

```mermaid
flowchart TD
    A[Two cylinders, cranks 90 degrees apart, balanced fraction c] --> B[Residual horizontal force per cylinder = 1-c times m omega^2 r cos theta_i]
    B --> C[Sum residual forces algebraically across cylinders]
    C --> D[Combine using trig identity: cos theta minus sin theta equals sqrt2 cos theta plus 45]
    D --> E[Maximum Variation of Tractive Effort = sqrt2 times 1-c times m omega^2 r]
    E --> F{Compare against acceptable pulling-force smoothness target}
    F -->|Too high| G[Increase c to reduce variation, but check hammer blow impact]
    F -->|Acceptable| H[Retain current c value]
    G --> I[Re-evaluate hammer blow and swaying couple with new c]
```

### Practical Considerations

- **[Inference]** Because variation of tractive effort, hammer blow, and swaying couple all trace back to the single balanced-fraction parameter $c$, but pull in different (and partly opposing) directions, historical locomotive design practice generally treated the selection of $c$ as a holistic compromise across all three effects together, rather than optimizing any single one in isolation — the often-cited practical range for $c$ (roughly half to two-thirds of the reciprocating mass) reflects this combined consideration.
- The $\sqrt{2}$ factor specifically reflects the standard $90°$ two-cylinder crank arrangement; a locomotive with a different number of cylinders or a different crank phasing would combine the residual horizontal forces differently, and the maximum variation formula would need to be re-derived for that specific arrangement rather than assumed to retain the same $\sqrt{2}$ coefficient.
- Variation of tractive effort has a direct practical consequence for **drawbar pull consistency** and coupling/train dynamics, since a fluctuating pulling force is transmitted through the couplings to the train behind the locomotive, potentially inducing longitudinal "snatch" or slack-action effects in the train consist.
- **[Unverified]** Specific acceptable limits on tractive effort variation (as opposed to hammer blow, which has more commonly cited wheel-load-based limits) are less uniformly standardized in general references and should be confirmed against the specific locomotive class's design documentation if a precise numerical acceptance criterion is required.

### Next Steps

- Hammer blow and swaying couple (the two companion effects arising from the same partial-balancing parameter $c$)
- Partial balancing of locomotives (overall procedure generating all three effects)
- Primary and secondary unbalanced forces (foundational single-cylinder theory)
- Drawbar pull and train coupling dynamics under fluctuating tractive force
- Optimal selection criteria for the balanced fraction $c$ in locomotive design