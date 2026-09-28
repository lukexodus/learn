## Oxygen Binding by Myoglobin and Hemoglobin

### The Heme Prosthetic Group

Both myoglobin and hemoglobin bind oxygen through an identical cofactor: heme, a non-protein prosthetic group containing an iron atom coordinated within a porphyrin ring system.

**Key Points:**

- The heme group consists of a protoporphyrin IX ring (a cyclic tetrapyrrole) with a single iron atom coordinated at its center by four nitrogen atoms from the porphyrin ring
- The iron atom must be in the ferrous (Fe²⁺) oxidation state to bind oxygen reversibly; oxidation to the ferric (Fe³⁺) state, as in **methemoglobin**, renders the protein incapable of reversible oxygen binding
- The iron atom has two additional coordination positions perpendicular to the porphyrin plane: the **proximal position**, occupied by a histidine side chain from the surrounding globin protein (the proximal histidine), and the **distal position**, which is the site of reversible oxygen binding

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 240" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Heme-Oxygen Coordination (svg_diagram)</text>
<circle cx="250" cy="130" r="70" fill="none" stroke="black" stroke-width="2" stroke-dasharray="4,2" />
<text x="200" y="135" font-size="10">Porphyrin ring</text>
<circle cx="250" cy="130" r="8" fill="black" />
<text x="260" y="135" font-size="10">Fe2+</text>
<line x1="250" y1="130" x2="250" y2="60" stroke="black" stroke-width="2" />
<text x="255" y="50" font-size="10">O2 (distal position)</text>
<line x1="250" y1="130" x2="250" y2="200" stroke="black" stroke-width="2" />
<text x="200" y="220" font-size="10">Proximal Histidine (globin protein)</text>

<text x="20" y="150" font-size="9">N atoms of porphyrin coordinate Fe2+ in-plane</text>

</svg>

### Myoglobin: Structure and Function

- Myoglobin is a single-chain (monomeric) globular protein composed predominantly of alpha helices, as introduced in Fibrous and Globular Proteins, that folds around a single heme group
- Its primary physiological role is oxygen storage in muscle tissue, providing a local oxygen reserve accessible during periods of high metabolic demand (e.g., sustained muscle contraction)
- Because myoglobin is monomeric, it exhibits no quaternary structure and no cooperativity (see Quaternary Structure and Assembly) — each myoglobin molecule binds oxygen independently, with binding behavior unaffected by the oxygenation state of any other myoglobin molecule

### Hemoglobin: Structure and Function

- Hemoglobin is a heterotetramer composed of two alpha-globin and two beta-globin subunits (α₂β₂), each individually structurally similar to myoglobin and each containing its own heme group, for a total of four oxygen-binding sites per hemoglobin molecule
- Its primary physiological role is oxygen transport in blood, carrying oxygen from the lungs (high pO₂ environment) to peripheral tissues (lower pO₂ environment)
- Unlike myoglobin, hemoglobin's quaternary structure enables **cooperative** oxygen binding among its four subunits, as introduced in Quaternary Structure and Assembly

### Oxygen-Binding Curves: Hyperbolic vs. Sigmoidal

```mermaid
flowchart TD
    A[Oxygen Partial Pressure - pO2] --> B{Protein Type}
    B -->|Monomeric, no cooperativity| C[Myoglobin: Hyperbolic Binding Curve]
    B -->|Tetrameric, positive cooperativity| D[Hemoglobin: Sigmoidal Binding Curve]
    C --> E[High O2 affinity at all pO2 - suited to storage]
    D --> F[Lower affinity at low pO2, higher affinity at high pO2 - suited to transport/delivery]
```

**Key Points:**

- Myoglobin's oxygen-binding curve is **hyperbolic**, reflecting simple, non-cooperative binding at a single independent site: the fraction of myoglobin bound to oxygen increases steeply at low pO₂ and gradually approaches saturation, consistent with its role in maintaining a stable oxygen reserve even as surrounding pO₂ fluctuates
- Hemoglobin's oxygen-binding curve is **sigmoidal (S-shaped)**, reflecting positive cooperativity: oxygen binding to one subunit increases the oxygen affinity of the remaining subunits, producing low affinity at low pO₂ and steeply increasing affinity across the physiologically relevant pO₂ range
- This sigmoidal shape allows hemoglobin to become highly saturated in the lungs (high pO₂) while still releasing a substantial fraction of bound oxygen in peripheral tissues (lower pO₂), a functional behavior a simple hyperbolic curve would not achieve as efficiently across this same pO₂ range

### The T-State and R-State

**Key Points:**

- Hemoglobin exists in an equilibrium between two principal quaternary conformations: the **T-state** (tense, low oxygen affinity, favored in the deoxygenated form) and the **R-state** (relaxed, high oxygen affinity, favored as oxygen binds)
- Oxygen binding at one subunit shifts the equilibrium of the entire tetramer toward the R-state, increasing the oxygen affinity of the remaining unoccupied subunits — this is the structural basis of positive cooperativity described in Quaternary Structure and Assembly
- The T-to-R transition involves relative rotation and repositioning of the subunit interfaces, altering interactions (including salt bridges) present in the T-state but broken in the R-state

### The Bohr Effect

