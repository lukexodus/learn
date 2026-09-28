## Hammer Blow and Swaying Couple

### Overview

Hammer blow and swaying couple are the two characteristic residual effects that arise from **partial balancing** of a locomotive's reciprocating masses using rotating counterweights fixed to the driving wheels. Because only a fraction of the reciprocating mass can be balanced by rotation without introducing new problems, the counterweight's own force splits into a useful horizontal cancelling component and an unwanted vertical component (hammer blow), while the residual uncancelled horizontal forces from multiple cylinders combine into a rocking moment (swaying couple). Both effects are direct consequences of the partial-balancing fraction $c$ chosen for the locomotive's driving wheels.

### Origin: The Partial Balancing Compromise

**Key Points**

- A locomotive cylinder's reciprocating mass $m$ produces a primary inertia force $F_P = m\omega^2 r\cos\theta$ acting purely along the horizontal line of stroke.
- A counterweight of mass $B$ at radius $b$ on the wheel, intended to cancel this force, itself produces a centrifugal force $B\omega^2 b$ that has **both** a horizontal component (useful, cancels part of $F_P$) and a vertical component (a byproduct, since the counterweight rotates through all angles, not just the horizontal ones).
- If a fraction $c$ of the reciprocating mass is chosen to be balanced (so that $Bb = c\,mr$), the counterweight's vertical component becomes the source of hammer blow, while the remaining $(1-c)$ fraction of the reciprocating force remains as unbalanced horizontal force feeding into the swaying couple when combined across multiple cylinders — this is the same partial-balancing trade-off underlying locomotive balancing in general, examined here specifically from the standpoint of these two named effects.

### Hammer Blow

**Key Points**

- **Definition**: Hammer blow is the maximum value of the **vertical** component of the counterweight's centrifugal force, which acts perpendicular to the line of stroke (i.e., in the plane of the wheel, along the direction of the rail-wheel contact).
- **Formula**: With balanced fraction $c$, reciprocating mass $m$, crank radius $r$, and angular velocity $\omega$:



  $$\text{Hammer Blow} = c\, m\,\omega^2 r$$
- This maximum occurs when the crank (and hence the counterweight) is at $\theta = 90°$ or $270°$ from the line of stroke — i.e., when the counterweight's centrifugal force points entirely vertically.
- **Physical effect**: Hammer blow **adds to** the static wheel load on one half-revolution and **subtracts from** it on the other half-revolution. If the hammer blow magnitude exceeds the static wheel load at the moment of subtraction, the wheel can momentarily lift clear of the rail — a phenomenon with direct implications for track damage, ride safety, and permissible operating speed.
- Since hammer blow scales with $\omega^2$, it becomes increasingly severe at higher rotational speeds, which historically limited the maximum safe speed of locomotives with a given balancing fraction and axle loading.
- **[Unverified]** Specific numerical limits on permissible hammer blow (typically expressed as a fraction of static wheel load) vary by railway administration, era, and track/axle specification, and should be confirmed against the relevant historical or regulatory standard rather than treated as a universal fixed value.

### Swaying Couple

**Key Points**

- **Definition**: The swaying couple (sometimes termed variation of tractive force in certain formulations) arises when the **residual, unbalanced horizontal forces** from two or more cylinders — each equal to $(1-c)\,m\omega^2 r\cos\theta_i$ for its own crank angle $\theta_i$ — act at different axial (longitudinal) positions along the locomotive, since the cylinders on either side of the locomotive are offset from one another along its length.
- Because these residual horizontal forces do not share a common line of action, their combination produces a net **moment (couple)** tending to rock or sway the locomotive body about a vertical axis, in addition to any net residual force.
- For the common two-cylinder locomotive arrangement with cranks at $90°$ to each other, the residual horizontal forces from the two cylinders are $90°$ out of phase; when combined with the axial spacing between the two cylinder centre-lines, the resulting couple has a magnitude that varies with crank angle and reaches characteristic peak values tied to that $90°$ phase relationship.
- **Physical effect**: Unlike hammer blow (a vertical, wheel-lifting concern), the swaying couple manifests as a **lateral rocking motion** of the locomotive, affecting ride quality and potentially inducing additional lateral loads at the wheel-rail interface, distinct from — but occurring simultaneously with — the vertical hammer-blow effect.

### The Central Trade-off Between the Two Effects

**Key Points**

- **Increasing** the balanced fraction $c$: reduces the residual horizontal force (and hence reduces the swaying couple) but **increases** the counterweight's vertical component (and hence increases hammer blow).
- **Decreasing** $c$: reduces hammer blow but leaves a larger residual horizontal unbalance, increasing the swaying couple.
- Because hammer blow addresses a **safety-critical** vertical wheel-lift concern while swaying couple addresses a **ride-quality/lateral-load** concern, locomotive designers historically selected $c$ as an engineering compromise — commonly citing values in the range where roughly half to two-thirds of the reciprocating mass is balanced — rather than optimizing either effect to zero at the expense of the other, since these two effects cannot both be eliminated simultaneously by adjusting $c$ alone.

### Worked Example

**Example**

