## Acid Base Balance


### Overview

**Acid-base balance** is the regulation of hydrogen ion ($\mathrm{H^+}$) concentration in body fluids so that pH stays within a narrow range compatible with enzyme function, membrane excitability, protein structure, and ion distribution. In humans, arterial plasma pH is held at about 7.35 to 7.45 (hydrogen ion concentration of about 35 to 45 nmol/L), even though metabolism continually generates large quantities of acid.

Three lines of defense operate on different time scales:

| Line of defense | Mechanism | Time scale | Capacity |
| --- | --- | --- | --- |
| **Chemical buffers** | Bicarbonate, phosphate, proteins (including hemoglobin), bone | Instantaneous (seconds) | Limited, consumed as they buffer |
| **Respiratory regulation** | Alveolar ventilation adjusts $P_{\mathrm{CO_2}}$ | Minutes to hours | High, but only controls $\mathrm{CO_2}$ (volatile acid) |
| **Renal regulation** | Reabsorption of $\mathrm{HCO_3^-}$, excretion of acid, generation of new $\mathrm{HCO_3^-}$ | Hours to days | Very high; the only route for excreting fixed acids |

Values in this reference (concentrations, pressures, rates) are representative adult human figures and vary with species, age, altitude, diet, and disease. Many invertebrates and aquatic vertebrates regulate acid-base status through gills, ion-exchange epithelia, and hemolymph buffers instead of lungs and kidneys, and a brief comparative section appears near the end.

```mermaid
flowchart TD
    A["Acid load or base loss"] --> B["Buffers: immediate, limited"]
    B --> C["Respiratory response: minutes, adjusts PCO2"]
    C --> D["Renal response: hours to days, adjusts HCO3- and excretes acid"]
    D --> E["pH returned toward 7.40"]
    B -.->|"Sensed by chemoreceptors"| C
    C -.->|"Residual deviation"| D
```

### Acid and Base Fundamentals

#### Definitions

- A **Brønsted-Lowry acid** donates a proton; a **base** accepts one.
- A **strong acid** dissociates almost completely; a **weak acid** dissociates partially, and its conjugate base can buffer.
- **pH** is the negative base-10 logarithm of hydrogen ion activity:

$$\mathrm{pH} = -\log_{10}[\mathrm{H^+}]$$

(with $[\mathrm{H^+}]$ in mol/L, approximating activity). Because the scale is logarithmic, a change of 0.3 pH units corresponds to a doubling or halving of $[\mathrm{H^+}]$. At pH 7.40, $[\mathrm{H^+}] \approx 40$ nmol/L.

| Arterial pH | $[\mathrm{H^+}]$ (nmol/L) | Interpretation |
| --- | --- | --- |
| 7.00 | 100 | Severe acidemia |
| 7.20 | 63 | Acidemia |
| 7.40 | 40 | Normal |
| 7.60 | 25 | Alkalemia |
| 7.80 | 16 | Severe alkalemia |

Survival is generally limited to a plasma pH of about 6.8 to 7.8, though tolerance depends on the cause and duration.

**Acidemia** and **alkalemia** describe blood pH below or above normal. **Acidosis** and **alkalosis** describe the underlying processes that tend to lower or raise pH.

#### Sources of Acid

| Type | Source | Daily quantity (approx.) | Elimination |
| --- | --- | --- | --- |
| **Volatile acid** ($\mathrm{CO_2}$) | Oxidative metabolism: $\mathrm{CO_2 + H_2O \rightleftharpoons H_2CO_3 \rightleftharpoons H^+ + HCO_3^-}$ | About 15,000 to 20,000 mmol/day | Lungs |
| **Fixed (nonvolatile) acids** | Sulfuric acid (from sulfur-containing amino acids), phosphoric acid (phospholipids, phosphoproteins), organic acids (lactate, ketoacids, uric acid) | About 50 to 100 mmol/day on a typical mixed Western diet (about 1 mmol/kg/day) | Kidneys |
| **Base loss** | Fecal $\mathrm{HCO_3^-}$ loss, metabolism of organic anions in fruits and vegetables (which generates $\mathrm{HCO_3^-}$) | Variable | Kidneys, gut |

Diet influences the net acid load. High animal protein intake produces net acid; fruits and vegetables yield net alkali. Under complete oxidation, organic anions such as citrate and lactate consume $\mathrm{H^+}$ and generate bicarbonate.

### The Bicarbonate Buffer System

#### Henderson-Hasselbalch Equation

The principal extracellular buffer is the $\mathrm{CO_2/HCO_3^-}$ pair:

$$\mathrm{CO_2 + H_2O \underset{CA}{\rightleftharpoons} H_2CO_3 \rightleftharpoons H^+ + HCO_3^-}$$

The reaction is catalyzed by **carbonic anhydrase (CA)**. Because dissolved $\mathrm{CO_2}$ is proportional to $P_{\mathrm{CO_2}}$, the Henderson-Hasselbalch equation is written:

$$\mathrm{pH} = pK_a + \log_{10}\frac{[\mathrm{HCO_3^-}]}{0.03 \times P_{\mathrm{CO_2}}}$$

with $pK_a \approx 6.1$ at 37 °C, $[\mathrm{HCO_3^-}]$ in mmol/L, $P_{\mathrm{CO_2}}$ in mmHg, and 0.03 mmol/L/mmHg the solubility coefficient of $\mathrm{CO_2}$ in plasma.

**Example (normal arterial values)**

With $[\mathrm{HCO_3^-}] = 24$ mmol/L and $P_{\mathrm{CO_2}} = 40$ mmHg:

