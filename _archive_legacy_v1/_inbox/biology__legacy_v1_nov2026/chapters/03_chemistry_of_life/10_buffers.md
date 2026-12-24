## Buffers

### Overview

A **buffer** is an aqueous solution that resists changes in pH when limited amounts of strong acid or strong base are added. Buffers usually consist of a weak acid and its conjugate base, or a weak base and its conjugate acid, both present in appreciable amounts. Almost every biochemical process depends on narrow pH ranges, because pH affects:

- Protein charge, folding, and enzyme activity
- Membrane transport and ion gradients
- Nucleic acid stability
- Oxygen binding by hemoglobin
- Solubility of metabolites and minerals

**Key Points**

- A buffer works because the weak acid neutralizes added base and the conjugate base neutralizes added acid.
- Buffering is most effective when pH is within about 1 unit of the acid's $pK_a$.
- Living systems combine several buffers: bicarbonate, phosphate, and proteins (especially histidine residues and hemoglobin).
- Laboratory work depends on choosing a buffer whose $pK_a$ matches the target pH and whose chemistry does not interfere with the experiment.

---

### Foundations: Water, Acids, Bases, and pH

#### Self-ionization of water

Water ionizes slightly:

$$2H_2O \rightleftharpoons H_3O^+ + OH^-$$

This is usually written in simplified form with $H^+$ standing for the hydronium ion. The ion product of water is:

$$K_w = [H^+][OH^-] = 1.0 \times 10^{-14} \quad (25\,^\circ C)$$

$K_w$ is temperature dependent. At 37 °C it is roughly $2.4 \times 10^{-14}$, so neutral pH is about 6.8 rather than 7.0. Values vary with temperature and ionic strength.

#### The pH scale

$$pH = -\log_{10}[H^+]$$

Each pH unit is a tenfold change in $[H^+]$. A solution at pH 6 has ten times the $[H^+]$ of a solution at pH 7.

#### Acids, bases, and conjugate pairs

By the Brønsted–Lowry definition, an acid donates a proton and a base accepts one. When an acid $HA$ loses a proton, it becomes its **conjugate base** $A^-$, and the two together form a **conjugate acid–base pair**.

$$HA \rightleftharpoons H^+ + A^-$$

#### Acid dissociation constant

$$K_a = \frac{[H^+][A^-]}{[HA]} \qquad pK_a = -\log_{10}K_a$$

- A **strong acid** (e.g., HCl) dissociates essentially completely.
- A **weak acid** (e.g., acetic acid, $pK_a \approx 4.76$) dissociates only partially. A smaller $K_a$ (larger $pK_a$) means a weaker acid.
- $pK_a$ is the pH at which exactly half of the acid is in the protonated form ($[HA] = [A^-]$).

**Key Points**

- Strong acids and bases are poor buffers because they are fully dissociated and have no reservoir of the undissociated form to neutralize additions.
- A good buffer requires a weak acid *and* its conjugate base in comparable concentrations.

---

### Mechanism of Buffering

Consider a weak acid equilibrium:

$$HA \rightleftharpoons H^+ + A^-$$

