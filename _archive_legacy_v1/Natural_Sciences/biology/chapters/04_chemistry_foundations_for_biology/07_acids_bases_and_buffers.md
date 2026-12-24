## Acids, Bases, and Buffers


### Overview

Acid-base chemistry governs the proton (H$^+$) transfer reactions that determine the ionization state of countless biological molecules — amino acid side chains, nucleotide bases, phosphate groups — and thereby their charge, structure, and function. Because enzyme activity, protein folding, and nucleic acid stability are all exquisitely sensitive to pH, biological systems have evolved sophisticated buffering mechanisms to resist pH changes. This topic covers the quantitative framework (pH, $pK_a$, the Henderson-Hasselbalch equation) underlying acid-base behavior and buffer function in physiological contexts.

### Acid-Base Definitions

**Key Points**

- **Brønsted-Lowry definition** (the standard framework for biological chemistry): an **acid** is a proton (H$^+$) donor; a **base** is a proton acceptor.
- Every Brønsted-Lowry acid has a **conjugate base** (the species remaining after proton donation), and every base has a **conjugate acid** (the species formed after proton acceptance).
- **Lewis definition** (broader, less commonly emphasized in introductory biology): an acid is an electron pair acceptor; a base is an electron pair donor. Relevant for understanding metal ion coordination chemistry in metalloenzymes but less central to routine physiological acid-base discussion.

$$\text{HA} \rightleftharpoons \text{H}^+ + \text{A}^-$$

(HA = acid; A$^-$ = conjugate base)

### The Water Ionization Equilibrium and pH

**Key Points**

- Water undergoes slight autoionization: $\text{H}_2\text{O} \rightleftharpoons \text{H}^+ + \text{OH}^-$, characterized by the ion product constant $K_w = [\text{H}^+][\text{OH}^-] = 1.0 \times 10^{-14}$ at 25°C.
- **pH** is defined as the negative base-10 logarithm of hydrogen ion concentration:

$$\text{pH} = -\log_{10}[\text{H}^+]$$

- In pure water at 25°C, $[\text{H}^+] = [\text{OH}^-] = 1.0 \times 10^{-7}$ M, giving pH = 7 (neutral).
- The pH scale is logarithmic: each one-unit change represents a 10-fold change in $[\text{H}^+]$.

**Example**



```
[H+] = 1 x 10^-3 M  -> pH = 3  (acidic; e.g., gastric acid environment ~1-3)
[H+] = 1 x 10^-7 M  -> pH = 7  (neutral; pure water)
[H+] = 1 x 10^-9 M  -> pH = 9  (basic/alkaline)

A solution at pH 3 has 10,000-fold higher [H+] than a solution
at pH 7 (a difference of 4 pH units = 10^4-fold concentration difference).
```

### Strong vs. Weak Acids and Bases

**Key Points**

- **Strong acids/bases** dissociate essentially completely in water (e.g., HCl, NaOH); relatively uncommon in direct biological relevance, though gastric HCl is a notable physiological example.
- **Weak acids/bases** dissociate only partially, establishing an equilibrium between the protonated and deprotonated (or unprotonated and protonated, for bases) forms; the vast majority of biologically relevant acid-base chemistry (amino acid side chains, phosphate groups, carbonic acid/bicarbonate) involves weak acids and bases.
- The **acid dissociation constant** ($K_a$) quantifies the equilibrium position for a weak acid's dissociation:

$$K_a = \frac{[\text{H}^+][\text{A}^-]}{[\text{HA}]}$$

- $pK_a = -\log_{10}(K_a)$; a lower $pK_a$ indicates a stronger acid (dissociates more readily, higher $K_a$).

### The Henderson-Hasselbalch Equation

**Key Points**

- Derived directly from the $K_a$ expression, this equation is the central quantitative tool for relating pH, $pK_a$, and the ratio of conjugate base to acid:

$$\text{pH} = pK_a + \log_{10}\left(\frac{[\text{A}^-]}{[\text{HA}]}\right)$$

- When pH = $pK_a$, the equation shows $\log([\text{A}^-]/[\text{HA}]) = 0$, meaning $[\text{A}^-] = [\text{HA}]$ — the acid and conjugate base are present in equal concentrations at this specific pH.
- The equation directly predicts a functional group's approximate ionization state at any given pH once its $pK_a$ is known.

**Example**



