## Reversible Inhibition

### Overview

Reversible inhibition occurs when an inhibitor binds an enzyme through non-covalent interactions (hydrogen bonds, ionic interactions, hydrophobic contacts), allowing the enzyme-inhibitor complex to dissociate and restore full enzymatic activity. This contrasts with irreversible inhibition, where covalent modification permanently inactivates the enzyme. Reversible inhibitors are classified by where they bind relative to the substrate and how their binding affects $K_M$ and $V_{max}$.

### Competitive Inhibition

The inhibitor competes directly with substrate for binding at the active site, typically due to structural similarity to the substrate.

$$E + I \underset{}{\overset{K_i}{\rightleftharpoons}} EI \quad (\text{EI does not proceed to product})$$

- Binds only free enzyme (E), not the ES complex
- Effect can be overcome by sufficiently increasing $[S]$, since substrate and inhibitor compete for the same site
- **Kinetic signature**: $K_M$ increases (apparent $K_M^{app} = K_M(1 + [I]/K_i)$); $V_{max}$ unchanged
- Classic example: Malonate competitively inhibits succinate dehydrogenase due to structural resemblance to succinate

### Noncompetitive Inhibition

The inhibitor binds at a site distinct from the active site (an allosteric site), with equal affinity for both free enzyme (E) and the enzyme-substrate complex (ES).

$$E + I \rightleftharpoons EI \qquad ES + I \rightleftharpoons ESI$$