- **When strong acid is added:** extra $H^+$ is consumed by $A^-$ (forming $HA$), so the pH falls only slightly.
- **When strong base is added:** $OH^-$ reacts with $H^+$ to form water. The equilibrium shifts right (Le Chatelier's principle) as $HA$ dissociates to replace the lost $H^+$, so the pH rises only slightly.

The overall effect is that the ratio $[A^-]/[HA]$ changes modestly while $[H^+]$ stays nearly constant.

#### Summary of reactions

| Addition | Reaction | Consequence for ratio $[A^-]/[HA]$ |
| --- | --- | --- |
| Strong acid ($H^+$) | $A^- + H^+ \rightarrow HA$ | Decreases |
| Strong base ($OH^-$) | $HA + OH^- \rightarrow A^- + H_2O$ | Increases |

---

### The Henderson–Hasselbalch Equation

#### Derivation

Starting from the acid dissociation constant:

$$K_a = \frac{[H^+][A^-]}{[HA]}$$

Solve for $[H^+]$:

$$[H^+] = K_a\frac{[HA]}{[A^-]}$$

Take the negative base-10 logarithm of both sides:

$$-\log[H^+] = -\log K_a - \log\frac{[HA]}{[A^-]}$$

This gives the **Henderson–Hasselbalch equation**:

$$pH = pK_a + \log_{10}\frac{[A^-]}{[HA]}$$

#### Interpretation

| $[A^-]/[HA]$ | $\log$ term | pH relative to $pK_a$ |
| --- | --- | --- |
| 0.1 | −1 | $pK_a - 1$ |
| 1 | 0 | $pK_a$ |
| 10 | +1 | $pK_a + 1$ |

Because moles of the two species are in the same total volume, the ratio of concentrations equals the ratio of moles. Dilution therefore does not change the calculated pH, but it does reduce buffer capacity.

#### Assumptions and limitations

- It uses concentrations rather than activities, so it deviates at high ionic strength.
- It becomes inaccurate for very dilute buffers (roughly below 1 mM), where water's own ionization is no longer negligible.
- It is unreliable when the ratio $[A^-]/[HA]$ falls far outside 0.1–10, or at extreme pH.
- Polyprotic systems are handled by applying the equation to the specific pair of species whose $pK_a$ lies near the pH of interest.

---

### Buffer Range and Buffer Capacity

**Buffer capacity** ($\beta$) is the amount of strong acid or base needed to change the pH of one liter of buffer by one pH unit:

$$\beta = \frac{dC_b}{d\,pH} = -\frac{dC_a}{d\,pH}$$

For a monoprotic buffer with total concentration $C = [HA] + [A^-]$, ignoring the contributions of free $H^+$ and $OH^-$ (valid near neutral pH):

$$\beta = 2.303\,C\,\frac{K_a[H^+]}{(K_a + [H^+])^2}$$

At $pH = pK_a$, this reaches its maximum:

$$\beta_{max} = \frac{2.303\,C}{4} \approx 0.576\,C$$

**Key Points**

- Capacity is highest at $pH = pK_a$ and falls off symmetrically on either side.
- The practical **effective buffering range** is $pK_a \pm 1$, where capacity remains above roughly one-third of its maximum.
- Capacity is proportional to total buffer concentration. A 0.2 M buffer resists change about twice as well as a 0.1 M buffer of the same $pK_a$ and pH.
- Capacity is finite. Once one component is exhausted, the pH changes sharply.

#### Titration curve of a weak acid

The curve below is the idealized Henderson–Hasselbalch curve for a weak acid with $pK_a = 4.76$ (acetic acid). It ignores the extremes near complete neutralization and the very beginning, where the equation breaks down.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 340" width="100%" role="img" aria-label="Weak acid titration curve">
<title>Weak Acid Titration Curve (svg_diagram)</title>
<text x="260" y="20" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Weak Acid Titration Curve (svg_diagram)</text>

<rect x="96" y="40" width="328" height="240" fill="#4a90d9" opacity="0.15" />

<line x1="60" y1="280" x2="470" y2="280" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="280" x2="60" y2="40" stroke="currentColor" stroke-width="1.5" />

<line x1="55" y1="280" x2="60" y2="280" stroke="currentColor" />
<text x="50" y="284" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">2</text>
<line x1="55" y1="240" x2="60" y2="240" stroke="currentColor" />
<text x="50" y="244" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">3</text>
<line x1="55" y1="200" x2="60" y2="200" stroke="currentColor" />
<text x="50" y="204" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">4</text>
<line x1="55" y1="160" x2="60" y2="160" stroke="currentColor" />
<text x="50" y="164" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">5</text>
<line x1="55" y1="120" x2="60" y2="120" stroke="currentColor" />
<text x="50" y="124" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">6</text>
<line x1="55" y1="80" x2="60" y2="80" stroke="currentColor" />
<text x="50" y="84" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">7</text>
<line x1="55" y1="40" x2="60" y2="40" stroke="currentColor" />
<text x="50" y="44" text-anchor="end" font-size="11" font-family="sans-serif" fill="currentColor">8</text>

<line x1="60" y1="280" x2="60" y2="286" stroke="currentColor" />
<text x="60" y="300" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">0</text>
<line x1="260" y1="280" x2="260" y2="286" stroke="currentColor" />
<text x="260" y="300" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">0.5</text>
<line x1="460" y1="280" x2="460" y2="286" stroke="currentColor" />
<text x="460" y="300" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">1.0</text>

<text x="260" y="320" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Fraction of weak acid converted to conjugate base</text>
<text x="16" y="160" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 16 160)">pH</text>