$$\mathrm{pH} = 6.1 + \log_{10}\frac{24}{0.03 \times 40} = 6.1 + \log_{10}\frac{24}{1.2} = 6.1 + \log_{10}(20) \approx 7.40$$

The ratio of 20:1 (bicarbonate to dissolved $\mathrm{CO_2}$) sets pH at 7.40. Maintaining this ratio, rather than absolute concentrations, is what matters.

#### Why Bicarbonate Is Effective Despite a $pK_a$ of 6.1

The $pK_a$ is well below plasma pH, which would suggest poor buffering. It is effective because the system is **open**: the lungs regulate $\mathrm{CO_2}$ and the kidneys regulate $\mathrm{HCO_3^-}$, so the components are maintained and replenished independently. Plasma $\mathrm{HCO_3^-}$ is also present at high concentration (about 24 mmol/L).

```mermaid
flowchart LR
    A["Metabolism produces CO2"] --> B["CO2 + H2O <-> H2CO3 <-> H+ + HCO3-"]
    B --> C["Lungs excrete CO2 (ventilation controls PCO2)"]
    B --> D["Kidneys regulate HCO3- (reabsorb, generate)"]
    C --> E["Ratio HCO3- : 0.03 x PCO2 sets pH"]
    D --> E
```

### Other Buffer Systems

| Buffer | Location | Relative contribution | Notes |
| --- | --- | --- | --- |
| **Bicarbonate** | Extracellular fluid | Major extracellular buffer | Open system |
| **Hemoglobin** | Erythrocytes | Major buffer for $\mathrm{CO_2}$-derived $\mathrm{H^+}$ | Deoxyhemoglobin binds $\mathrm{H^+}$ more avidly than oxyhemoglobin (Haldane effect) |
| **Plasma proteins** (albumin) | Plasma | Moderate | Imidazole groups of histidine residues ($pK \approx 6.0$ to 7.0) |
| **Intracellular proteins** | Cells | Large | About half or more of buffering of fixed acid loads |
| **Phosphate** ($\mathrm{HPO_4^{2-}/H_2PO_4^-}$) | Intracellular fluid, urine | Small in plasma; important in urine | $pK_a \approx 6.8$; near-ideal for urine buffering |
| **Bone** | Skeleton | Substantial in chronic acid loads | Dissolution of bone carbonate and phosphate releases base, a mechanism contributing to bone loss in chronic acidosis |

**Isohydric principle.** All buffer pairs in a solution are in equilibrium with the same $[\mathrm{H^+}]$, so a change in one pair's ratio is reflected in all. Therefore, measuring the bicarbonate system gives information about the whole buffer set.

#### Buffering Power

Buffering capacity is the amount of strong acid or base needed to change pH by one unit:

$$\beta = \frac{\Delta [\mathrm{base}]}{\Delta \mathrm{pH}}$$

It is greatest when pH equals the buffer's $pK_a$ and when buffer concentration is high.

### Respiratory Regulation

The lungs control $P_{\mathrm{CO_2}}$ through alveolar ventilation, and arterial $P_{\mathrm{CO_2}}$ is inversely proportional to alveolar ventilation:

$$P_{\mathrm{aCO_2}} = \frac{k \cdot \dot{V}_{\mathrm{CO_2}}}{\dot{V}_A}$$

where $\dot{V}_{\mathrm{CO_2}}$ is the rate of $\mathrm{CO_2}$ production and $\dot{V}_A$ is alveolar ventilation. Doubling alveolar ventilation about halves $P_{\mathrm{aCO_2}}$ (assuming constant $\mathrm{CO_2}$ production).

| Feature | Description |
| --- | --- |
| **Sensors** | Central chemoreceptors (medullary, responding to $\mathrm{H^+}$ in cerebrospinal fluid, derived from $\mathrm{CO_2}$ crossing the blood-brain barrier); peripheral chemoreceptors (carotid and aortic bodies, responding to $P_{\mathrm{O_2}}$, $P_{\mathrm{CO_2}}$, and $\mathrm{H^+}$) |
| **Effector** | Respiratory muscles under control of the medullary respiratory centers |
| **Time to respond** | Begins within minutes; reaches its main effect within hours |
| **Compensation limit** | Respiratory compensation for metabolic acidosis cannot fully restore pH; it typically returns pH about 50 to 75% toward normal |

Acidemia stimulates ventilation (lowering $P_{\mathrm{CO_2}}$), while alkalemia suppresses it, though hypoventilation is limited by the need for oxygen. The respiratory system buffers only against a change in $\mathrm{HCO_3^-}$, not against a change in $\mathrm{CO_2}$ itself. Respiratory disorders therefore require renal compensation.

### Renal Regulation

The kidney regulates acid-base balance through three coordinated functions:

1. **Reabsorption of filtered $\mathrm{HCO_3^-}$** (prevents loss of base).
2. **Excretion of titratable acid** (buffered $\mathrm{H^+}$, mainly as phosphate).
3. **Excretion of ammonium ($\mathrm{NH_4^+}$)**, which generates new $\mathrm{HCO_3^-}$ and is the main adaptable component.

Each day the kidneys must reabsorb all of the filtered bicarbonate and also excrete the daily fixed-acid load.

#### Filtered Bicarbonate

$$\text{Filtered } \mathrm{HCO_3^-} = \mathrm{GFR} \times P_{\mathrm{HCO_3^-}} \approx 125\ \mathrm{mL/min} \times 24\ \mathrm{mmol/L} = 3.0\ \mathrm{mmol/min} \approx 4300\ \mathrm{mmol/day}$$