```
Acetic acid, pKa = 4.76
At pH = 7.4 (physiological pH):

pH = pKa + log([A-]/[HA])
7.4 = 4.76 + log([A-]/[HA])
2.64 = log([A-]/[HA])
[A-]/[HA] = 10^2.64 ≈ 437

This means at pH 7.4, the deprotonated (conjugate base) form
outnumbers the protonated (acid) form by roughly 437:1 -- i.e.,
the acid is essentially fully (>99.7%) deprotonated at physiological pH.
```

### Titration Curve (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 380">
<text x="310" y="25" text-anchor="middle" font-size="16" font-weight="bold">Titration Curve of a Weak Acid (svg_diagram)</text>
<line x1="70" y1="330" x2="570" y2="330" stroke="black" stroke-width="2" />
<line x1="70" y1="330" x2="70" y2="50" stroke="black" stroke-width="2" />
<text x="320" y="360" text-anchor="middle" font-size="13">Volume of Base Added (equivalents)</text>
<text x="30" y="190" text-anchor="middle" font-size="13" transform="rotate(-90 30 190)">pH</text>
<path d="M 90 300 C 150 280, 180 220, 220 190 C 260 170, 280 165, 320 160 C 360 155, 380 150, 420 120 C 460 90, 480 70, 520 60" stroke="#2563eb" stroke-width="3" fill="none" />
<line x1="70" y1="160" x2="570" y2="160" stroke="#999" stroke-dasharray="4,3" />
<text x="580" y="164" font-size="11">pKa</text>
<line x1="320" y1="160" x2="320" y2="330" stroke="#dc2626" stroke-dasharray="3,2" />
<text x="320" y="350" text-anchor="middle" font-size="11" fill="#dc2626">0.5 equivalents (buffer region midpoint)</text>
<rect x="220" y="165" width="200" height="20" fill="#93c5fd" opacity="0.4" />
<text x="320" y="205" text-anchor="middle" font-size="11">Buffering region (flattest slope)</text>
<circle cx="90" cy="300" r="4" fill="#dc2626" />
<text x="90" y="295" font-size="10" fill="#dc2626">Start (mostly HA)</text>
<circle cx="520" cy="60" r="4" fill="#16a34a" />
<text x="500" y="45" font-size="10" fill="#16a34a">Equivalence point</text>
</svg>

The flattest region of the titration curve — where pH changes least per unit of added acid/base — occurs near pH = $pK_a$, defining the pH range over which a weak acid/conjugate base pair functions as an effective buffer.

### Buffers

**Key Points**

- A **buffer** is a solution containing a weak acid and its conjugate base (or a weak base and its conjugate acid) in comparable concentrations, which resists changes in pH upon addition of small amounts of strong acid or base.
- Buffering works because added H$^+$ is absorbed by the conjugate base component (converting it to the weak acid form), while added OH$^-$ is neutralized by the weak acid component (converting it to the conjugate base form, and forming water) — in both cases, the ratio of $[\text{A}^-]/[\text{HA}]$ shifts only modestly, so pH (governed by the log of that ratio) changes only modestly.
- A buffer is most effective within approximately **1 pH unit of its $pK_a$** (i.e., pH range $\approx pK_a \pm 1$), where both the acid and conjugate base forms are present in appreciable concentration; buffering capacity is maximal exactly at pH = $pK_a$.
- **Buffering capacity**: the amount of acid or base a buffer can absorb before pH changes substantially; increases with the total concentration of the buffering species.

```mermaid
flowchart TD
    A[Buffer: weak acid HA + conjugate base A-] --> B{Strong acid added: extra H+}
    A --> C{Strong base added: extra OH-}
    B --> D[H+ absorbed by A- -> forms more HA]
    C --> E[OH- neutralized by HA -> forms more A- + H2O]
    D --> F[Ratio A-/HA shifts modestly -> pH changes only slightly]
    E --> F
```

### The Bicarbonate Buffer System (Blood pH Regulation)

**Key Points**

- The primary extracellular buffer system maintaining human blood pH within its tightly regulated physiological range (approximately 7.35–7.45).
- Involves an equilibrium between dissolved CO$_2$, carbonic acid ($\text{H}_2\text{CO}_3$), and bicarbonate ($\text{HCO}_3^-$):

$$\text{CO}_2 + \text{H}_2\text{O} \rightleftharpoons \text{H}_2\text{CO}_3 \rightleftharpoons \text{H}^+ + \text{HCO}_3^-$$