<line x1="60" y1="169.6" x2="260" y2="169.6" stroke="currentColor" stroke-dasharray="4 3" opacity="0.7" />
<line x1="260" y1="169.6" x2="260" y2="280" stroke="currentColor" stroke-dasharray="4 3" opacity="0.7" />

<polyline points="64,249.6 68,237.2 80,220.8 100,207.8 140,193.7 180,184.3 220,176.6 260,169.6 300,162.6 340,154.9 380,145.5 420,131.4 440,118.4 452,102 456,89.6" fill="none" stroke="#d9534f" stroke-width="2.5" stroke-linejoin="round" stroke-linecap="round" />
<circle cx="260" cy="169.6" r="4" fill="#d9534f" />

<text x="268" y="196" font-size="11" font-family="sans-serif" fill="currentColor">pH = pKa = 4.76 (half-neutralized)</text>
<text x="260" y="58" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Buffer region (pH approx. pKa ± 1)</text>
</svg>

---

### Worked Examples

#### Example 1: Acetate buffer response to added acid and base

**Example**

A 1.00 L buffer contains 0.100 mol acetic acid ($HA$) and 0.100 mol sodium acetate ($A^-$). The $pK_a$ of acetic acid is 4.76.

*Initial pH:*

$$pH = 4.76 + \log\frac{0.100}{0.100} = 4.76$$

*After adding 0.010 mol HCl* (converts 0.010 mol $A^-$ to $HA$): $A^- = 0.090$ mol, $HA = 0.110$ mol.

$$pH = 4.76 + \log\frac{0.090}{0.110} = 4.76 - 0.087 = 4.67$$

*After adding 0.010 mol NaOH* (converts 0.010 mol $HA$ to $A^-$): $A^- = 0.110$ mol, $HA = 0.090$ mol.

$$pH = 4.76 + \log\frac{0.110}{0.090} = 4.76 + 0.087 = 4.85$$

For comparison, adding 0.010 mol HCl to 1.00 L of pure water gives $[H^+] = 0.010$ M, so pH drops from about 7.0 to 2.0, a change of 5 units compared with 0.09 units in the buffer.

#### Example 2: Preparing a phosphate buffer at pH 7.4

**Example**

Prepare 1.00 L of 0.100 M total phosphate buffer at pH 7.40, using the second dissociation of phosphoric acid:

$$H_2PO_4^- \rightleftharpoons H^+ + HPO_4^{2-} \qquad pK_{a2} \approx 7.21$$

*Step 1: ratio*

$$\frac{[HPO_4^{2-}]}{[H_2PO_4^-]} = 10^{(7.40 - 7.21)} = 10^{0.19} \approx 1.55$$

*Step 2: concentrations* (total = 0.100 M)

$$[H_2PO_4^-] = \frac{0.100}{1 + 1.55} \approx 0.0392\ \text{M} \qquad [HPO_4^{2-}] \approx 0.0608\ \text{M}$$

*Step 3: masses* (anhydrous salts: $NaH_2PO_4$ = 119.98 g/mol; $Na_2HPO_4$ = 141.96 g/mol)

- $NaH_2PO_4$: $0.0392 \times 119.98 \approx 4.71$ g
- $Na_2HPO_4$: $0.0608 \times 141.96 \approx 8.63$ g

Dissolve in about 900 mL of water, check the pH with a calibrated meter at the working temperature, adjust with small amounts of acid or base if needed, and bring to 1.00 L. Hydrated salts require adjusted masses. The $pK_a$ value used here varies slightly with temperature and ionic strength, so the measured pH may differ from the calculated value by a few hundredths of a unit.

