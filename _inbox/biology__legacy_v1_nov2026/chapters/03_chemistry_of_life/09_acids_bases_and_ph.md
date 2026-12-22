## Acids, Bases and pH


### Overview

Acid–base chemistry governs nearly every biological process. Enzyme activity, protein folding, membrane transport, nucleic acid stability, and cellular signaling all depend on the concentration of hydrogen ions in solution. Living systems keep the pH of their compartments within narrow limits (for example, human arterial blood is held at about 7.35 to 7.45), and departures of even a few tenths of a pH unit can be life-threatening.

Three definitions describe acids and bases, each broader than the last:

| Model | Acid | Base | Scope |
| --- | --- | --- | --- |
| Arrhenius | Increases $[\mathrm{H^+}]$ in water | Increases $[\mathrm{OH^-}]$ in water | Aqueous solutions only |
| Brønsted–Lowry | Proton ($\mathrm{H^+}$) donor | Proton acceptor | Any solvent in which proton transfer occurs |
| Lewis | Electron-pair acceptor | Electron-pair donor | Includes reactions with no proton transfer (e.g., metal-ion coordination in enzymes) |

The Brønsted–Lowry model is the most useful in biology. A *conjugate acid–base pair* consists of two species that differ by one proton. When an acid $\mathrm{HA}$ donates a proton, the remaining species $\mathrm{A^-}$ is its **conjugate base**, and when a base $\mathrm{B}$ accepts a proton, the product $\mathrm{BH^+}$ is its **conjugate acid**.

```mermaid
flowchart TD
    A["Water autoionization: 2 H2O gives H3O+ and OH-"] --> B["Kw = [H+][OH-] = 1.0e-14 at 25 C"]
    B --> C["pH = -log10 [H+]"]
    C --> D["pH below 7: acidic"]
    C --> E["pH = 7: neutral at 25 C"]
    C --> F["pH above 7: basic"]
    D --> G["Strong acid: complete dissociation"]
    D --> H["Weak acid: partial dissociation, Ka"]
    H --> I["Buffer: weak acid plus conjugate base"]
    I --> J["Henderson-Hasselbalch: pH = pKa + log([A-]/[HA])"]
    J --> K["Biological buffers: bicarbonate, phosphate, proteins"]
    K --> L["Homeostasis of blood and cell pH"]
```

### Water Autoionization and the Ion Product

Pure water ionizes to a very small extent:

$$2\,\mathrm{H_2O} \rightleftharpoons \mathrm{H_3O^+} + \mathrm{OH^-}$$

The hydronium ion ($\mathrm{H_3O^+}$) is the actual hydrated form of the proton in water. It is commonly abbreviated $\mathrm{H^+}$. The equilibrium expression defines the **ion product of water**:

$$K_w = [\mathrm{H^+}][\mathrm{OH^-}] = 1.0 \times 10^{-14} \quad (25\,^\circ\mathrm{C})$$

In pure water at 25 °C, $[\mathrm{H^+}] = [\mathrm{OH^-}] = 1.0 \times 10^{-7}\ \text{M}$. Because ionization is endothermic, $K_w$ increases with temperature. At 37 °C, $K_w \approx 2.4 \times 10^{-14}$, so neutral pH is about 6.8 at body temperature. A solution is neutral when $[\mathrm{H^+}] = [\mathrm{OH^-}]$, and this equals pH 7 only near 25 °C.

### The pH Scale

**Definitions**

$$\mathrm{pH} = -\log_{10}[\mathrm{H^+}] \qquad \mathrm{pOH} = -\log_{10}[\mathrm{OH^-}]$$



$$\mathrm{pH} + \mathrm{pOH} = \mathrm{p}K_w = 14.00 \quad (25\,^\circ\mathrm{C})$$

Strictly, pH is defined using the **activity** of hydrogen ions rather than concentration. In dilute solutions, activity and concentration are nearly equal, and the concentration-based definition is standard in introductory work.

**Logarithmic nature**

Each unit change in pH corresponds to a tenfold change in $[\mathrm{H^+}]$. A solution at pH 3 has 10 times the hydrogen-ion concentration of a solution at pH 4 and 10,000 times that of a solution at pH 7.

**Typical pH values (approximate)**

