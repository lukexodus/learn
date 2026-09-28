## ATP Yield and Efficiency

### Overview

ATP yield and efficiency quantify how much of the free energy stored in glucose (or other fuel molecules) is captured as ATP during complete aerobic oxidation, versus how much is lost as heat. Modern estimates of net ATP yield per glucose are lower than the integer values found in older textbooks, reflecting revised, non-integer P/O ratios derived from the actual proton stoichiometry of ATP synthase, as well as accounting for the metabolic costs of shuttling cytosolic NADH into mitochondria and exporting ATP to the cytosol.

### Historical vs. Modern P/O Ratios

The **P/O ratio** expresses the number of ATP molecules synthesized per oxygen atom reduced (equivalently, per pair of electrons entering the chain at a given point).

| Electron Entry Point | Older (Integer) Estimate | Modern (Revised) Estimate |
| --- | --- | --- |
| NADH (via Complex I) | 3 ATP | 2.5 ATP |
| FADH₂ (via Complex II) | 2 ATP | 1.5 ATP |

- The revised, non-integer values derive from the actual structurally determined c-ring stoichiometry of ATP synthase (commonly ~8 c-subunits in mammals), giving $H^+/ATP \approx 8/3 \approx 2.67$, combined with the measured $H^+/2e^-$ stoichiometry of each pumping complex (Complex I: 4H⁺, Complex III: 4H⁺, Complex IV: 4H⁺ per pair of electrons)
- **[Inference]** The exact P/O ratio is not a fixed universal constant — it depends on species-specific c-ring stoichiometry, the fraction of PMF diverted to non-ATP-synthase uses (e.g., metabolite transport, proton leak), and experimental conditions, so the 2.5/1.5 figures are best understood as standard reference approximations rather than exact invariant values

### Complete Aerobic Oxidation of Glucose: Stepwise Accounting

| Pathway Stage | ATP (substrate-level) | NADH | FADH₂ |
| --- | --- | --- | --- |
| Glycolysis (cytosol) | +2 net | 2 | — |
| Pyruvate dehydrogenase (×2 pyruvate) | — | 2 | — |
| Citric acid cycle (×2 turns) | +2 (as GTP) | 6 | 2 |
| **Totals** | **4** | **10** | **2** |

Converting reduced coenzymes to ATP-equivalents using modern P/O ratios:

$$10\ NADH \times 2.5 = 25\ \text{ATP}$$



$$2\ FADH_2 \times 1.5 = 3\ \text{ATP}$$



$$\text{Substrate-level ATP} = 2\ (\text{glycolysis}) + 2\ (\text{TCA, as GTP}) = 4\ \text{ATP}$$



$$\text{Gross total} = 25 + 3 + 4 = 32\ \text{ATP}$$

#### The Cytosolic NADH Shuttle Cost

Glycolytic NADH is generated in the cytosol, but the inner mitochondrial membrane is impermeable to NADH itself; it must be transported indirectly via shuttle systems, and the shuttle used affects the final ATP yield:

- **Malate-aspartate shuttle** (predominant in liver, kidney, heart): transfers electrons into the mitochondrial NADH pool with no energetic loss, so cytosolic NADH is still effectively worth **2.5 ATP** each
- **Glycerol-3-phosphate shuttle** (predominant in skeletal muscle, brain): delivers electrons directly to the ubiquinone pool (bypassing Complex I entirely, analogous to Complex II), so cytosolic NADH is effectively worth only **1.5 ATP** each in tissues using this shuttle

$$\text{Total ATP (malate-aspartate shuttle)} = 32\ \text{ATP}$$



$$\text{Total ATP (glycerol-3-phosphate shuttle)} = 32 - 2\ (0.5) \times 2 = 30\ \text{ATP}$$

This tissue-dependent shuttle usage is the reason standard references cite a range (commonly ~30-32 ATP per glucose) rather than a single fixed number — a frequently tested point of nuance distinguishing careful sources from oversimplified ones.

### Diagram: ATP Accounting Pathway per Glucose (svg_diagram)

```mermaid
flowchart TD
    G[Glucose] --> Gly["Glycolysis<br/>net +2 ATP, 2 NADH cytosolic"]
    Gly --> Shut{"NADH shuttle<br/>tissue-dependent"}
    Shut -->|Malate-aspartate| MA["2 NADH worth 2.5 ATP each<br/>= 5 ATP"]
    Shut -->|Glycerol-3-phosphate| G3P["2 NADH worth 1.5 ATP each<br/>= 3 ATP"]
    Gly --> PDC["Pyruvate Dehydrogenase x2<br/>2 NADH = 5 ATP"]
    PDC --> TCA["Citric Acid Cycle x2 turns<br/>+2 GTP, 6 NADH = 15 ATP, 2 FADH2 = 3 ATP"]
    MA --> Total["Total: approx 32 ATP"]
    G3P --> Total2["Total: approx 30 ATP"]
    TCA --> Total
    TCA --> Total2
```