#### Example 3: Temperature effect on a Tris buffer

**Example**

Tris has a $pK_a$ of about 8.07 at 25 °C and a large negative temperature coefficient of about −0.028 per °C. A Tris buffer adjusted to pH 8.0 at 25 °C therefore has a lower pH at 37 °C:

$$pK_a(37\,^\circ C) \approx 8.07 - 0.028 \times 12 \approx 7.73$$

The buffer at 37 °C reads approximately pH 7.7. For this reason, Tris buffers for temperature-sensitive work should be pH-adjusted at the temperature at which they will be used. These figures are approximate.

#### Example 4: Computing buffer behavior in Python

**Example**

```python
import math

def hh_ph(pka, base_mol, acid_mol):
    """Henderson-Hasselbalch pH from moles of conjugate base and acid."""
    return pka + math.log10(base_mol / acid_mol)

def ph_after_addition(pka, base_mol, acid_mol, strong_acid=0.0, strong_base=0.0):
    """pH after adding strong acid (converts A- to HA) or strong base (HA to A-)."""
    base_mol = base_mol - strong_acid + strong_base
    acid_mol = acid_mol + strong_acid - strong_base
    if base_mol <= 0 or acid_mol <= 0:
        raise ValueError("Buffer capacity exceeded")
    return hh_ph(pka, base_mol, acid_mol)

def capacity(total_conc, pka, ph):
    """Approximate buffer capacity (mol/L per pH unit) for a monoprotic buffer."""
    h = 10 ** (-ph)
    ka = 10 ** (-pka)
    return 2.303 * total_conc * ka * h / (ka + h) ** 2

pka = 4.76
print(f"Initial:         pH = {hh_ph(pka, 0.100, 0.100):.2f}")
print(f"+0.010 mol HCl:  pH = {ph_after_addition(pka, 0.100, 0.100, strong_acid=0.010):.2f}")
print(f"+0.010 mol NaOH: pH = {ph_after_addition(pka, 0.100, 0.100, strong_base=0.010):.2f}")
print(f"+0.050 mol HCl:  pH = {ph_after_addition(pka, 0.100, 0.100, strong_acid=0.050):.2f}")
try:
    ph_after_addition(pka, 0.100, 0.100, strong_acid=0.100)
except ValueError as e:
    print(f"+0.100 mol HCl:  {e}")

for ph in (3.76, 4.76, 5.76):
    print(f"beta at pH {ph}: {capacity(0.200, pka, ph):.3f} mol/L/pH")
```

**Output**

```text
Initial:         pH = 4.76
+0.010 mol HCl:  pH = 4.67
+0.010 mol NaOH: pH = 4.85
+0.050 mol HCl:  pH = 4.28
+0.100 mol HCl:  Buffer capacity exceeded
beta at pH 3.76: 0.038 mol/L/pH
beta at pH 4.76: 0.115 mol/L/pH
beta at pH 5.76: 0.038 mol/L/pH
```

---

### Biological Buffer Systems

Typical pH values in biology vary by compartment, and each compartment is maintained by different buffering systems.

| Compartment | Approximate pH |
| --- | --- |
| Arterial blood plasma | 7.35–7.45 |
| Cytosol | ~7.0–7.4 |
| Mitochondrial matrix | ~7.8 |
| Lysosome | ~4.5–5.0 |
| Stomach lumen | ~1.5–3.5 |

Values are approximate and vary by cell type and physiological state.

#### 1. The bicarbonate (carbonic acid–bicarbonate) buffer

This is the principal extracellular buffer of blood and interstitial fluid:

$$CO_2 + H_2O \underset{\text{carbonic anhydrase}}{\rightleftharpoons} H_2CO_3 \rightleftharpoons H^+ + HCO_3^-$$