- Uniquely among physiological buffers, this system is an **open system**: CO$_2$ can be adjusted by the respiratory system (via ventilation rate, altering how much CO$_2$ is exhaled) and $\text{HCO}_3^-$ can be adjusted by the renal system (via bicarbonate reabsorption/excretion), giving the body two independent physiological control mechanisms in addition to the passive chemical buffering itself.
- The Henderson-Hasselbalch equation applied to this system (using the apparent $pK_a$ of carbonic acid, approximately 6.1 under physiological conditions):

$$\text{pH} = 6.1 + \log_{10}\left(\frac{[\text{HCO}_3^-]}{[\text{CO}_2]_{\text{dissolved}}}\right)$$

**Example**



```
Normal physiological values (approximate):
  [HCO3-] ≈ 24 mM
  [CO2]dissolved ≈ 1.2 mM

pH = 6.1 + log10(24/1.2) = 6.1 + log10(20) = 6.1 + 1.3 = 7.4

This matches normal physiological blood pH (~7.4), despite the
system's pKa (6.1) being noticeably distant from the operating pH --
the bicarbonate system compensates for this via a very high ratio of
[HCO3-] to [CO2] and, critically, via active physiological regulation
(respiratory and renal control) rather than passive buffering alone.
```

[Inference] Although 6.1 is more than one pH unit from 7.4 (outside the "ideal" passive buffering range typically cited for chemical buffers), the bicarbonate system remains physiologically effective specifically because it is an open system with active regulatory control (adjusting CO2 via ventilation and HCO3- via renal excretion), which compensates for what would otherwise be a suboptimal buffering pKa in a closed system.

### Acid-Base Imbalances (Clinical Context)

| Condition | Primary Cause | pH Direction | Mechanism |
| --- | --- | --- | --- |
| Respiratory acidosis | Hypoventilation (CO2 retention) | Decreased | Excess CO2 shifts equilibrium toward more H+ |
| Respiratory alkalosis | Hyperventilation (excess CO2 loss) | Increased | Reduced CO2 shifts equilibrium away from H+ |
| Metabolic acidosis | Excess acid production/HCO3- loss (e.g., ketoacidosis, diarrhea) | Decreased | Direct H+ increase or HCO3- depletion |
| Metabolic alkalosis | Excess acid loss/HCO3- gain (e.g., prolonged vomiting) | Increased | Direct H+ decrease or HCO3- excess |

[Unverified] Precise clinical reference ranges and compensatory mechanism details vary by physiological context and are properly the subject of dedicated physiology/clinical coursework; the table above summarizes the general chemical logic rather than exhaustive clinical diagnostic criteria.

### Other Important Physiological Buffer Systems

| Buffer System | Location/Context | Key Components |
| --- | --- | --- |
| Phosphate buffer | Intracellular fluid, renal tubules | $\text{H}_2\text{PO}_4^-$ / $\text{HPO}_4^{2-}$ (apparent $pK_a \approx 6.8$, well-suited to intracellular pH near 7.0-7.2) |
| Protein buffer (including hemoglobin) | Intracellular and blood plasma | Histidine imidazole side chains (apparent $pK_a$ near physiological pH, ~6.0), amino/carboxyl termini |
| Bicarbonate buffer | Blood plasma, extracellular fluid | $\text{CO}_2$ / $\text{H}_2\text{CO}_3$ / $\text{HCO}_3^-$ |

Histidine's imidazole side chain is particularly important as a physiological buffer component precisely because its $pK_a$ (approximately 6.0, though shifted by local protein environment) lies closest to physiological pH among the standard amino acid side chains, giving it the greatest buffering capacity of any amino acid at physiological pH.

### Amino Acid Side Chain Ionization ($pK_a$ Values)

| Ionizable Group | Approximate $pK_a$ | Charge Below $pK_a$ | Charge Above $pK_a$ |
| --- | --- | --- | --- |
| Alpha-carboxyl (backbone) | ~2.0 | Neutral (protonated) | Negative |
| Aspartate/Glutamate side chain | ~3.9 / 4.1 | Neutral | Negative |
| Histidine side chain | ~6.0 | Positive | Neutral |
| Alpha-amino (backbone) | ~9.0 | Positive | Neutral |
| Cysteine side chain | ~8.3 | Neutral | Negative |
| Tyrosine side chain | ~10.5 | Neutral | Negative |
| Lysine side chain | ~10.5 | Positive | Neutral |
| Arginine side chain | ~12.5 | Positive | Neutral |