Almost all of this is reabsorbed, and any loss of filtered bicarbonate in urine is equivalent to the addition of acid to the body.

#### Bicarbonate Reabsorption by Segment

| Segment | Fraction of filtered $\mathrm{HCO_3^-}$ reabsorbed (approx.) | Mechanism |
| --- | --- | --- |
| **Proximal tubule** | About 80 to 90% | Apical NHE3 ($\mathrm{Na^+/H^+}$ exchange) and $\mathrm{H^+}$-ATPase secrete $\mathrm{H^+}$; luminal carbonic anhydrase IV converts $\mathrm{H_2CO_3}$ to $\mathrm{CO_2}$; $\mathrm{CO_2}$ diffuses in; cytosolic carbonic anhydrase II regenerates $\mathrm{H^+}$ and $\mathrm{HCO_3^-}$; basolateral NBCe1 ($\mathrm{Na^+/3HCO_3^-}$ cotransport) exports $\mathrm{HCO_3^-}$ |
| **Thick ascending limb** | About 10 to 15% | NHE3 and $\mathrm{H^+}$-ATPase; basolateral exit through $\mathrm{Cl^-/HCO_3^-}$ exchange and $\mathrm{K^+/HCO_3^-}$ cotransport |
| **Distal nephron (collecting duct)** | Remainder | Type A intercalated cells secrete $\mathrm{H^+}$ (apical $\mathrm{H^+}$-ATPase, $\mathrm{H^+/K^+}$-ATPase) against steep gradients, and return $\mathrm{HCO_3^-}$ through basolateral AE1 ($\mathrm{Cl^-/HCO_3^-}$ exchanger) |

```mermaid
flowchart LR
    subgraph Lumen
        L1["Filtered HCO3-"] --> L2["H2CO3"]
        L2 --> L3["CO2 + H2O (carbonic anhydrase IV)"]
    end
    subgraph Proximal tubule cell
        C1["CO2 + H2O (carbonic anhydrase II)"] --> C2["H+ + HCO3-"]
    end
    subgraph Blood
        B1["HCO3- to blood"]
    end
    L3 -->|"CO2 diffuses in"| C1
    C2 -->|"H+ out via NHE3 (in exchange for Na+)"| L1
    C2 -->|"HCO3- out via NBCe1"| B1
```

Reabsorption of filtered bicarbonate conserves base but does not generate **new** bicarbonate. The $\mathrm{H^+}$ secreted is consumed by the filtered $\mathrm{HCO_3^-}$ and does not appear in the final urine.

Bicarbonate reabsorption is raised by acidosis, high $P_{\mathrm{CO_2}}$, angiotensin II, aldosterone, and volume depletion with hypochloremia and hypokalemia; it is lowered by volume expansion, PTH, and carbonic anhydrase inhibitors such as acetazolamide.

#### Titratable Acid

Secreted $\mathrm{H^+}$ combines with non-bicarbonate urinary buffers. The principal one is phosphate:

$$\mathrm{HPO_4^{2-} + H^+ \rightarrow H_2PO_4^-}$$

The amount of $\mathrm{H^+}$ excreted this way is measured by titrating the urine with $\mathrm{NaOH}$ back to blood pH (7.40), and is therefore called **titratable acid (TA)**. Because phosphate's $pK_a$ is 6.8 and urine pH can fall to about 4.5, phosphate is an efficient urinary buffer. Typical TA excretion is about 10 to 40 mmol/day, and it is limited by the amount of filtered phosphate, which cannot be increased greatly in acidosis. Other contributors include creatinine and urate.

When $\mathrm{H^+}$ is excreted as TA, each secreted $\mathrm{H^+}$ is accompanied by a new $\mathrm{HCO_3^-}$ added to the blood.

#### Ammonium Excretion

Ammonium excretion is the major **adaptive** response to a sustained acid load, since it can increase several-fold (from about 30 to 50 mmol/day to 150 to 250 mmol/day or more in chronic acidosis).

**Pathway:**

1. **Ammoniagenesis.** In proximal tubule cells, glutamine is taken up (basolateral SNAT3 and apical transporters) and metabolized by phosphate-dependent glutaminase to glutamate and $\mathrm{NH_4^+}$. Glutamate is converted to $\alpha$-ketoglutarate by glutamate dehydrogenase (releasing a second $\mathrm{NH_4^+}$), and $\alpha$-ketoglutarate is metabolized (to glucose or $\mathrm{CO_2}$) producing two $\mathrm{HCO_3^-}$.

$$\text{Glutamine} \rightarrow 2\,\mathrm{NH_4^+} + 2\,\mathrm{HCO_3^-}$$

2. **Secretion into the lumen.** $\mathrm{NH_4^+}$ is secreted into proximal tubular fluid through NHE3 (substituting for $\mathrm{H^+}$) and as $\mathrm{NH_3}$ with $\mathrm{H^+}$ trapping.
3. **Medullary recycling.** In the thick ascending limb, $\mathrm{NH_4^+}$ is reabsorbed by NKCC2 (substituting for $\mathrm{K^+}$) and accumulates in the medullary interstitium.
4. **Collecting duct secretion.** Uncharged $\mathrm{NH_3}$ crosses into the collecting duct lumen via Rhesus glycoproteins (Rhbg basolateral, Rhcg apical), and is trapped as $\mathrm{NH_4^+}$ by luminal $\mathrm{H^+}$ (from intercalated-cell $\mathrm{H^+}$ secretion). Acid urine thus promotes ammonium excretion.