Because $H_2CO_3$ is present at very low concentration relative to dissolved $CO_2$, the system is analyzed using an *apparent* $pK_a$ ($pK_a'$) that combines CO₂ hydration with carbonic acid dissociation. At 37 °C in plasma, $pK_a' \approx 6.1$ (the intrinsic $pK_a$ of $H_2CO_3$ alone is considerably lower and is not used for this purpose).

$$pH = 6.1 + \log\frac{[HCO_3^-]}{0.03 \times P_{CO_2}}$$

Here $[HCO_3^-]$ is in mmol/L, $P_{CO_2}$ is in mmHg, and 0.03 mmol/L/mmHg is the approximate solubility coefficient of $CO_2$ in plasma.

**Example**

Normal arterial values: $[HCO_3^-] \approx 24$ mmol/L, $P_{CO_2} \approx 40$ mmHg.

$$pH = 6.1 + \log\frac{24}{0.03 \times 40} = 6.1 + \log\frac{24}{1.2} = 6.1 + \log 20 = 6.1 + 1.30 = 7.40$$

#### Why it works despite a pH far from the $pK_a'$

The physiological pH (7.4) is more than one unit from 6.1, so this system would be a weak buffer in a closed container. It remains physiologically powerful because it is an **open system**:

- Excess $CO_2$ is exhaled by the lungs, with ventilation rate adjusted by chemoreceptors within minutes.
- $HCO_3^-$ concentration is regulated by the kidneys, which reabsorb filtered bicarbonate and generate new bicarbonate over hours to days.
- The high ratio of $HCO_3^-$ to dissolved $CO_2$ (about 20:1) gives a large reserve for neutralizing metabolic acids.

```mermaid
flowchart TD
    A["Metabolic acid added to blood: H+"] --> B["HCO3- + H+ forms H2CO3"]
    B --> C["H2CO3 converts to CO2 + H2O via carbonic anhydrase"]
    C --> D["Arterial PCO2 rises slightly"]
    D --> E["Chemoreceptors increase ventilation"]
    E --> F["Lungs exhale CO2"]
    F --> G["pH returns toward 7.4"]
    A --> H["Kidneys excrete H+ and regenerate HCO3-"]
    H --> G
```

#### 2. The phosphate buffer

$$H_2PO_4^- \rightleftharpoons H^+ + HPO_4^{2-} \qquad pK_{a2} \approx 7.2$$

Phosphoric acid is triprotic ($pK_{a1} \approx 2.15$, $pK_{a2} \approx 7.2$, $pK_{a3} \approx 12.4$), but only the second dissociation falls within the physiological range. Phosphate is an important buffer in the cytosol, where its concentration is relatively high, and in kidney tubular fluid and urine. In plasma its concentration is too low to contribute much.

#### 3. Protein and amino acid buffers

Ionizable side chains and terminal groups of amino acids act as buffers. Proteins are the most abundant buffers within cells and in plasma.

| Group | Approximate $pK_a$ (free amino acid) | Notes |
| --- | --- | --- |
| α-Carboxyl | ~2.0–2.4 | Deprotonated at physiological pH |
| Aspartate side chain | ~3.9 | Largely deprotonated |
| Glutamate side chain | ~4.1 | Largely deprotonated |
| Histidine imidazole | ~6.0 | Closest to physiological pH |
| α-Amino | ~9.0–9.8 | Mostly protonated at pH 7.4 |
| Cysteine thiol | ~8.3 | Environment dependent |
| Tyrosine hydroxyl | ~10.1 | Mostly protonated |
| Lysine ε-amino | ~10.5 | Mostly protonated |
| Arginine guanidinium | ~12.5 | Always protonated physiologically |

Inside a folded protein, the local environment shifts these values substantially, so histidine $pK_a$ values in proteins commonly range from about 6 to 7.

**Hemoglobin** is a particularly important buffer in blood. Deoxyhemoglobin is a better proton acceptor than oxyhemoglobin (the **Haldane effect**), so as red blood cells release oxygen in the tissues, they take up $H^+$ generated from $CO_2$ transport. This allows efficient transport of $CO_2$ (largely as $HCO_3^-$ formed inside red cells by carbonic anhydrase) without large pH changes. Conversely, $H^+$ and $CO_2$ lower hemoglobin's oxygen affinity (the **Bohr effect**), promoting oxygen release in active tissue.

#### 4. The ammonia–ammonium system

In the kidney, glutamine metabolism produces $NH_4^+$ (pKa ≈ 9.25), which is excreted in urine. This effectively removes $H^+$ from the body and generates new bicarbonate, helping the kidneys adapt to prolonged acid loads.

---

### Disturbances of Acid–Base Balance

Acid–base disorders are classified by their primary cause and the compensating response.

| Disorder | Primary change | Compensation |
| --- | --- | --- |
| Respiratory acidosis | $P_{CO_2}$ increases, pH decreases | Kidneys retain $HCO_3^-$ (slow) |
| Respiratory alkalosis | $P_{CO_2}$ decreases, pH increases | Kidneys excrete $HCO_3^-$ (slow) |
| Metabolic acidosis | $[HCO_3^-]$ decreases, pH decreases | Hyperventilation lowers $P_{CO_2}$ |
| Metabolic alkalosis | $[HCO_3^-]$ increases, pH increases | Hypoventilation raises $P_{CO_2}$ |

**Example**

*Respiratory acidosis:* if $P_{CO_2}$ rises to 60 mmHg with $[HCO_3^-] = 24$ mmol/L:

$$pH = 6.1 + \log\frac{24}{0.03 \times 60} = 6.1 + \log 13.3 \approx 6.1 + 1.12 = 7.22$$

*Metabolic acidosis:* if $[HCO_3^-]$ falls to 12 mmol/L with $P_{CO_2} = 40$ mmHg:

$$pH = 6.1 + \log\frac{12}{1.2} = 6.1 + 1.00 = 7.10$$

These are illustrative calculations. Real patients show partial compensation and require clinical assessment.

---

### Laboratory Buffers

#### Selecting a buffer

```mermaid
flowchart TD
    A["Define target pH and temperature"] --> B["Choose buffer with pKa within 1 unit of target pH"]
    B --> C["Check compatibility: metal ions, enzymes, assays, UV absorbance"]
    C --> D{"Interference found?"}
    D -- "Yes" --> B
    D -- "No" --> E["Calculate acid and base ratio with Henderson-Hasselbalch"]
    E --> F["Prepare at working concentration, typically 10 to 100 mM"]
    F --> G["Adjust pH with strong acid or base at working temperature"]
    G --> H["Bring to final volume and verify pH"]
```

#### Good's buffers

In the 1960s, Norman Good and colleagues proposed criteria for buffers suited to biological research. These include:

- $pK_a$ between about 6 and 8
- High water solubility and low solubility in organic solvents
- Membrane impermeability
- Minimal salt, concentration, and temperature effects
- Minimal interaction with metal ions
- Chemical stability and enzymatic resistance
- Low absorbance in the visible and UV range

#### Common biological buffers

| Buffer | Approx. $pK_a$ (25 °C) | Useful range | Notes |
| --- | --- | --- | --- |
| Acetate | 4.76 | 3.6–5.6 | Common in protein purification and chromatography |
| MES | 6.15 | 5.5–6.7 | Good's buffer; weak metal binding |
| Phosphate ($pK_{a2}$) | 7.2 | 5.8–8.0 | Physiological, but precipitates with $Ca^{2+}$ and can inhibit some enzymes |
| PIPES | 6.76 | 6.1–7.5 | Low metal binding |
| MOPS | 7.20 | 6.5–7.9 | Often used in RNA gels and bacterial media |
| HEPES | 7.48 | 6.8–8.2 | Widely used in cell culture; can form radicals under light |
| Tris | 8.07 | 7.0–9.0 | Large temperature dependence; primary amine can react with some reagents |
| Bicine | 8.26 | 7.6–9.0 | Good's buffer |
| CHES | 9.3 | 8.6–10.0 | Used in alkaline conditions |
| CAPS | 10.4 | 9.7–11.1 | High pH applications |

Values are approximate and vary with temperature, ionic strength, and source.

#### Common formulations

- **Phosphate-buffered saline (PBS):** typically about 10 mM phosphate with about 137 mM NaCl and 2.7 mM KCl at pH 7.4. It approximates physiological osmolarity and ionic strength.
- **Tris-acetate-EDTA (TAE) and Tris-borate-EDTA (TBE):** electrophoresis buffers for nucleic acids. Tris provides pH buffering, EDTA chelates divalent cations that could activate nucleases, and acetate or borate supplies charge carriers.
- **Tris-glycine and related systems:** used in protein electrophoresis, where buffer composition sets the pH and ion mobility.

#### Practical guidelines

1. Choose a buffer with a $pK_a$ close to the target pH.
2. Use a concentration high enough for adequate capacity, commonly 10–100 mM, but low enough to avoid unwanted ionic effects.
3. Adjust pH at the temperature of use, especially for amine buffers such as Tris.
4. Calibrate the pH meter with standards that bracket the target pH.
5. Check for incompatibilities: phosphate with divalent metals, Tris with amine-reactive reagents, and buffers that absorb at the wavelengths used in an assay.
6. Adjust pH using the acid or base that supplies the buffer's own counterion where possible, to avoid adding extraneous ions.
7. Prepare fresh or store appropriately, since buffers can support microbial growth or change pH on exposure to atmospheric $CO_2$ (especially alkaline solutions).

---

### Common Misconceptions and Pitfalls

- **"A buffer prevents any pH change."** It only resists change, and its capacity is finite.
- **"Diluting a buffer changes its pH."** In ideal conditions the ratio is unchanged and the pH is nearly unchanged, but capacity drops, and activity effects cause small shifts in practice.
- **"Any weak acid is a good buffer at any pH."** Capacity is only meaningful within roughly one unit of the $pK_a$.
- **"Bicarbonate is ineffective because pH 7.4 is far from 6.1."** In a closed system this would be true, but physiological regulation of $CO_2$ and $HCO_3^-$ makes it highly effective.
- **"The pH reading is independent of temperature."** Buffer $pK_a$ values shift with temperature, and Tris shifts strongly.

---

### Practice Problems

**Example**

1. A HEPES buffer contains 0.150 M HEPES (basic form) and 0.050 M HEPES (acidic form), $pK_a = 7.48$. What is the pH?

   $$pH = 7.48 + \log\frac{0.150}{0.050} = 7.48 + 0.48 = 7.96$$
2. How much stronger is a 0.20 M buffer than a 0.10 M buffer of the same composition ratio?
   Capacity is proportional to total concentration, so it is about twice as large.
3. Which of these is the best buffer for pH 6.5: acetate ($pK_a$ 4.76), MES ($pK_a$ 6.15), HEPES ($pK_a$ 7.48), CHES ($pK_a$ 9.3)?
   MES is closest to the target pH (difference of 0.35 units), so it provides the highest capacity there. HEPES (difference of 0.98) would be at the edge of its useful range.

---

**Conclusion**

Buffers stabilize pH by pairing a weak acid with its conjugate base so that added protons or hydroxide are absorbed with only modest changes in their ratio. The Henderson–Hasselbalch equation quantifies this behavior, and buffer capacity peaks at $pH = pK_a$ with a useful range of about one unit on either side. In living organisms, bicarbonate, phosphate, and protein buffers work together, with respiratory and renal regulation keeping blood pH within a narrow window. In the laboratory, selecting and preparing the right buffer requires matching its $pK_a$ to the target pH while accounting for temperature, ionic strength, and chemical compatibility.

**Related Topics**

- Acids, bases, and the pH scale
- Water's polarity, hydrogen bonding, and solvent properties
- Amino acid ionization, zwitterions, and isoelectric point
- Protein structure and the effect of pH on folding
- Enzyme kinetics and pH optima
- Carbonic anhydrase mechanism
- Hemoglobin: Bohr and Haldane effects
- Renal regulation of acid–base balance
- Diagnosing acid–base disorders from blood gas data
- Titration curves of polyprotic acids
- Ocean carbonate chemistry and acidification
- Electrophoresis buffer systems
- Cell culture media and physiological buffering