| Substance | Approx. pH | $[\mathrm{H^+}]$ (M) |
| --- | --- | --- |
| Gastric fluid | 1.5 to 3.5 | $10^{-1.5}$ to $10^{-3.5}$ |
| Lemon juice | ~2 | $10^{-2}$ |
| Black coffee | ~5 | $10^{-5}$ |
| Normal rain | ~5.6 | $2.5 \times 10^{-6}$ |
| Pure water (25 °C) | 7.0 | $10^{-7}$ |
| Arterial blood | 7.35 to 7.45 | ~$4.5 \times 10^{-8}$ to $3.5 \times 10^{-8}$ |
| Cytosol (typical) | ~7.2 | ~$6 \times 10^{-8}$ |
| Seawater | ~8.1 | $8 \times 10^{-9}$ |
| Pancreatic secretion | ~8 to 8.3 | ~$10^{-8}$ to $5 \times 10^{-9}$ |
| Household ammonia | ~11 to 12 | $10^{-11}$ to $10^{-12}$ |

Values vary with source, concentration, and temperature.

**Worked conversions**

- If $[\mathrm{H^+}] = 3.2 \times 10^{-5}$ M, then $\mathrm{pH} = -\log_{10}(3.2 \times 10^{-5}) \approx 4.49$.
- If $\mathrm{pH} = 8.30$, then $[\mathrm{H^+}] = 10^{-8.30} \approx 5.0 \times 10^{-9}$ M.
- If $\mathrm{pH} = 5.0$, then $\mathrm{pOH} = 9.0$ and $[\mathrm{OH^-}] = 10^{-9}$ M.

### Strong and Weak Acids and Bases

**Strong acids and bases**

A strong acid dissociates essentially completely in water, so $[\mathrm{H^+}]$ equals the initial concentration of acid (for monoprotic acids at moderate concentration).

- Strong acids: $\mathrm{HCl}$, $\mathrm{HBr}$, $\mathrm{HI}$, $\mathrm{HNO_3}$, $\mathrm{HClO_4}$, and (for the first proton) $\mathrm{H_2SO_4}$.
- Strong bases: hydroxides of Group 1 metals (NaOH, KOH) and the heavier Group 2 metals ($\mathrm{Ba(OH)_2}$, $\mathrm{Ca(OH)_2}$, with limited solubility for the latter).

*Example:* For 0.010 M HCl, $[\mathrm{H^+}] = 0.010$ M and $\mathrm{pH} = 2.00$. For 0.010 M NaOH, $[\mathrm{OH^-}] = 0.010$ M, $\mathrm{pOH} = 2.00$, and $\mathrm{pH} = 12.00$.

**Weak acids and the acid dissociation constant**

A weak acid ionizes only partially, establishing an equilibrium:

$$\mathrm{HA} \rightleftharpoons \mathrm{H^+} + \mathrm{A^-}$$



$$K_a = \frac{[\mathrm{H^+}][\mathrm{A^-}]}{[\mathrm{HA}]} \qquad \mathrm{p}K_a = -\log_{10} K_a$$

A larger $K_a$ (smaller $\mathrm{p}K_a$) means a stronger acid. The $\mathrm{p}K_a$ is also the pH at which an acid is exactly half dissociated.

**Weak bases**

$$\mathrm{B} + \mathrm{H_2O} \rightleftharpoons \mathrm{BH^+} + \mathrm{OH^-} \qquad K_b = \frac{[\mathrm{BH^+}][\mathrm{OH^-}]}{[\mathrm{B}]}$$

For a conjugate pair, $K_a \times K_b = K_w$, so $\mathrm{p}K_a + \mathrm{p}K_b = 14$ at 25 °C. A strong acid has a very weak conjugate base, and a weak acid has a moderately basic conjugate base.

**Selected acids of biological relevance**

| Acid | Conjugate base | Approx. $\mathrm{p}K_a$ (25 °C) | Biological context |
| --- | --- | --- | --- |
| Acetic acid | Acetate | 4.76 | Acetyl-CoA metabolism, fermentation |
| Lactic acid | Lactate | 3.86 | Anaerobic glycolysis |
| Carbonic acid ($\mathrm{H_2CO_3}$, effective value) | Bicarbonate | ~6.1 | Blood buffer |
| $\mathrm{H_2PO_4^-}$ | $\mathrm{HPO_4^{2-}}$ | ~7.2 | Intracellular buffer, ATP, nucleic acids |
| Ammonium ($\mathrm{NH_4^+}$) | Ammonia | ~9.25 | Nitrogen metabolism |
| Imidazole of histidine (free amino acid) | Neutral imidazole | ~6.0 | Enzyme catalysis, buffering |