```mermaid
flowchart TD
    A["Glutamine in proximal tubule cell"] --> B["Glutaminase and glutamate dehydrogenase"]
    B --> C["2 NH4+ and 2 HCO3- generated"]
    C -->|"HCO3- to blood (new bicarbonate)"| D["Plasma HCO3- increases"]
    C -->|"NH4+ secreted via NHE3"| E["Proximal lumen"]
    E --> F["TAL: NH4+ reabsorbed via NKCC2; medullary accumulation"]
    F --> G["Collecting duct: NH3 diffuses via Rhcg, trapped as NH4+ by H+"]
    G --> H["NH4+ excreted in urine (net acid excretion)"]
```

Because the excreted $\mathrm{NH_4^+}$ comes with a newly synthesized $\mathrm{HCO_3^-}$ returned to the blood, ammonium excretion produces net acid excretion. Ammoniagenesis is stimulated by acidosis, hypokalemia, and glucocorticoids, and suppressed by hyperkalemia (reducing net acid excretion, a mechanism contributing to the acidosis of hyperkalemic states).

#### Net Acid Excretion

$$\mathrm{NAE} = U_{\mathrm{NH_4^+}}\dot{V} + U_{\mathrm{TA}}\dot{V} - U_{\mathrm{HCO_3^-}}\dot{V}$$

At steady state on a typical diet, net acid excretion equals the net endogenous acid production (about 50 to 100 mmol/day). In metabolic acidosis, renal NAE increases substantially, whereas in alkalosis, NAE decreases and $\mathrm{HCO_3^-}$ is excreted.

**Example (illustrative values)**

A patient excretes urine with $\mathrm{NH_4^+}$ 40 mmol/L, TA 12 mmol/L, and $\mathrm{HCO_3^-}$ 0 mmol/L at a urine flow of 1.5 L/day:

$$\mathrm{NAE} = (40 + 12 - 0) \times 1.5 = 78\ \mathrm{mmol/day}$$

This is in the range required to balance the typical daily fixed-acid load.

#### Hormonal and Other Modulators of Renal Acid Handling

| Factor | Effect on acid-base handling |
| --- | --- |
| **Aldosterone** | Stimulates $\mathrm{H^+}$ secretion by type A intercalated cells (via $\mathrm{H^+}$-ATPase) and increases $\mathrm{Na^+}$ entry, which makes the lumen more negative and favors $\mathrm{H^+}$ and $\mathrm{K^+}$ secretion |
| **Angiotensin II** | Increases NHE3 activity and proximal $\mathrm{HCO_3^-}$ reabsorption |
| **PTH** | Inhibits proximal $\mathrm{HCO_3^-}$ reabsorption |
| **Potassium** | Hypokalemia increases ammoniagenesis and $\mathrm{H^+}$ secretion (alkalosis tendency); hyperkalemia suppresses ammoniagenesis (acidosis tendency) |
| **Chloride and volume status** | Volume depletion with chloride depletion increases bicarbonate reabsorption and maintains metabolic alkalosis |
| **Glucocorticoids** | Increase ammoniagenesis and NHE3 activity |
| **$P_{\mathrm{CO_2}}$** | Raised $P_{\mathrm{CO_2}}$ increases proximal $\mathrm{H^+}$ secretion (renal compensation for respiratory acidosis) |

### Quantitative Assessment of Acid-Base Status

#### Key Measured and Derived Values

| Parameter | Normal (arterial) | Notes |
| --- | --- | --- |
| pH | 7.35 to 7.45 |  |
| $P_{\mathrm{aCO_2}}$ | 35 to 45 mmHg | Respiratory component |
| $[\mathrm{HCO_3^-}]$ | 22 to 26 mmol/L | Metabolic component |
| Base excess | About -2 to +2 mmol/L | Amount of strong acid or base needed to restore pH 7.40 at $P_{\mathrm{CO_2}}$ 40 mmHg |
| Venous blood | pH about 0.03 to 0.05 lower, $P_{\mathrm{CO_2}}$ about 6 mmHg higher |  |

#### Anion Gap

The **anion gap** helps classify metabolic acidosis by estimating unmeasured anions:

$$\mathrm{AG} = [\mathrm{Na^+}] - ([\mathrm{Cl^-}] + [\mathrm{HCO_3^-}])$$

The normal value is about 8 to 12 mmol/L when $\mathrm{K^+}$ is excluded (reference ranges vary with the laboratory method). Albumin is the main unmeasured anion, so the gap falls in hypoalbuminemia: a common correction adds roughly 2.5 mmol/L for every 1 g/dL fall in albumin below 4 g/dL.

**Example (illustrative values)**

$[\mathrm{Na^+}] = 140$, $[\mathrm{Cl^-}] = 104$, $[\mathrm{HCO_3^-}] = 14$ mmol/L:

$$\mathrm{AG} = 140 - (104 + 14) = 22\ \mathrm{mmol/L}$$

This is elevated, suggesting accumulation of unmeasured anions (for example lactate or ketoanions).

#### Urine Anion Gap

$$\mathrm{UAG} = [\mathrm{Na^+}]_U + [\mathrm{K^+}]_U - [\mathrm{Cl^-}]_U$$

A negative UAG suggests ample urinary $\mathrm{NH_4^+}$ (the unmeasured cation, excreted with $\mathrm{Cl^-}$), as in gastrointestinal bicarbonate loss. A positive UAG in a patient with non-anion-gap acidosis suggests impaired renal ammonium excretion (for example renal tubular acidosis). [Inference] The UAG is an indirect estimate and is unreliable when other unmeasured anions are present (for example ketoanions) or at low urinary sodium.

### Disorders of Acid-Base Balance

#### Classification

