## Carbon Dioxide Transport and Acid Base Balance

### Overview

Carbon dioxide, produced continuously by cellular metabolism, must be transported from tissues to the lungs for elimination. Because $CO_2$ hydration produces carbonic acid, its transport is mechanistically inseparable from systemic acid-base regulation. Approximately 200 mL of $CO_2$ is produced per minute at rest, and its efficient transport and excretion is essential for maintaining arterial pH within the narrow physiological range of 7.35–7.45.

### Forms of CO₂ Transport in Blood

$CO_2$ is carried from peripheral tissues to the lungs in three principal forms:

| Form | Approximate % of Total CO₂ Transported | Location |
| --- | --- | --- |
| Bicarbonate ion ($HCO_3^-$) | ~70% | Primarily plasma (after formation in RBCs) |
| Carbamino compounds (bound to hemoglobin) | ~23% | Within red blood cells |
| Dissolved $CO_2$ | ~7% | Plasma and RBC cytoplasm |

### Dissolved CO₂

A small fraction of $CO_2$ remains physically dissolved in plasma according to Henry's Law:

$$[CO_2]_{dissolved} = \alpha \times P_{CO_2}$$

where $\alpha$ is the solubility coefficient for $CO_2$ (approximately 0.03 mmol/L/mmHg in plasma at body temperature) and $P_{CO_2}$ is the partial pressure of carbon dioxide. $CO_2$ is roughly 20 times more soluble in plasma than oxygen, which is why this dissolved fraction, though small relative to total transport, is nonetheless significant for diffusion gradients.

### Carbamino Compound Formation

Dissolved $CO_2$ reacts reversibly with terminal amino groups of proteins, most importantly hemoglobin, to form carbamino compounds:

$$Hb\text{-}NH_2 + CO_2 \rightleftharpoons Hb\text{-}NH\text{-}COOH \rightleftharpoons Hb\text{-}NH\text{-}COO^- + H^+$$

This reaction does not require carbonic anhydrase and proceeds directly with the globin chains' N-terminal amino groups (not the heme iron, which binds $O_2$). **Deoxyhemoglobin binds $CO_2$ as carbamino compound more readily than oxyhemoglobin**, meaning $O_2$ unloading in peripheral tissues facilitates $CO_2$ loading — this reciprocal relationship is central to the Haldane effect (discussed below).

### Bicarbonate Formation: The Chloride Shift

The majority of $CO_2$ is transported as bicarbonate, generated through a sequence occurring predominantly within red blood cells:

**Step 1 — Hydration**: $CO_2$ diffuses into the erythrocyte and combines with water, catalyzed by **carbonic anhydrase** (an enzyme present in high concentration in RBCs but largely absent from plasma), accelerating a reaction that would otherwise proceed far too slowly to support gas exchange at physiological timescales:

$$CO_2 + H_2O \xrightleftharpoons[\text{anhydrase}]{\text{carbonic}} H_2CO_3$$

**Step 2 — Dissociation**: Carbonic acid dissociates rapidly and nearly completely at physiological pH:

$$H_2CO_3 \rightleftharpoons H^+ + HCO_3^-$$

**Step 3 — Buffering**: The liberated $H^+$ is buffered intracellularly, primarily by deoxyhemoglobin, which is a more effective buffer than oxyhemoglobin due to conformational differences affecting the pKa of key histidine residues.

**Step 4 — Chloride shift (Hamburger shift)**: $HCO_3^-$ accumulates intracellularly and diffuses out of the RBC into plasma down its concentration gradient via the **Band 3 anion exchanger (AE1)**, which exchanges it electroneutrally for a plasma chloride ion moving into the cell. This maintains electrochemical balance and allows continued forward reaction.

```mermaid
flowchart TD
    A[CO2 diffuses into RBC] --> B["CO2 + H2O to H2CO3 (carbonic anhydrase)"]
    B --> C["H2CO3 dissociates to H+ and HCO3-"]
    C --> D[H+ buffered by deoxyhemoglobin]
    C --> E[HCO3- effluxes to plasma]
    E --> F["Cl- enters RBC (chloride shift)"]
    D --> G[Stabilizes intracellular pH]
    E --> H[HCO3- carried in plasma to lungs]
```