Values vary with temperature, ionic strength, and molecular environment. The apparent $\mathrm{p}K_a$ of carbonic acid in blood (about 6.1) combines hydration of $\mathrm{CO_2}$ with dissociation of $\mathrm{H_2CO_3}$.

**Calculating pH of a weak acid**

For a weak acid of initial concentration $C$, with $x = [\mathrm{H^+}] = [\mathrm{A^-}]$:

$$K_a = \frac{x^2}{C - x}$$

If $x \ll C$ (usually when $x/C < 5\%$), then

$$x \approx \sqrt{K_a C}$$

*Example:* 0.10 M acetic acid ($K_a = 1.8 \times 10^{-5}$):

$$[\mathrm{H^+}] \approx \sqrt{(1.8 \times 10^{-5})(0.10)} = 1.34 \times 10^{-3}\ \text{M} \quad \Rightarrow \quad \mathrm{pH} \approx 2.87$$

Percent ionization is $(1.34 \times 10^{-3} / 0.10) \times 100 \approx 1.3\%$, so the approximation is valid.

### Polyprotic Acids

A **polyprotic acid** can donate more than one proton, each with its own $K_a$ that decreases successively, since removing a proton from an already negatively charged species is harder.

**Phosphoric acid** is a key example, with approximate $\mathrm{p}K_a$ values at 25 °C:

$$\mathrm{H_3PO_4} \xrightleftharpoons{\mathrm{p}K_{a1} \approx 2.15} \mathrm{H_2PO_4^-} \xrightleftharpoons{\mathrm{p}K_{a2} \approx 7.2} \mathrm{HPO_4^{2-}} \xrightleftharpoons{\mathrm{p}K_{a3} \approx 12.3} \mathrm{PO_4^{3-}}$$

Near physiological pH, the dominant species are $\mathrm{H_2PO_4^-}$ and $\mathrm{HPO_4^{2-}}$, which is why phosphate buffers work well at about pH 6.2 to 8.2.

### Buffers

**Definition and mechanism**

A **buffer** is a solution containing a weak acid and its conjugate base (or a weak base and its conjugate acid) in appreciable amounts. It resists changes in pH when small quantities of strong acid or base are added.

- Added $\mathrm{H^+}$ is consumed by the conjugate base: $\mathrm{A^-} + \mathrm{H^+} \rightarrow \mathrm{HA}$.
- Added $\mathrm{OH^-}$ is consumed by the weak acid: $\mathrm{HA} + \mathrm{OH^-} \rightarrow \mathrm{A^-} + \mathrm{H_2O}$.

**Henderson–Hasselbalch equation**

$$\mathrm{pH} = \mathrm{p}K_a + \log_{10}\frac{[\mathrm{A^-}]}{[\mathrm{HA}]}$$

Key consequences:

- When $[\mathrm{A^-}] = [\mathrm{HA}]$, $\mathrm{pH} = \mathrm{p}K_a$.
- A 10:1 ratio of base to acid raises pH one unit above the $\mathrm{p}K_a$, and a 1:10 ratio lowers it one unit below.
- Buffering is effective roughly within $\mathrm{p}K_a \pm 1$.
- Buffer capacity (the amount of acid or base absorbed per unit pH change) increases with total buffer concentration and is highest at $\mathrm{pH} = \mathrm{p}K_a$.
- Diluting a buffer changes the ratio very little (so pH barely changes) but lowers capacity. The equation is an approximation that works best at moderate concentrations and ignores activity effects.

**Worked example: response of an acetate buffer to added acid**

A buffer contains 0.10 mol each of acetic acid and acetate in 1.0 L ($\mathrm{p}K_a = 4.76$), so $\mathrm{pH} = 4.76$. Adding 0.010 mol HCl converts 0.010 mol acetate into acetic acid:

$$\mathrm{pH} = 4.76 + \log_{10}\frac{0.090}{0.110} = 4.76 - 0.087 \approx 4.67$$

The pH falls by only about 0.09 units. Adding the same acid to 1.0 L of unbuffered water would give $[\mathrm{H^+}] = 0.010$ M, a pH of 2.0, a drop of 5 units.

**Calculation tools in code**