| Disorder | Primary change | Compensatory response | Typical causes |
| --- | --- | --- | --- |
| **Metabolic acidosis** | $\downarrow \mathrm{HCO_3^-}$ | $\downarrow P_{\mathrm{CO_2}}$ (hyperventilation) | See below |
| **Metabolic alkalosis** | $\uparrow \mathrm{HCO_3^-}$ | $\uparrow P_{\mathrm{CO_2}}$ (hypoventilation, limited) | Vomiting, diuretics, mineralocorticoid excess |
| **Respiratory acidosis** | $\uparrow P_{\mathrm{CO_2}}$ | $\uparrow \mathrm{HCO_3^-}$ (renal retention; acute buffering then chronic renal adaptation) | Hypoventilation: COPD, sedation, neuromuscular disease |
| **Respiratory alkalosis** | $\downarrow P_{\mathrm{CO_2}}$ | $\downarrow \mathrm{HCO_3^-}$ | Hyperventilation: anxiety, hypoxemia, pregnancy, high altitude, salicylate toxicity |

```mermaid
flowchart TD
    A["Check arterial pH"] --> B{"pH < 7.35 ?"}
    B -->|"Yes: acidemia"| C{"Primary change?"}
    B -->|"No, pH > 7.45: alkalemia"| D{"Primary change?"}
    C -->|"Low HCO3-"| E["Metabolic acidosis: calculate anion gap"]
    C -->|"High PCO2"| F["Respiratory acidosis"]
    D -->|"High HCO3-"| G["Metabolic alkalosis"]
    D -->|"Low PCO2"| H["Respiratory alkalosis"]
    E --> I["Assess compensation and look for mixed disorder"]
    F --> I
    G --> I
    H --> I
```

#### Metabolic Acidosis

| Category | Mechanism | Anion gap | Examples |
| --- | --- | --- | --- |
| **High anion gap** | Addition of an acid with an unmeasured anion | Elevated | Lactic acidosis, diabetic and alcoholic ketoacidosis, uremia (retained sulfate and phosphate), toxic alcohols (methanol, ethylene glycol), salicylates, pyroglutamic acid |
| **Normal anion gap (hyperchloremic)** | Loss of $\mathrm{HCO_3^-}$ or impaired renal acid excretion, with a compensatory rise in $\mathrm{Cl^-}$ | Normal | Diarrhea, renal tubular acidosis, carbonic anhydrase inhibitors, early renal failure, large volume saline infusion |

**Renal tubular acidosis (RTA)** types:

| Type | Defect | Urine pH during acidosis | Plasma $\mathrm{K^+}$ | Notes |
| --- | --- | --- | --- | --- |
| **Type 1 (distal)** | Failure of intercalated cell $\mathrm{H^+}$ secretion (for example $\mathrm{H^+}$-ATPase or AE1 defects; autoimmune disease; amphotericin) | Above about 5.3 | Low | Kidney stones, nephrocalcinosis, bone disease |
| **Type 2 (proximal)** | Impaired proximal $\mathrm{HCO_3^-}$ reabsorption (often with Fanconi syndrome) | Can fall below about 5.3 once the plasma bicarbonate is low enough that the filtered load is reabsorbed | Low | Bicarbonaturia at normal plasma levels |
| **Type 4** | Aldosterone deficiency or resistance, reducing $\mathrm{H^+}$ and $\mathrm{K^+}$ secretion and ammoniagenesis | Often below about 5.3 | High | Common in diabetic nephropathy; related to hyporeninemic hypoaldosteronism |

**Effects of acidemia:** increased ventilation (Kussmaul breathing), reduced cardiac contractility and vascular responsiveness to catecholamines at severe levels, hyperkalemia (shift of $\mathrm{K^+}$ out of cells, particularly with mineral acidosis), insulin resistance, bone demineralization in chronic acidosis, and protein catabolism.

#### Metabolic Alkalosis

Generation requires a gain of $\mathrm{HCO_3^-}$ or loss of acid; **maintenance** requires impaired renal $\mathrm{HCO_3^-}$ excretion.

| Type | Urine chloride | Mechanism | Examples |
| --- | --- | --- | --- |
| **Chloride-responsive** | Low (below about 20 mmol/L) | Volume and chloride depletion enhance $\mathrm{HCO_3^-}$ reabsorption and aldosterone-driven $\mathrm{H^+}$ secretion | Vomiting, nasogastric suction, diuretic use (contraction alkalosis) |
| **Chloride-resistant** | High (above about 20 mmol/L) | Mineralocorticoid excess or severe hypokalemia | Primary hyperaldosteronism, Cushing syndrome, Bartter and Gitelman syndromes, licorice excess |

Respiratory compensation is limited because hypoventilation reduces oxygenation.

#### Respiratory Disorders

- **Acute respiratory acidosis:** $P_{\mathrm{CO_2}}$ rises; plasma $\mathrm{HCO_3^-}$ increases only slightly (about 1 mmol/L per 10 mmHg rise) by buffering.
- **Chronic respiratory acidosis:** renal retention of $\mathrm{HCO_3^-}$ (increased ammoniagenesis and $\mathrm{H^+}$ secretion) raises $\mathrm{HCO_3^-}$ by about 3.5 to 4 mmol/L per 10 mmHg rise in $P_{\mathrm{CO_2}}$ over days.
- **Acute respiratory alkalosis:** $\mathrm{HCO_3^-}$ falls about 2 mmol/L per 10 mmHg fall in $P_{\mathrm{CO_2}}$.
- **Chronic respiratory alkalosis:** $\mathrm{HCO_3^-}$ falls about 4 to 5 mmol/L per 10 mmHg fall in $P_{\mathrm{CO_2}}$.