The Bohr effect describes the influence of pH and carbon dioxide concentration on hemoglobin's oxygen affinity, providing an additional physiological mechanism tuning oxygen delivery to tissue metabolic demand.

$$\text{Hb} \cdot 4\text{O}_2 + n\text{H}^+ \rightleftharpoons \text{Hb} \cdot n\text{H}^+ + 4\text{O}_2$$

**Key Points:**

- Decreased pH (increased H⁺ concentration) and increased CO₂ concentration both lower hemoglobin's oxygen affinity, shifting the oxygen-binding curve to the right (a rightward shift, meaning oxygen is more readily released at a given pO₂)
- Metabolically active tissues generate CO₂ and lactic acid, locally lowering pH; the Bohr effect therefore promotes oxygen unloading precisely where and when tissue oxygen demand is highest
- Mechanistically, protonation of specific ionizable side chains (including histidine residues) stabilizes the lower-affinity T-state conformation, linking pH directly to the T-state/R-state equilibrium described above
- Conversely, in the lungs (high pO₂, relatively higher pH, lower CO₂), the equilibrium favors the high-affinity R-state, promoting efficient oxygen loading

### Carbon Dioxide Transport and the Allosteric Effector 2,3-BPG

| Factor | Effect on Hemoglobin Oxygen Affinity | Physiological Context |
| --- | --- | --- |
| Decreased pH (increased H+) | Decreases affinity (rightward shift) | Metabolically active tissue |
| Increased CO2 | Decreases affinity (rightward shift) | Metabolically active tissue |
| Increased 2,3-bisphosphoglycerate (2,3-BPG) | Decreases affinity (rightward shift) | Chronic hypoxia, high altitude adaptation |
| Increased temperature | Decreases affinity (rightward shift) | Active/metabolically warm tissue |

**Key Points:**

- **2,3-bisphosphoglycerate (2,3-BPG)**, a glycolytic intermediate present in red blood cells, binds preferentially within a central cavity of the deoxygenated (T-state) hemoglobin tetramer, stabilizing the T-state and thereby decreasing overall oxygen affinity
- Elevated 2,3-BPG levels, as occurs during physiological adaptation to chronic hypoxia (e.g., high-altitude acclimatization), shift the oxygen-binding curve rightward, promoting more efficient oxygen unloading to tissues under conditions of reduced ambient oxygen availability
- [Inference] These multiple allosteric effectors (H+, CO2, 2,3-BPG, temperature) act through generally overlapping mechanisms of T-state stabilization, though their precise molecular binding sites and structural mechanisms differ

### Fetal Hemoglobin: A Comparative Example

- Fetal hemoglobin (HbF) is a distinct hemoglobin variant, composed of two alpha subunits and two gamma subunits (α₂γ₂) rather than the adult α₂β₂ composition
- HbF exhibits a higher oxygen affinity than adult hemoglobin (HbA), in part because gamma subunits bind 2,3-BPG less effectively than beta subunits, reducing the T-state-stabilizing, affinity-lowering effect of 2,3-BPG on fetal hemoglobin
- This higher relative oxygen affinity facilitates oxygen transfer from maternal to fetal circulation across the placenta, where fetal hemoglobin must extract oxygen from maternal hemoglobin operating along its own oxygen-binding curve

### Comparison: Myoglobin vs. Hemoglobin

| Property | Myoglobin | Hemoglobin |
| --- | --- | --- |
| Quaternary structure | Monomeric (none) | Heterotetramer (α₂β₂) |
| Oxygen-binding curve shape | Hyperbolic | Sigmoidal |
| Cooperativity | None | Positive cooperativity |
| Regulation by pH/CO2/2,3-BPG | Minimal to none | Significant (Bohr effect, 2,3-BPG allostery) |
| Primary physiological role | Oxygen storage (muscle) | Oxygen transport (blood) |
| Relative oxygen affinity | Generally higher at physiological pO2 (suited to storage, not release) | Lower affinity at tissue pO2 (suited to controlled release) |

### Clinical Relevance

- **Carbon monoxide poisoning:** carbon monoxide (CO) binds the same heme iron distal coordination site as oxygen, with substantially higher affinity, competitively blocking oxygen binding and also allosterically increasing the oxygen affinity of remaining unoccupied subunits (impairing oxygen release even at sites still carrying oxygen)
- **Methemoglobinemia:** oxidation of heme iron from Fe²⁺ to Fe³⁺ (methemoglobin) abolishes reversible oxygen-binding capacity at the affected heme group, reducing overall oxygen-carrying capacity
- **Sickle cell disease:** as introduced in Peptide Bond and Primary Structure, a single amino acid substitution in beta-globin (Glu6Val) promotes hemoglobin polymerization under deoxygenated conditions, distorting red blood cell shape and impairing normal function
- [Unverified] Detailed clinical management of these conditions is a medical topic beyond general biochemical structure-function principles and should be verified against current clinical references where relevant

**Related Topics:**

- Sickle Cell Disease and Hemoglobin Polymerization
- Allosteric Regulation and the T-State/R-State Model
- High-Altitude Physiological Adaptation
- Carbon Monoxide Poisoning and Heme Iron Chemistry
- Fetal-to-Adult Hemoglobin Switching (Developmental Biology)
- Red Blood Cell Physiology and Gas Transport