At the pulmonary capillaries, all these reactions reverse: $HCO_3^-$ re-enters the RBC in exchange for $Cl^-$, recombines with $H^+$ to form $H_2CO_3$, which is dehydrated back to $CO_2$ and $H_2O$ by carbonic anhydrase, and $CO_2$ diffuses into the alveolus for exhalation.

### The Haldane Effect

The **Haldane effect** describes how the oxygenation state of hemoglobin affects its capacity to carry $CO_2$ and $H^+$: **deoxygenated hemoglobin has a higher affinity for $CO_2$ and $H^+$ than oxygenated hemoglobin.**

- In peripheral tissues, $O_2$ unloading from hemoglobin increases hemoglobin's capacity to bind $CO_2$ (as carbamino compound) and buffer $H^+$, facilitating $CO_2$ uptake precisely where it is being produced.
- In the pulmonary capillaries, $O_2$ binding to hemoglobin reduces its affinity for $CO_2$ and $H^+$, promoting their release and facilitating $CO_2$ elimination.

This effect is distinct from, but complementary to, the **Bohr effect** (whereby increased $CO_2$/$H^+$ decreases hemoglobin's affinity for $O_2$, facilitating $O_2$ unloading in metabolically active tissue). Together, the Bohr and Haldane effects describe reciprocal allosteric interactions that optimize both $O_2$ delivery and $CO_2$ removal at the same anatomical sites.

### The CO₂ Dissociation Curve

Unlike the sigmoidal oxyhemoglobin dissociation curve, the $CO_2$ dissociation curve (total blood $CO_2$ content vs. $P_{CO_2}$) is nearly linear across the physiological range, meaning blood does not become "saturated" with $CO_2$ in the way hemoglobin saturates with $O_2$. Because of the Haldane effect, the curve for deoxygenated blood lies above that for oxygenated blood at any given $P_{CO_2}$, meaning deoxygenated blood carries more total $CO_2$ at the same $P_{CO_2}$.

### Acid-Base Balance: The Bicarbonate Buffer System

The bicarbonate buffer system is the principal extracellular buffer and is quantitatively described by the **Henderson-Hasselbalch equation**:

$$pH = pK_a + \log \frac{[HCO_3^-]}{\alpha \times P_{CO_2}}$$

Using standard clinical constants ($pK_a = 6.1$, $\alpha = 0.03$ mmol/L/mmHg):

$$pH = 6.1 + \log \frac{[HCO_3^-]}{0.03 \times P_{CO_2}}$$

At normal values ($[HCO_3^-] = 24$ mmol/L, $P_{CO_2} = 40$ mmHg), this yields the normal arterial pH of approximately 7.4. The equation highlights the central clinical principle that **pH depends on the ratio of $[HCO_3^-]$ to $P_{CO_2}$**, not on their absolute values individually — a ratio of 20:1 ($HCO_3^-$:dissolved $CO_2$) corresponds to normal pH.

The bicarbonate system is described as an **"open" buffer system** because the $CO_2$ component is continuously regulated by ventilation (respiratory control) while the $HCO_3^-$ component is regulated renally, giving the body two independent physiological levers to defend pH — a key distinction from closed buffer systems (e.g., intracellular protein/phosphate buffers) with fixed total buffer capacity.

### Respiratory vs. Metabolic Acid-Base Disorders

| Disorder | Primary Change | Compensatory Response |
| --- | --- | --- |
| Respiratory acidosis | ↑ $P_{CO_2}$ (hypoventilation) | Renal $HCO_3^-$ retention (slow, days) |
| Respiratory alkalosis | ↓ $P_{CO_2}$ (hyperventilation) | Renal $HCO_3^-$ excretion (slow, days) |
| Metabolic acidosis | ↓ $HCO_3^-$ (acid gain/base loss) | Respiratory hyperventilation (fast, minutes-hours) |
| Metabolic alkalosis | ↑ $HCO_3^-$ (base gain/acid loss) | Respiratory hypoventilation (fast, minutes-hours) |

**Respiratory disturbances** arise from changes in ventilation affecting $CO_2$ elimination, and are compensated by the kidneys adjusting $HCO_3^-$ reabsorption/excretion and net acid excretion (a slower process, typically taking 3–5 days to reach maximal compensation).

**Metabolic disturbances** arise from non-respiratory changes in $H^+$ or $HCO_3^-$ (e.g., diabetic ketoacidosis, vomiting, diarrhea, renal dysfunction), and are compensated by the respiratory system adjusting alveolar ventilation to change $P_{CO_2}$ (a much faster process, occurring within minutes as chemoreceptors detect pH/$P_{CO_2}$ changes).

### Chemoreceptor Control Linking CO₂ and pH

**Central chemoreceptors**, located near the ventral medullary surface, respond primarily to changes in cerebrospinal fluid (CSF) $H^+$ concentration. Since the blood-brain barrier is relatively impermeable to $H^+$ and $HCO_3^-$ but freely permeable to $CO_2$, arterial $CO_2$ diffuses into the CSF, is hydrated (via carbonic anhydrase present in CNS tissue) to form $H_2CO_3$, which dissociates to lower CSF pH — this indirect pathway makes central chemoreceptors highly sensitive to $P_{CO_2}$ changes and the dominant drive for minute-to-minute ventilatory control under normal conditions.

**Peripheral chemoreceptors** (carotid and aortic bodies) respond directly to arterial $P_{O_2}$, $P_{CO_2}$, and $pH$, providing a faster but quantitatively smaller contribution to $CO_2$-driven ventilatory drive compared to the central chemoreceptors, and serve as the primary drive during significant hypoxemia.

```mermaid
flowchart LR
    A[Arterial PCO2 rises] --> B[CO2 crosses blood-brain barrier]
    B --> C["CO2 + H2O to H2CO3 in CSF"]
    C --> D["H2CO3 dissociates, CSF H+ rises"]
    D --> E[Central chemoreceptors stimulated]
    E --> F[Increased ventilation]
    F --> G[CO2 excreted, PCO2 falls]
    G --> A
```

### Worked Example: Interpreting an Arterial Blood Gas

**Given values**: pH = 7.28, $P_{CO_2}$ = 60 mmHg, $HCO_3^-$ = 27 mmol/L

**Analysis**:

- pH is below 7.35 → acidosis is present.
- $P_{CO_2}$ is elevated above the normal 40 mmHg → consistent with a respiratory acidosis (hypoventilation retaining $CO_2$).
- $HCO_3^-$ is mildly elevated above the normal ~24 mmol/L, suggesting the kidneys have begun compensating by retaining bicarbonate, but pH remains abnormal.

**Conclusion**: This pattern represents a **partially compensated respiratory acidosis**, consistent clinically with conditions causing alveolar hypoventilation (e.g., chronic obstructive pulmonary disease, opioid-induced respiratory depression, or neuromuscular respiratory failure). [Note: precise clinical interpretation requires correlating blood gas values with patient history and additional parameters; the pattern described here illustrates the underlying physiological logic rather than a definitive diagnostic rule.]

**Key Points**

- $CO_2$ is transported as dissolved gas (~7%), carbamino compounds bound to hemoglobin (~23%), and bicarbonate (~70%).
- Carbonic anhydrase within red blood cells catalyzes the rapid hydration of $CO_2$, enabling efficient bicarbonate formation.
- The chloride shift exchanges plasma $Cl^-$ for intracellular $HCO_3^-$, maintaining electroneutrality as bicarbonate exits red blood cells.
- The Haldane effect (deoxyhemoglobin binds $CO_2$/$H^+$ more readily) and the Bohr effect (elevated $CO_2$/$H^+$ reduces hemoglobin's $O_2$ affinity) are reciprocal allosteric phenomena that together optimize gas exchange at tissues and lungs.
- The Henderson-Hasselbalch equation shows that arterial pH depends on the ratio of $[HCO_3^-]$ to $P_{CO_2}$, giving the body independent respiratory and renal mechanisms to regulate acid-base status.
- Respiratory disorders primarily alter $P_{CO_2}$ and are compensated renally (slow); metabolic disorders primarily alter $HCO_3^-$ and are compensated respiratorily (fast).

**Related Topics**

- Oxygen Transport and the Oxyhemoglobin Dissociation Curve
- Control of Ventilation and Chemoreceptor Physiology
- Renal Regulation of Acid-Base Balance
- Buffer Systems in Blood and Tissue
- Arterial Blood Gas Interpretation
- Hypoxemia and Hypoventilation Syndromes
- Bohr and Haldane Effects in Comparative Physiology