The compensation rules below are empirical approximations from clinical studies, and the true response varies among individuals.

#### Expected Compensation

| Disorder | Expected compensation (empirical rule) |
| --- | --- |
| Metabolic acidosis | $P_{\mathrm{CO_2}} \approx 1.5 \times [\mathrm{HCO_3^-}] + 8 \pm 2$ (Winter's formula) |
| Metabolic alkalosis | $P_{\mathrm{CO_2}}$ rises about 0.6 to 0.7 mmHg per 1 mmol/L rise in $\mathrm{HCO_3^-}$ (wide variation) |
| Acute respiratory acidosis | $\Delta \mathrm{HCO_3^-} \approx +1$ per +10 mmHg $P_{\mathrm{CO_2}}$ |
| Chronic respiratory acidosis | $\Delta \mathrm{HCO_3^-} \approx +3.5$ to $+4$ per +10 mmHg $P_{\mathrm{CO_2}}$ |
| Acute respiratory alkalosis | $\Delta \mathrm{HCO_3^-} \approx -2$ per -10 mmHg $P_{\mathrm{CO_2}}$ |
| Chronic respiratory alkalosis | $\Delta \mathrm{HCO_3^-} \approx -4$ to $-5$ per -10 mmHg $P_{\mathrm{CO_2}}$ |

If the measured value lies outside the expected range, a **mixed disorder** is likely.

#### Delta-Delta Ratio

In a high-anion-gap metabolic acidosis, the ratio of the rise in anion gap to the fall in bicarbonate helps detect a coexisting disorder:

$$\Delta\Delta = \frac{\mathrm{AG} - 12}{24 - [\mathrm{HCO_3^-}]}$$

A ratio of about 1 to 2 suggests a pure high-anion-gap acidosis. A ratio below 1 suggests a coexisting non-anion-gap acidosis, and a ratio above 2 suggests a coexisting metabolic alkalosis or preexisting high bicarbonate. [Inference] These cutoffs are guides rather than sharp diagnostic thresholds.

### Worked Example: Interpreting a Blood Gas

```python
import math

def ph_from_hh(hco3_mmol_l: float, pco2_mmhg: float, pka: float = 6.1) -> float:
    """Henderson-Hasselbalch: pH from bicarbonate and PCO2."""
    return pka + math.log10(hco3_mmol_l / (0.03 * pco2_mmhg))

def anion_gap(na: float, cl: float, hco3: float) -> float:
    return na - (cl + hco3)

def winters_expected_pco2(hco3: float) -> float:
    return 1.5 * hco3 + 8

def delta_delta(ag: float, hco3: float, normal_ag: float = 12.0, normal_hco3: float = 24.0) -> float:
    return (ag - normal_ag) / (normal_hco3 - hco3)

def classify(ph: float, pco2: float, hco3: float) -> str:
    if 7.35 <= ph <= 7.45:
        return "Normal or fully compensated/mixed (check further)"
    if ph < 7.35:
        if hco3 < 22 and pco2 <= 45:
            return "Metabolic acidosis"
        if pco2 > 45:
            return "Respiratory acidosis (possibly mixed)"
        return "Acidemia (indeterminate)"
    if hco3 > 26:
        return "Metabolic alkalosis"
    if pco2 < 35:
        return "Respiratory alkalosis"
    return "Alkalemia (indeterminate)"

# Illustrative patient: suspected diabetic ketoacidosis
na, cl, hco3, pco2 = 140.0, 104.0, 10.0, 26.0

ph = ph_from_hh(hco3, pco2)
ag = anion_gap(na, cl, hco3)
exp_pco2 = winters_expected_pco2(hco3)
dd = delta_delta(ag, hco3)

print(f"Calculated pH: {ph:.2f}")
print(f"Classification: {classify(ph, pco2, hco3)}")
print(f"Anion gap: {ag:.0f} mmol/L")
print(f"Expected PCO2 (Winter's): {exp_pco2 - 2:.0f} to {exp_pco2 + 2:.0f} mmHg (measured {pco2:.0f})")
print(f"Delta-delta ratio: {dd:.2f}")
```

**Output**



```
Calculated pH: 7.28
Classification: Metabolic acidosis
Anion gap: 26 mmol/L
Expected PCO2 (Winter's): 21 to 25 mmHg (measured 26)
Delta-delta ratio: 1.00
```

**Interpretation.** The low pH and low bicarbonate indicate metabolic acidosis, and the elevated anion gap (26 mmol/L) suggests unmeasured anions (for example ketoanions). The measured $P_{\mathrm{CO_2}}$ of 26 mmHg is slightly above the expected range of 21 to 25 mmHg, which suggests that respiratory compensation is incomplete, or a modest coexisting respiratory acidosis. A delta-delta ratio of about 1.0 is consistent with a pure high-anion-gap process. The values are illustrative, and clinical interpretation must integrate history and other laboratory findings.

### Integration of Respiratory and Renal Responses

```mermaid
flowchart TD
    A["Metabolic acidosis: HCO3- falls, pH falls"] --> B["Chemoreceptors detect H+"]
    B --> C["Hyperventilation: PCO2 falls (minutes to hours)"]
    A --> D["Kidney: increased NH4+ excretion and HCO3- generation (days)"]
    C --> E["pH partly restored"]
    D --> F["HCO3- gradually restored; pH approaches normal when cause is removed"]
    G["Respiratory acidosis: PCO2 rises"] --> H["Immediate cell buffering: small HCO3- rise"]
    H --> I["Kidney: increased H+ secretion, ammoniagenesis, HCO3- retention (3 to 5 days)"]
    I --> J["Chronic compensation: HCO3- elevated"]
```

| Compensation | Responding organ | Delay to full effect |
| --- | --- | --- |
| Respiratory compensation of metabolic disorders | Lungs | Begins in minutes; near complete in about 12 to 24 hours |
| Renal compensation of respiratory disorders | Kidneys | Takes about 3 to 5 days to reach steady state |
| Metabolic correction by kidney | Kidneys | Days |

### Cellular and Electrolyte Interactions

- **Potassium.** Acidemia, particularly from mineral acids, shifts $\mathrm{K^+}$ out of cells (as $\mathrm{H^+}$ enters in exchange), raising plasma $\mathrm{K^+}$; organic acidosis such as lactic acidosis shifts potassium less. Alkalemia moves $\mathrm{K^+}$ into cells. Insulin, catecholamines, and other factors also modify this relationship. The effect size (often quoted as around 0.6 mmol/L change in plasma $\mathrm{K^+}$ per 0.1 unit pH change) is highly variable. [Inference] This quoted rule is a rough estimate and is not reliable for individual patients.
- **Calcium.** Alkalosis increases protein binding of $\mathrm{Ca^{2+}}$ and lowers ionized calcium, which can cause tetany and paresthesia. Acidosis raises ionized calcium.
- **Hemoglobin-oxygen affinity.** Acidosis and high $P_{\mathrm{CO_2}}$ decrease oxygen affinity (Bohr effect), favoring oxygen release to tissues. Chronic acidosis reduces erythrocyte 2,3-bisphosphoglycerate (2,3-BPG) over time, partly offsetting this effect.
- **Chloride-bicarbonate shift.** In red cells, $\mathrm{HCO_3^-}$ leaves in exchange for $\mathrm{Cl^-}$ (band 3 / AE1), the "chloride shift," which transports $\mathrm{CO_2}$ in plasma as bicarbonate.

### Strong Ion (Stewart) Approach

An alternative framework by Stewart treats pH as dependent on three independent variables: $P_{\mathrm{CO_2}}$, the **strong ion difference (SID)**, and total weak acid concentration ($A_{\mathrm{TOT}}$, mainly albumin and phosphate).

$$\mathrm{SID} = ([\mathrm{Na^+}] + [\mathrm{K^+}] + [\mathrm{Ca^{2+}}] + [\mathrm{Mg^{2+}}]) - ([\mathrm{Cl^-}] + [\text{lactate}^-])$$

A decrease in SID (for example, from a chloride load) acidifies plasma, and an increase alkalinizes it. In this view, $\mathrm{HCO_3^-}$ and $\mathrm{H^+}$ are dependent variables rather than primary causes. The approach and the traditional Henderson-Hasselbalch approach are mathematically compatible and describe the same system, but they emphasize different explanatory variables. [Inference] Whether the Stewart approach improves clinical decision-making over simpler methods remains debated.

### Comparative Physiology

Acid-base regulation differs among animals.

| Group | Principal mechanism |
| --- | --- |
| **Mammals** | Lungs ($\mathrm{CO_2}$), kidneys ($\mathrm{HCO_3^-}$, $\mathrm{NH_4^+}$, titratable acid) |
| **Birds** | Similar to mammals; avian kidneys excrete acid as ammonium and urate, and respiratory compensation is strong |
| **Fish (water-breathing)** | Gills are the primary site of acid-base regulation via $\mathrm{Na^+/H^+}$ exchange and $\mathrm{Cl^-/HCO_3^-}$ exchange in ionocytes; the kidney plays a smaller role. Because water has a high $\mathrm{CO_2}$ capacitance, blood $P_{\mathrm{CO_2}}$ is low (a few mmHg) and bicarbonate is the main variable |
| **Amphibians, reptiles** | Both pulmonary and cutaneous (amphibians) routes; plasma pH varies with temperature (ectotherms maintain nearly constant relative alkalinity) |
| **Terrestrial invertebrates (insects)** | Hemolymph buffered by proteins and bicarbonate; Malpighian tubules and hindgut adjust ion and acid excretion; tracheal ventilation controls $\mathrm{CO_2}$ |
| **Marine invertebrates** | Gills and body surface exchange $\mathrm{H^+}$ and $\mathrm{HCO_3^-}$; shell-bearing species (molluscs, crustaceans) can buffer with $\mathrm{CaCO_3}$ dissolution |

**Temperature and pH in ectotherms.** The **alpha-stat hypothesis** proposes that the ionization state of histidine imidazole groups (the $\alpha$ fraction) is held roughly constant as body temperature changes, so blood pH rises as temperature falls (about -0.015 to -0.018 pH units per °C). [Inference] The universality of this strategy is debated, and some animals during hibernation or diving may follow different rules.

### Clinical and Therapeutic Considerations

| Situation | General approach |
| --- | --- |
| Diabetic ketoacidosis | Treat the cause (insulin, fluids, potassium monitoring); bicarbonate is reserved for severe acidemia |
| Lactic acidosis | Restore perfusion and oxygen delivery; treat the underlying cause |
| Chronic kidney disease with metabolic acidosis | Alkali therapy (for example sodium bicarbonate) is commonly used to slow progression and reduce bone and muscle effects [Inference] Optimal targets remain under study |
| Diarrhea-related acidosis | Fluid and bicarbonate replacement |
| Vomiting-related alkalosis | Saline and potassium replacement (chloride-responsive) |
| Respiratory acidosis | Improve ventilation; avoid excessive oxygen in chronic $\mathrm{CO_2}$ retainers |
| Salicylate poisoning | Urinary alkalinization and dialysis in severe cases |

This section summarizes general physiological principles and is not clinical guidance; management decisions depend on the individual patient.

### Experimental and Laboratory Methods

| Method | Measures | Application |
| --- | --- | --- |
| Blood gas analysis (electrodes) | pH, $P_{\mathrm{CO_2}}$, $P_{\mathrm{O_2}}$; derived $\mathrm{HCO_3^-}$, base excess | Clinical assessment |
| Total $\mathrm{CO_2}$ (serum bicarbonate) | $\mathrm{HCO_3^-}$ plus dissolved $\mathrm{CO_2}$ | Routine chemistry panel |
| Urine pH and electrolytes | Renal acid handling | Anion gap, RTA evaluation |
| Urine ammonium | Renal ammonium excretion | Specialized testing |
| Intracellular pH fluorescent dyes (BCECF) | Cell pH | Mechanistic studies |
| $^{31}$P NMR spectroscopy | Intracellular pH from the phosphate chemical shift | Tissue pH measurement |
| Isolated tubule microperfusion | Transporter function by segment | Renal physiology research |
| Knockout and transgenic mouse models | Role of specific transporters (for example, AE1, pendrin, $\mathrm{H^+}$-ATPase subunits) | Pathophysiology of inherited acidosis |

### Common Misconceptions

- **"Bicarbonate is a poor buffer because its $pK_a$ (6.1) is far from 7.4."** It is highly effective because the system is open and its components are independently regulated by the lungs and kidneys.
- **"The lungs can excrete all the acid the body produces."** The lungs excrete only the volatile acid ($\mathrm{CO_2}$). Fixed acids can only be eliminated by the kidneys.
- **"Reabsorbing bicarbonate corrects acidosis."** Reabsorption conserves base but does not add new bicarbonate. Only net acid excretion (titratable acid plus ammonium) generates new bicarbonate.
- **"Urine pH tells you how much acid is excreted."** Most acid excretion is as $\mathrm{NH_4^+}$, which does not lower urine pH. A low pH reflects only free $\mathrm{H^+}$, which is a trivial amount (at pH 4.5, about 0.03 mmol/L).
- **"Respiratory compensation fully restores pH."** Compensation is partial in most disorders. A normal pH with abnormal $P_{\mathrm{CO_2}}$ and $\mathrm{HCO_3^-}$ suggests a mixed disorder rather than full compensation in many cases.
- **"Alkalosis is harmless."** Severe alkalemia can cause arrhythmias, reduced cerebral blood flow, hypocalcemic tetany, and hypokalemia.
- **"A normal anion gap excludes metabolic acidosis."** Hyperchloremic (non-gap) metabolic acidosis has a normal anion gap.
- **"The kidney responds to acid loads immediately."** The renal response in ammoniagenesis takes days to reach maximum.

**Key Points**

- pH is held at about 7.40 by buffers (immediate), respiratory control of $P_{\mathrm{CO_2}}$ (minutes to hours), and renal control of $\mathrm{HCO_3^-}$ and net acid excretion (hours to days).
- The Henderson-Hasselbalch relationship, $\mathrm{pH} = 6.1 + \log\left(\mathrm{HCO_3^-}/0.03P_{\mathrm{CO_2}}\right)$, shows that the ratio of bicarbonate to dissolved $\mathrm{CO_2}$ determines pH.
- Metabolism produces about 15,000 mmol/day of volatile $\mathrm{CO_2}$ and about 50 to 100 mmol/day of fixed acid; the lungs handle the first and the kidneys the second.
- The kidney reabsorbs all filtered bicarbonate (mostly in the proximal tubule via NHE3 and carbonic anhydrase) and generates new bicarbonate by excreting titratable acid and ammonium.
- Ammonium excretion, driven by proximal glutamine metabolism and collecting duct trapping, is the main adaptable component of renal acid excretion.
- The four primary disorders (metabolic and respiratory acidosis and alkalosis) are classified by the primary change in $\mathrm{HCO_3^-}$ or $P_{\mathrm{CO_2}}$ and the expected compensation.
- The anion gap divides metabolic acidoses into high-gap and normal-gap categories, and the delta-delta ratio and compensation formulas identify mixed disorders.
- Potassium, calcium, chloride, volume status, and hormones (aldosterone, angiotensin II, PTH) interact closely with acid-base regulation.
- Aquatic animals regulate acid-base status mainly via gill ion exchange, and ectotherms vary pH with temperature.

**Conclusion**

Acid-base balance results from the coordinated action of chemical buffers, ventilation, and renal acid-base transport. The bicarbonate system serves as the central integrator because the lungs and kidneys independently regulate its two components. The kidney's unique contribution is excretion of fixed acid and regeneration of bicarbonate, which makes renal function essential for long-term pH stability. Understanding the sequence of buffering, respiratory compensation, and renal adaptation, and the quantitative tools used to analyze blood gases, provides a framework for interpreting normal physiology and the major acid-base disorders.

**Related Topics**

- Renal handling of bicarbonate, ammonium, and titratable acid
- Respiratory control of ventilation and chemoreceptors
- Carbonic anhydrase and $\mathrm{CO_2}$ transport in blood
- Potassium homeostasis and its interaction with acid-base status
- Renal tubular acidosis and inherited tubulopathies
- Anion gap, strong ion difference, and blood gas interpretation
- Hormonal control of kidney function (aldosterone, angiotensin II, PTH)
- Gill ion regulation and acid-base balance in fish
- Temperature effects on blood pH in ectotherms (alpha-stat and pH-stat)
- Chronic kidney disease and metabolic acidosis