A locomotive cylinder has reciprocating mass $m = 250$ kg, crank radius $r = 0.3$ m, and the wheels rotate at $\omega = 22$ rad/s. The designer balances a fraction $c = 0.5$ of the reciprocating mass.

**Step 1 — Hammer blow:**

$$\text{Hammer Blow} = c\,m\omega^2 r = 0.5 \times 250 \times 22^2 \times 0.3 = 18{,}150 \text{ N}$$

**Step 2 — Maximum residual horizontal force per cylinder** (feeding the swaying couple):

$$F_{H,\max} = (1-c)\,m\omega^2 r = 0.5 \times 250 \times 484 \times 0.3 = 18{,}150 \text{ N}$$

**Output**

With $c = 0.5$, the hammer blow and the maximum residual horizontal force per cylinder are numerically equal (both approximately 18.15 kN) — a direct consequence of choosing the balanced fraction at the midpoint, illustrating the symmetric nature of the trade-off at $c = 0.5$: neither the vertical (hammer blow) nor horizontal (swaying-couple-contributing) effect has been preferentially minimized at this particular choice of $c$.

### Effect Comparison Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 320">
<text x="80" y="20" font-size="14" font-weight="bold">Hammer Blow vs Swaying Couple (svg_diagram)</text>

<line x1="40" y1="220" x2="480" y2="220" stroke="black" stroke-width="3" />
<text x="440" y="240" font-size="10">Rail</text>
<circle cx="150" cy="160" r="55" fill="none" stroke="black" stroke-width="2" />
<text x="105" y="290" font-size="10">Wheel (hammer blow: vertical force variation)</text>
<line x1="150" y1="160" x2="150" y2="105" stroke="#d62728" stroke-width="3" />
<text x="155" y="100" font-size="9" fill="#d62728">Vertical component (up)</text>
<line x1="150" y1="220" x2="150" y2="105" stroke="#d62728" stroke-width="1" stroke-dasharray="3,2" />

<circle cx="380" cy="160" r="55" fill="none" stroke="black" stroke-width="2" />
<text x="330" y="290" font-size="10">Cylinder pair (swaying couple: lateral moment)</text>
<line x1="330" y1="160" x2="280" y2="160" stroke="#1f77b4" stroke-width="3" />
<text x="230" y="150" font-size="9" fill="#1f77b4">Force 1 (cyl A)</text>
<line x1="430" y1="160" x2="480" y2="160" stroke="#ff7f0e" stroke-width="3" />
<text x="440" y="150" font-size="9" fill="#ff7f0e">Force 2 (cyl B)</text>
<path d="M 300 100 A 100 100 0 0 1 460 100" fill="none" stroke="#2ca02c" stroke-width="2" stroke-dasharray="4,2" />
<text x="330" y="90" font-size="9" fill="#2ca02c">Rocking moment (couple)</text>
</svg>

### Analysis Flow

```mermaid
flowchart TD
    A[Locomotive cylinder: mass m, radius r, speed omega] --> B[Select balanced fraction c for counterweight sizing]
    B --> C[Counterweight force splits into horizontal and vertical components]
    C --> D[Vertical component: Hammer Blow = c times m omega^2 r]
    C --> E[Residual horizontal force per cylinder = 1 minus c times m omega^2 r cos theta]
    E --> F[Combine residual horizontal forces from multiple cylinders with axial offset]
    F --> G[Resultant: Swaying Couple, varies with crank phase between cylinders]
    D --> H{Hammer blow within safe wheel-load limit?}
    H -->|No| I[Reduce c]
    H -->|Yes| J{Swaying couple acceptable for ride quality?}
    J -->|No| K[Increase c]
    J -->|Yes| L[Balanced fraction c accepted as final compromise]
    I --> B
    K --> B
```

### Practical Considerations

- **[Inference]** Hammer blow is generally treated as the more safety-critical of the two effects historically, since exceeding it can cause momentary wheel-rail separation and consequent track damage or derailment risk, whereas swaying couple primarily affects ride comfort and lateral loading rather than posing an immediate wheel-lift hazard — though both were factors considered together in setting the balanced fraction for a given locomotive class.
- Both effects scale with $\omega^2$ (via the $m\omega^2 r$ term), meaning that increasing locomotive speed amplifies both hammer blow and the residual horizontal forces feeding the swaying couple simultaneously, tying maximum safe speed directly to the chosen value of $c$.
- Diesel and electric locomotives, which do not use reciprocating pistons driving rotating wheels through cranks in the same manner as steam locomotives, do not experience hammer blow or swaying couple in this form, situating this analysis specifically within the context of reciprocating steam traction.
- The swaying couple's dependence on cylinder crank phasing (commonly $90°$ for two-cylinder locomotives) means that the specific magnitude and phase of the couple is tied to that particular crank arrangement; a different crank phasing between cylinders would alter the couple's characteristics even for the same balanced fraction $c$.

### Next Steps

- Partial balancing of locomotives (broader treatment of the balancing procedure generating these two effects)
- Primary and secondary unbalanced forces (foundational reciprocating force theory)
- Balancing of multi-cylinder in-line engines (comparison case without the rotating-wheel constraint)
- Historical balance quality standards and permissible hammer blow limits
- Track and wheel-rail interaction under dynamic vertical loading