- Does not block substrate binding, but the ESI complex is catalytically inactive (or reduced in activity)
- Effect cannot be overcome by increasing $[S]$, since the inhibitor does not compete for the active site
- **Kinetic signature**: $V_{max}$ decreases; $K_M$ unchanged (in the "pure" noncompetitive case, where $K_i = K_i'$)
- Often works by inducing a conformational change that impairs catalysis without blocking binding

### Uncompetitive Inhibition

The inhibitor binds only to the enzyme-substrate complex (ES), not free enzyme.

$$ES + I \underset{}{\overset{K_i'}{\rightleftharpoons}} ESI \quad (\text{ESI is catalytically inactive})$$

- Requires substrate to be bound first, often because inhibitor binding site is only exposed/formed after a substrate-induced conformational change
- **Kinetic signature**: Both $K_M$ and $V_{max}$ decrease, by the same factor $(1 + [I]/K_i')$, so the ratio $V_{max}/K_M$ remains constant
- Increasing $[S]$ paradoxically increases inhibitor binding (more ES available to bind I), so this inhibition cannot be overcome by raising substrate concentration
- Common in multi-substrate enzyme systems

### Mixed Inhibition

The inhibitor can bind both free enzyme and the ES complex, but with different affinities ($K_i \neq K_i'$).

- General case that encompasses competitive ($K_i' \rightarrow \infty$) and pure noncompetitive ($K_i = K_i'$) as special cases
- **Kinetic signature**: Both $K_M$ and $V_{max}$ change, but not proportionally
- $K_M^{app}$ may increase or decrease depending on the relative magnitude of $K_i$ vs $K_i'$

### Summary Table of Kinetic Effects

| Inhibition Type | Binds E | Binds ES | Effect on $K_M$ | Effect on $V_{max}$ | Overcome by [S]↑? |
| --- | --- | --- | --- | --- | --- |
| Competitive | Yes | No | Increases | Unchanged | Yes |
| Noncompetitive (pure) | Yes | Yes (equal affinity) | Unchanged | Decreases | No |
| Uncompetitive | No | Yes | Decreases | Decreases | No |
| Mixed | Yes | Yes (unequal affinity) | Increases or decreases | Decreases | No |

### Modified Michaelis-Menten Equations

General form incorporating inhibition terms $\alpha = 1 + [I]/K_i$ and $\alpha' = 1 + [I]/K_i'$:

$$v_0 = \frac{V_{max}[S]}{\alpha K_M + \alpha'[S]}$$

- Competitive: $\alpha' = 1$
- Uncompetitive: $\alpha = 1$
- Noncompetitive (pure): $\alpha = \alpha'$
- Mixed: $\alpha \neq \alpha' \neq 1$

### Worked Example: Competitive Inhibition Calculation

An enzyme has $K_M = 10\ \mu M$ and $V_{max} = 100\ \mu M/min$ in the absence of inhibitor. A competitive inhibitor is added at $[I] = 20\ \mu M$ with $K_i = 5\ \mu M$.

$$K_M^{app} = K_M\left(1+\frac{[I]}{K_i}\right) = 10\left(1+\frac{20}{5}\right) = 10 \times 5 = 50\ \mu M$$

$V_{max}$ remains 100 µM/min. At $[S] = 10\ \mu M$ (originally equal to $K_M$), the inhibited velocity is:

$$v_0 = \frac{100 \times 10}{50+10} = \frac{1000}{60} \approx 16.7\ \mu M/min$$

compared to the uninhibited rate of 50 µM/min at that same $[S]$ — a substantial reduction, illustrating that competitive inhibition strongly suppresses rate at sub-saturating $[S]$ even though $V_{max}$ itself is theoretically unchanged.

### Mermaid: Inhibitor Binding Site Logic

```mermaid
flowchart TD
    A[Reversible Inhibitor] --> B{Binds which species?}
    B -->|Free E only| C[Competitive]
    B -->|Both E and ES equally| D[Noncompetitive - pure]
    B -->|ES only| E[Uncompetitive]
    B -->|Both E and ES, unequal affinity| F[Mixed]
    C --> G[Km up, Vmax unchanged]
    D --> H[Km unchanged, Vmax down]
    E --> I[Km down, Vmax down, proportionally]
    F --> J[Km and Vmax both change, non-proportionally]
```

<svg_diagram_placeholder>

<svg width="680" height="320" viewBox="0 0 680 320" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold">Reversible Inhibition: Binding Sites (svg_diagram)</text>
<rect x="40" y="60" width="160" height="200" rx="10" fill="#f8f9fa" stroke="#333" stroke-width="1.5"/>
<text x="120" y="45" text-anchor="middle" font-size="12" font-weight="bold">Competitive</text>
<circle cx="120" cy="150" r="35" fill="#e8f0fe" stroke="#4285f4"/>
<text x="120" y="155" text-anchor="middle" font-size="10">Active Site</text>
<text x="120" y="200" text-anchor="middle" font-size="10">I competes with S</text>
<rect x="260" y="60" width="160" height="200" rx="10" fill="#f8f9fa" stroke="#333" stroke-width="1.5"/>
<text x="340" y="45" text-anchor="middle" font-size="12" font-weight="bold">Noncompetitive</text>
<circle cx="310" cy="150" r="30" fill="#e8f0fe" stroke="#4285f4"/>
<text x="310" y="155" text-anchor="middle" font-size="9">Active</text>
<circle cx="380" cy="150" r="25" fill="#fce8e6" stroke="#ea4335"/>
<text x="380" y="155" text-anchor="middle" font-size="8">Allosteric</text>
<rect x="480" y="60" width="160" height="200" rx="10" fill="#f8f9fa" stroke="#333" stroke-width="1.5"/>
<text x="560" y="45" text-anchor="middle" font-size="12" font-weight="bold">Uncompetitive</text>
<circle cx="530" cy="150" r="25" fill="#e6f4ea" stroke="#34a853"/>
<text x="530" y="155" text-anchor="middle" font-size="8">E-S</text>
<circle cx="590" cy="150" r="22" fill="#fce8e6" stroke="#ea4335"/>
<text x="590" y="155" text-anchor="middle" font-size="8">I (post-S)</text>
</svg>

### Clinical and Pharmacological Relevance

Reversible inhibition underlies the mechanism of many pharmaceuticals, since reversibility allows dose-titratable, temporary modulation rather than permanent inactivation:

- Statins competitively inhibit HMG-CoA reductase
- Methotrexate competitively inhibits dihydrofolate reductase
- Many protease inhibitors (e.g., in antiviral therapy) act competitively or as mixed inhibitors

[Inference] The clinical preference for reversible over irreversible inhibitors in most chronic-use drugs generally reflects a desire for controllable, adjustable pharmacodynamics rather than a universal pharmacological superiority, since irreversible inhibitors remain appropriate in specific contexts (e.g., aspirin's irreversible COX inhibition).

### Related Topics

- Irreversible Inhibition and Covalent Enzyme Inactivation
- Lineweaver-Burk Analysis
- Michaelis-Menten Kinetics
- Allosteric Enzymes and the Hill Equation
- Enzyme-Drug Interactions and Pharmacokinetics
- Catalytic Mechanisms