```python
import math

def ph_from_h(h_conc):
    return -math.log10(h_conc)

def h_from_ph(ph):
    return 10 ** (-ph)

def weak_acid_ph(ka, conc):
    """Solve Ka = x^2/(C - x) exactly via the quadratic formula."""
    x = (-ka + math.sqrt(ka**2 + 4 * ka * conc)) / 2
    return -math.log10(x)

def buffer_ph(pka, base_mol, acid_mol):
    return pka + math.log10(base_mol / acid_mol)

print(f"pH of 1e-3 M HCl: {ph_from_h(1e-3):.2f}")
print(f"[H+] at pH 7.4: {h_from_ph(7.4):.2e} M")
print(f"pH of 0.10 M acetic acid: {weak_acid_ph(1.8e-5, 0.10):.2f}")
print(f"Acetate buffer pH: {buffer_ph(4.76, 0.10, 0.10):.2f}")
print(f"After adding 0.010 mol HCl: {buffer_ph(4.76, 0.090, 0.110):.2f}")
```

**Output**

```plaintext
pH of 1e-3 M HCl: 3.00
[H+] at pH 7.4: 3.98e-08 M
pH of 0.10 M acetic acid: 2.88
Acetate buffer pH: 4.76
After adding 0.010 mol HCl: 4.67
```

The exact quadratic solution (pH 2.88) differs slightly from the square-root approximation (2.87) because the approximation neglects the small amount of ionization.

**Choosing a laboratory buffer**

| Buffer | Approx. $\mathrm{p}K_a$ (25 °C) | Useful pH range | Notes |
| --- | --- | --- | --- |
| Acetate | 4.76 | 3.8 to 5.8 | Mildly acidic reactions |
| MES | 6.15 | 5.5 to 6.7 | "Good" buffer, low metal binding |
| Phosphate ($\mathrm{H_2PO_4^-}/\mathrm{HPO_4^{2-}}$) | 7.2 | 6.2 to 8.2 | Can precipitate with $\mathrm{Ca^{2+}}$, inhibits some enzymes |
| HEPES | 7.5 | 6.8 to 8.2 | Common in cell culture |
| Tris | 8.1 | 7.0 to 9.0 | Strongly temperature-dependent pH |

Choose a buffer whose $\mathrm{p}K_a$ lies within one unit of the target pH, that does not interfere with the reaction, and whose pH is stable at the working temperature.

### Biological Buffering Systems

**The bicarbonate buffer system**

The main extracellular buffer in blood links acid–base status to respiration:

$$\mathrm{CO_2 + H_2O \underset{\text{carbonic anhydrase}}{\rightleftharpoons} H_2CO_3 \rightleftharpoons H^+ + HCO_3^-}$$

The Henderson–Hasselbalch form for blood is

$$\mathrm{pH} = 6.1 + \log_{10}\frac{[\mathrm{HCO_3^-}]}{0.03 \times P_{\mathrm{CO_2}}}$$

where $[\mathrm{HCO_3^-}]$ is in mM and $P_{\mathrm{CO_2}}$ in mmHg. For $[\mathrm{HCO_3^-}] = 24$ mM and $P_{\mathrm{CO_2}} = 40$ mmHg, the ratio is $24/1.2 = 20$ and $\mathrm{pH} \approx 6.1 + 1.30 = 7.40$.

Although the $\mathrm{p}K_a$ of 6.1 is well below 7.4, the bicarbonate system is highly effective because it is an **open system**. The lungs control $P_{\mathrm{CO_2}}$ by adjusting ventilation, and the kidneys control $[\mathrm{HCO_3^-}]$ by reabsorbing or generating bicarbonate and excreting acid.

**The phosphate buffer system**

With a $\mathrm{p}K_a$ near 7.2, phosphate is an important buffer in cytosol and in urine, where it carries excreted acid.

**Protein buffers**