[Inference] These are approximate reference values for isolated free amino acids in aqueous solution; actual $pK_a$ values for the same side chain within a folded protein can shift substantially (by one or more full pH units in some documented cases) depending on the local electrostatic and hydrogen-bonding microenvironment, which is functionally important in enzyme catalytic mechanisms that rely on precisely tuned side-chain ionization states.

### Titrating a Polyprotic Molecule: Amino Acids

**Key Points**

- Amino acids possess at least two ionizable groups (alpha-amino and alpha-carboxyl), and often a third in the side chain, making them **polyprotic** acids with multiple $pK_a$ values and multiple corresponding buffering regions.
- The **isoelectric point (pI)** is the pH at which a molecule carries zero net charge; for a simple amino acid with two ionizable groups, it is calculated as the average of the two $pK_a$ values flanking the neutral (zwitterionic) form.

$$pI = \frac{pK_{a1} + pK_{a2}}{2}$$

**Example**



```
Glycine: pKa1 (alpha-COOH) = 2.34, pKa2 (alpha-NH3+) = 9.60
pI = (2.34 + 9.60) / 2 = 5.97

At pH < 2.34: fully protonated, net charge +1
At pH between 2.34 and 9.60: zwitterion, net charge 0 (dominant form at physiological pH)
At pH > 9.60: fully deprotonated, net charge -1

For an amino acid with an additional ionizable side chain (e.g.,
aspartate, pKa side chain ≈ 3.9), the pI calculation instead averages
the two pKa values that flank the zero-net-charge species specifically
(not simply the two "outermost" pKa values) -- for acidic amino acids
this is typically pKa1 and the side-chain pKa; for basic amino acids
it is typically the side-chain pKa and pKa2.
```

This pI concept underlies **isoelectric focusing**, a laboratory technique separating proteins by their isoelectric point in a pH gradient, and explains why proteins have minimal solubility and tend to precipitate at their pI (net charge = 0 minimizes electrostatic repulsion between protein molecules).

### Common Pitfalls and Misconceptions

1. **Confusing $pK_a$ with pH**: $pK_a$ is an intrinsic property of a specific ionizable group (the pH at which that group is 50% ionized), while pH describes the actual solution condition; a molecule's ionization state at a given pH depends on the relationship between the two, not on either value alone.
2. **Assuming a buffer works at any pH**: buffering capacity is effective only within approximately $pK_a \pm 1$; outside this range, the buffer's capacity to resist pH change drops off sharply, since one of the two conjugate species becomes vanishingly small in concentration.
3. **Treating bicarbonate as a "weak" buffer because its $pK_a$ (6.1) is far from blood pH (7.4)**: this overlooks the bicarbonate system's unique status as an open, physiologically regulated system, distinct from simple closed-system chemical buffers — its effectiveness comes substantially from active respiratory/renal regulation, not solely passive chemical buffering capacity.
4. **Using free-amino-acid $pK_a$ values without qualification for buried or active-site residues in folded proteins**: local protein microenvironment can shift a side chain's effective $pK_a$ substantially from its free-amino-acid reference value, which is often functionally essential (e.g., in enzyme catalytic triads).
5. **Miscalculating pI for amino acids with a side-chain ionizable group**: the correct calculation averages the two $pK_a$ values that flank the neutral species specifically, not simply the highest and lowest $pK_a$ values of the molecule.

**Conclusion**

Acid-base chemistry, formalized through pH, $pK_a$, and the Henderson-Hasselbalch equation, governs the protonation state of nearly every ionizable group in biological systems — amino acid side chains, nucleotide bases, and metabolic intermediates — and thereby their charge, solubility, and function. Buffers, composed of a weak acid and its conjugate base, resist pH change most effectively within one pH unit of their $pK_a$, a principle underlying both laboratory buffer selection and the physiological bicarbonate, phosphate, and protein buffer systems that maintain the narrow pH ranges required for enzyme function and cellular homeostasis. The bicarbonate system's dependence on active respiratory and renal regulation, rather than passive chemical buffering alone, illustrates how physiological pH control extends beyond simple equilibrium chemistry into integrated organ-system regulation.

**Related Topics**

- Amino Acid Structure and Classification
- Functional Groups
- Chemical Equilibrium and Reaction Kinetics
- Protein Structure: Primary through Quaternary (isoelectric point, precipitation)
- Renal Physiology and Acid-Base Homeostasis
- Enzyme Active Site Chemistry and Catalytic Mechanisms
- Isoelectric Focusing and Protein Separation Techniques