### Net vs. Gross ATP: The Transport Cost Adjustment

- The figures above represent **gross** mitochondrial ATP production
- **[Inference]** Some sources further subtract a small additional cost for exporting ATP from the mitochondrial matrix to the cytosol via the **adenine nucleotide translocase (ANT)**, an electrogenic antiporter that exchanges matrix ATP⁴⁻ for cytosolic ADP³⁻; because this exchange itself consumes a fraction of the proton-motive force (it is driven by the membrane potential component), a small additional PMF "cost" is sometimes deducted, though the magnitude of this adjustment is treated inconsistently across textbooks and is not always incorporated into the standard 30-32 ATP figure

### Thermodynamic Efficiency

Comparing the free energy captured as ATP to the total free energy available from complete glucose oxidation quantifies overall bioenergetic efficiency:

$$\Delta G^{\circ\prime}_{\text{glucose oxidation}} \approx -2870\ \text{kJ/mol}$$



$$\Delta G^{\circ\prime}_{\text{ATP hydrolysis}} \approx -30.5\ \text{kJ/mol}$$

Using a gross yield of 32 ATP:

$$\text{Efficiency} = \frac{32 \times 30.5}{2870} \times 100\% \approx 34\%$$

- The remaining ~66% of the free energy is released as heat, which is physiologically significant (contributing to basal body temperature maintenance) rather than simply "wasted"
- **[Inference]** This efficiency calculation uses standard-state ($\Delta G^{\circ\prime}$) values; actual intracellular free energy changes differ from standard-state values because reactant/product concentrations in vivo are far from the 1M standard-state reference, so the true physiological efficiency, while in a broadly similar range, is not identical to this idealized calculation

### Comparative Fuel Yields

| Fuel | Approx. ATP Yield | Basis |
| --- | --- | --- |
| Glucose (complete oxidation) | ~30-32 ATP | Standard glycolysis + TCA + OxPhos accounting above |
| Palmitate (16-carbon fatty acid, complete β-oxidation + TCA + OxPhos) | ~106-108 ATP | 7 rounds of β-oxidation (7 FADH₂, 7 NADH) + 8 acetyl-CoA through TCA, minus 2 ATP activation cost |
| Fermentation (any pathway, glucose to lactate/ethanol) | 2 ATP net | Substrate-level phosphorylation only; no oxidative phosphorylation |

This comparison underscores why fatty acids are the more energy-dense storage fuel per gram — not only do they yield substantially more ATP per molecule, but their higher degree of reduction (more C-H bonds relative to C-O bonds) directly corresponds to more electron pairs available for the electron transport chain.

### Worked Example: Calculating ATP Yield in a Glycerol-3-Phosphate Shuttle Tissue

**Example**

In skeletal muscle (using the glycerol-3-phosphate shuttle), calculate total ATP yield per glucose.

$$\text{Glycolysis net ATP} = 2$$



$$\text{Glycolytic NADH (2, via G3P shuttle)} = 2 \times 1.5 = 3\ \text{ATP}$$



$$\text{PDH NADH (2)} = 2 \times 2.5 = 5\ \text{ATP}$$



$$\text{TCA GTP} = 2\ \text{ATP}$$



$$\text{TCA NADH (6)} = 6 \times 2.5 = 15\ \text{ATP}$$



$$\text{TCA FADH}_2\ (2) = 2 \times 1.5 = 3\ \text{ATP}$$



$$\text{Total} = 2 + 3 + 5 + 2 + 15 + 3 = 30\ \text{ATP}$$

This confirms the commonly cited lower bound of the standard 30-32 ATP range, specifically attributable to the 2 ATP "penalty" (5 vs. 3 ATP-equivalents) incurred by routing cytosolic NADH through the lower-yielding glycerol-3-phosphate shuttle rather than the malate-aspartate shuttle.

### Conclusion

Net ATP yield from complete glucose oxidation is best expressed as a range (~30-32 ATP) rather than a fixed integer, reflecting the structurally-determined non-integer P/O ratios of ATP synthase (2.5 ATP/NADH, 1.5 ATP/FADH₂) and the tissue-dependent energetic cost of shuttling cytosolic NADH into the mitochondrion. Overall thermodynamic efficiency of roughly one-third captures the fundamental trade-off in biological energy transduction: sufficient free energy is retained in ATP to drive cellular work, while the substantial remainder is dissipated as heat, itself physiologically important for thermoregulation.

**Related Topics**

- P/O ratio determination and historical revision of ATP yield estimates
- Malate-aspartate vs. glycerol-3-phosphate NADH shuttle systems in depth
- β-oxidation ATP accounting for various fatty acid chain lengths
- Adenine nucleotide translocase (ANT) and mitochondrial ATP/ADP exchange
- Thermodynamics of ATP hydrolysis and cellular energy charge
- Ketone body oxidation ATP yield compared to glucose and fatty acids
- Basal metabolic rate and heat production as a byproduct of oxidative inefficiency