Proteins buffer through ionizable side chains and terminal groups. *Histidine* has an imidazole side chain with a $\mathrm{p}K_a$ near 6 (in free amino acids, with shifts in proteins), making it especially effective near physiological pH. Hemoglobin is the major protein buffer in blood. Deoxygenated hemoglobin binds more $\mathrm{H^+}$ than oxygenated hemoglobin, which supports $\mathrm{CO_2}$ transport and is related to the **Bohr effect** (lower pH reduces hemoglobin's oxygen affinity).

### Amino Acids and Macromolecules as Acids and Bases

Amino acids contain at least two ionizable groups: a carboxyl group ($\mathrm{p}K_a \approx 2$) and an amino group ($\mathrm{p}K_a \approx 9$ to 10). At neutral pH, free amino acids exist predominantly as **zwitterions**, carrying both a positive and a negative charge with zero net charge.

The **isoelectric point (pI)** is the pH at which a molecule carries no net charge. For an amino acid with two ionizable groups, pI is the average of the two $\mathrm{p}K_a$ values flanking the neutral form:

$$\mathrm{pI} = \frac{\mathrm{p}K_{a1} + \mathrm{p}K_{a2}}{2}$$

*Example:* Glycine has $\mathrm{p}K_a$ values of about 2.34 and 9.60, giving $\mathrm{pI} \approx 5.97$.

Net charge changes with pH:

- Below its pI, a protein carries net positive charge.
- Above its pI, a protein carries net negative charge.
- Near the pI, solubility is usually lowest and proteins tend to precipitate.

Changes in pH therefore alter charge, hydrogen bonding, and salt bridges, which can **denature** proteins or change enzyme activity. Many enzymes have a characteristic pH optimum, for example about 1.5 to 2 for pepsin in the stomach, about 7 to 8 for many intracellular enzymes, and about 8 for pancreatic trypsin.

Nucleic acids are also pH-sensitive. The phosphate backbone is negatively charged at physiological pH, and extreme pH disrupts base pairing (alkaline denaturation of DNA).

### pH Homeostasis in Organisms

**Compartment pH values (approximate)**

| Compartment | Approx. pH |
| --- | --- |
| Blood plasma (arterial) | 7.35 to 7.45 |
| Cytosol | ~7.0 to 7.4 |
| Mitochondrial matrix | ~7.8 to 8.0 |
| Intermembrane space | ~7.0 to 7.4 (lower than matrix when the electron transport chain is active) |
| Lysosome | ~4.5 to 5.0 |
| Stomach lumen | ~1.5 to 3.5 |
| Plant vacuole | ~5.0 to 5.5 (varies widely) |

**Proton gradients as energy stores**

Cells use pH differences across membranes to do work. In mitochondria, the electron transport chain pumps protons out of the matrix, and the resulting proton gradient drives ATP synthase. In chloroplasts, protons accumulate in the thylakoid lumen (pH about 5 under light) relative to the stroma. This chemiosmotic principle depends on the logarithmic pH scale, since each unit of pH difference represents a tenfold concentration difference of $\mathrm{H^+}$.

**Mammalian regulation of blood pH**

| System | Mechanism | Response time |
| --- | --- | --- |
| Chemical buffers | Bicarbonate, phosphate, protein buffers bind or release $\mathrm{H^+}$ | Seconds |
| Respiratory | Ventilation adjusts $P_{\mathrm{CO_2}}$ | Minutes |
| Renal | Kidneys excrete $\mathrm{H^+}$ and regenerate $\mathrm{HCO_3^-}$ | Hours to days |

**Acid–base disorders**

- **Acidosis:** blood pH below about 7.35. *Respiratory acidosis* results from retained $\mathrm{CO_2}$ (hypoventilation). *Metabolic acidosis* results from gain of acid or loss of bicarbonate (for example, diabetic ketoacidosis, lactic acidosis).
- **Alkalosis:** blood pH above about 7.45. *Respiratory alkalosis* results from excessive ventilation. *Metabolic alkalosis* results from loss of acid (vomiting) or gain of base.
- **Compensation:** The unaffected system partially offsets the disturbance. For example, hyperventilation lowers $P_{\mathrm{CO_2}}$ in metabolic acidosis.

**Plant and microbial pH**

- Soil pH affects nutrient availability. Many plants grow best between roughly pH 5.5 and 7. Acidic soils can increase availability of toxic aluminum, and alkaline soils can limit iron availability.
- Many bacteria (for example, *Escherichia coli*) grow best near neutral pH but maintain internal pH around 7.5 over a wide external range. Acidophiles tolerate very low pH, and alkaliphiles tolerate high pH, each with specialized membranes and proton pumps.

### Ocean Acidification and Environmental pH

Dissolved atmospheric $\mathrm{CO_2}$ forms carbonic acid, shifting the carbonate equilibrium in seawater:

$$\mathrm{CO_2 + H_2O \rightleftharpoons H^+ + HCO_3^-}, \qquad \mathrm{H^+ + CO_3^{2-} \rightleftharpoons HCO_3^-}$$

Rising atmospheric $\mathrm{CO_2}$ has lowered average surface-ocean pH by roughly 0.1 unit since the pre-industrial era, which corresponds to about a 26% rise in $[\mathrm{H^+}]$. Reduced carbonate availability makes it harder for calcifying organisms (corals, mollusks, some plankton) to build shells and skeletons. The magnitude and ecological consequences vary by region and species.

### Measuring pH

| Method | Principle | Notes |
| --- | --- | --- |
| pH meter with glass electrode | Potential across a glass membrane depends on $\mathrm{H^+}$ activity | Calibrate with standard buffers (e.g., pH 4, 7, 10) at the sample temperature |
| Indicator dyes | Weak acids or bases whose color depends on pH | Quick, lower precision |
| Litmus and pH paper | Embedded indicators | Approximate values |
| Spectrophotometric or fluorescent probes | pH-dependent absorbance or fluorescence | Used for intracellular and organelle pH |

**Common indicators (approximate transition ranges)**

| Indicator | Color change | Range |
| --- | --- | --- |
| Methyl orange | Red to yellow | 3.1 to 4.4 |
| Bromothymol blue | Yellow to blue | 6.0 to 7.6 |
| Phenolphthalein | Colorless to pink | 8.2 to 10.0 |

**Titration**

A **titration** adds a solution of known concentration to a sample until the reaction is complete. At the *equivalence point*, moles of acid equal moles of base for a 1:1 reaction. For a strong acid with a strong base, the equivalence point is at pH 7 at 25 °C. For a weak acid with a strong base, it lies above 7 because the conjugate base is basic. The titration of a weak acid shows a **buffering region** where pH changes slowly, centered at $\mathrm{pH} = \mathrm{p}K_a$ (the half-equivalence point).

```mermaid
flowchart LR
    A["Weak acid HA, low pH"] --> B["Add OH- gradually"]
    B --> C["Buffer region: HA and A- coexist"]
    C --> D["Half-equivalence point: pH = pKa"]
    D --> E["Continue adding OH-"]
    E --> F["Equivalence point: all HA converted to A-, pH above 7"]
    F --> G["Excess OH-: pH rises steeply"]
```

**Worked titration example**

A 25.0 mL sample of acetic acid requires 20.0 mL of 0.100 M NaOH to reach the equivalence point.

$$n_{\mathrm{NaOH}} = (0.100\ \text{mol/L})(0.0200\ \text{L}) = 2.00 \times 10^{-3}\ \text{mol} = n_{\mathrm{HA}}$$



$$C_{\mathrm{HA}} = \frac{2.00 \times 10^{-3}\ \text{mol}}{0.0250\ \text{L}} = 0.0800\ \text{M}$$

### Practical Examples

**Example 1: pH of a strong base**

What is the pH of 0.0025 M $\mathrm{Ba(OH)_2}$? Each formula unit releases two hydroxide ions, so $[\mathrm{OH^-}] = 0.0050$ M, $\mathrm{pOH} = 2.30$, and $\mathrm{pH} = 11.70$.

**Example 2: comparing hydrogen-ion concentrations**

How much more acidic is gastric fluid at pH 2 than blood at pH 7.4? The difference is 5.4 pH units, giving a ratio of $10^{5.4} \approx 2.5 \times 10^{5}$.

**Example 3: preparing a pH 7.4 phosphate buffer**

Using $\mathrm{p}K_a = 7.2$:

$$\frac{[\mathrm{HPO_4^{2-}}]}{[\mathrm{H_2PO_4^-}]} = 10^{7.4 - 7.2} = 10^{0.2} \approx 1.58$$

For 100 mL of 0.10 M total phosphate, the total is 10 mmol, so $[\mathrm{HPO_4^{2-}}] \approx 6.1$ mmol and $[\mathrm{H_2PO_4^-}] \approx 3.9$ mmol. Mix appropriate volumes of stock solutions and confirm the final pH with a calibrated meter, adjusting dropwise with acid or base.

**Example 4: neutralization**

A 0.10 M HCl solution (50.0 mL) is mixed with 0.10 M NaOH (30.0 mL). The excess acid is $(0.0050 - 0.0030)\ \text{mol} = 0.0020\ \text{mol}$ in 80.0 mL total volume.

$$[\mathrm{H^+}] = \frac{0.0020\ \text{mol}}{0.0800\ \text{L}} = 0.025\ \text{M} \quad \Rightarrow \quad \mathrm{pH} = 1.60$$

**Example 5: pH and protein charge**

For a protein with pI = 6.5 placed in a buffer at pH 8.0, the protein carries a net negative charge and migrates toward the anode (positive electrode) in an electric field. At pH 5.0, the net charge is positive and it migrates toward the cathode.

**Example 6: classroom demonstration**

Red-cabbage juice contains anthocyanin pigments that change color with pH (red or pink in acid, purple near neutral, blue-green to yellow in base). Adding small amounts of vinegar, baking-soda solution, and household cleaners to separate portions illustrates the pH scale. Use appropriate safety precautions with any cleaning product.

### Common Misconceptions

- **"pH 7 is always neutral."** Neutrality means $[\mathrm{H^+}] = [\mathrm{OH^-}]$. This is pH 7 only near 25 °C.
- **"Strong" means "concentrated."** Strength refers to extent of dissociation, and concentration refers to amount per volume. A dilute strong acid and a concentrated weak acid can have similar pH.
- **"pH scale runs only from 0 to 14."** Concentrated strong acids can have negative pH, and concentrated strong bases can exceed 14.
- **"A buffer prevents pH change entirely."** Buffers only resist change, and their capacity is finite.
- **"Bicarbonate cannot buffer well at pH 7.4 because its $\mathrm{p}K_a$ is 6.1."** It works because respiration and renal function regulate the components, making it an open system.
- **"Acids always contain hydrogen and bases always contain hydroxide."** Under Brønsted–Lowry and Lewis definitions, ammonia is a base without hydroxide, and electron-pair acceptors can be acids without hydrogen.
- **"Neutralization always gives pH 7."** The result depends on the strengths of the acid and base involved.
- **"Water has no acid–base behavior."** Water is amphoteric, acting as either acid or base depending on its partner.

### Accuracy Notes and Limitations

- Numerical $\mathrm{p}K_a$ values, compartment pH values, and enzyme pH optima are approximate. They depend on temperature, ionic strength, solvent environment, and species or tissue, and published values differ between sources.
- The Henderson–Hasselbalch equation is an approximation that assumes ideal behavior and ignores activity coefficients and the contribution of water ionization at very low or very high concentrations.
- Free-amino-acid $\mathrm{p}K_a$ values do not apply directly to residues inside proteins, where the local environment can shift them by several units.
- The estimated change in ocean pH and its biological consequences vary by dataset, region, and time scale.
- Effective mitochondrial and organelle pH values depend on metabolic state and the measurement method.

**Key Points**

- Acids donate protons and bases accept them. Conjugate pairs differ by one proton.
- Water autoionizes with $K_w = 1.0 \times 10^{-14}$ at 25 °C, and $\mathrm{pH} = -\log_{10}[\mathrm{H^+}]$ is a logarithmic scale where each unit equals a tenfold change.
- Strong acids and bases dissociate completely, while weak acids are described by $K_a$ and $\mathrm{p}K_a$.
- Buffers combine a weak acid with its conjugate base, follow the Henderson–Hasselbalch equation, and work best within one unit of their $\mathrm{p}K_a$.
- Blood pH is held near 7.4 by the bicarbonate system (with lung and kidney control), phosphate, and protein buffers.
- pH determines the charge and structure of proteins, amino acids, and nucleic acids, and therefore enzyme activity.
- Proton gradients across membranes store energy for ATP synthesis.
- pH is measured with calibrated electrodes, indicators, or spectrophotometric probes, and titrations determine unknown concentrations.

**Conclusion**

Acid–base chemistry links the properties of water to the function of biological macromolecules and to whole-organism physiology. Understanding pH, $\mathrm{p}K_a$, and buffering provides the quantitative tools to predict how molecules will be charged, how enzymes will behave, how cells and organisms regulate their internal environment, and how environmental changes such as ocean acidification affect living systems.

**Related Topics**

- Properties of water and hydrogen bonding
- Solutions and concentration units
- Amino acid structure, ionization, and isoelectric point
- Protein structure, denaturation, and enzyme pH optima
- Buffer preparation and selection in laboratory practice
- Respiratory and renal regulation of acid–base balance
- Chemiosmosis, proton gradients, and ATP synthase
- Titration curves and equivalence points
- Gel electrophoresis and isoelectric focusing
- Ocean acidification and the carbonate system