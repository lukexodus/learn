## Citric Acid Cycle


### Overview

The citric acid cycle (TCA cycle, Krebs cycle) is the central hub of oxidative metabolism, completing the oxidation of acetyl-CoA-derived carbon to $CO_2$ while conserving the released energy as reduced electron carriers (NADH, FADH₂) and one molecule of GTP/ATP per turn. Located in the mitochondrial matrix, it is amphibolic — serving both catabolic (terminal oxidation) and anabolic (biosynthetic precursor supply) roles, distinguishing it from strictly catabolic pathways like glycolysis or β-oxidation.

### Net Reaction (Per Turn)

$$\text{Acetyl-CoA} + 3\ NAD^+ + FAD + GDP + P_i + 2\ H_2O \rightarrow 2\ CO_2 + 3\ NADH + FADH_2 + GTP + CoA\text{-}SH$$

Two carbons enter as acetyl-CoA and two carbons leave as $CO_2$, though (as a commonly tested subtlety) the two carbons released in a given turn are not the same two atoms that entered in that turn — they derive from oxaloacetate carbons retained from prior turns, since the cycle operates on a continuously regenerated four-carbon backbone.

### The Eight Reactions

**Reaction 1 — Citrate Synthase**

$$\text{Oxaloacetate} + \text{Acetyl-CoA} + H_2O \rightarrow \text{Citrate} + CoA\text{-}SH$$

- Irreversible, highly exergonic condensation; the committed step of the cycle
- Regulated by product inhibition (citrate) and allosteric inhibition by NADH and ATP

**Reaction 2 — Aconitase**

$$\text{Citrate} \rightleftharpoons \text{Isocitrate}$$

- Isomerization via a cis-aconitate intermediate (dehydration then rehydration), repositioning the hydroxyl group to enable subsequent oxidative decarboxylation
- Contains an iron-sulfur (4Fe-4S) cluster essential for catalysis

**Reaction 3 — Isocitrate Dehydrogenase**

$$\text{Isocitrate} + NAD^+ \rightarrow \alpha\text{-Ketoglutarate} + CO_2 + NADH$$

- First oxidative decarboxylation; first NADH generated; first $CO_2$ released
- The rate-limiting, most heavily regulated step of the cycle

**Reaction 4 — α-Ketoglutarate Dehydrogenase Complex**

$$\alpha\text{-Ketoglutarate} + NAD^+ + CoA\text{-}SH \rightarrow \text{Succinyl-CoA} + CO_2 + NADH$$

- Second oxidative decarboxylation; structurally and mechanistically homologous to the pyruvate dehydrogenase complex (same five cofactors: TPP, lipoic acid, CoA, FAD, NAD⁺)
- Irreversible

**Reaction 5 — Succinyl-CoA Synthetase**

$$\text{Succinyl-CoA} + GDP + P_i \rightleftharpoons \text{Succinate} + GTP + CoA\text{-}SH$$

- The only substrate-level phosphorylation step in the cycle
- Produces GTP in most tissues (interconvertible with ATP via nucleoside diphosphate kinase); some isozymes produce ATP directly

**Reaction 6 — Succinate Dehydrogenase**

$$\text{Succinate} + FAD \rightarrow \text{Fumarate} + FADH_2$$

- The only TCA enzyme embedded in the inner mitochondrial membrane, where it also functions as Complex II of the electron transport chain — directly channeling electrons into the ubiquinone pool rather than via a diffusible NADH intermediate
- Stereospecific dehydrogenation (removes trans-oriented hydrogens)

**Reaction 7 — Fumarase**

$$\text{Fumarate} + H_2O \rightleftharpoons \text{Malate}$$

- Stereospecific hydration, producing exclusively L-malate

**Reaction 8 — Malate Dehydrogenase**

$$\text{Malate} + NAD^+ \rightleftharpoons \text{Oxaloacetate} + NADH$$

- Regenerates oxaloacetate, closing the cycle
- Highly endergonic in isolation ($\Delta G^{\circ\prime} > 0$); driven forward in vivo by the very low steady-state concentration of oxaloacetate, rapidly consumed by citrate synthase (reaction 1)

### Energy Accounting Per Turn

| Product | Quantity |
| --- | --- |
| NADH | 3 |
| FADH₂ | 1 |
| GTP (≈ATP) | 1 |
| CO₂ | 2 |

Using standard P/O ratios (2.5 ATP per NADH, 1.5 ATP per FADH₂ via oxidative phosphorylation):

$$\text{ATP equivalent per turn} = (3 \times 2.5) + (1 \times 1.5) + 1 = 7.5 + 1.5 + 1 = 10\ \text{ATP}$$

Since each glucose yields 2 acetyl-CoA (2 turns of the cycle), the TCA cycle contributes ~20 ATP-equivalents per glucose, the largest single contribution to the total ~30-32 ATP yield of complete glucose oxidation.

### Diagram: Citric Acid Cycle (svg_diagram)

```mermaid
flowchart LR
    OAA[Oxaloacetate] -->|Citrate synthase, plus Acetyl-CoA| CIT[Citrate]
    CIT -->|Aconitase| ISO[Isocitrate]
    ISO -->|Isocitrate dehydrogenase, minus CO2, plus NADH| AKG[alpha-Ketoglutarate]
    AKG -->|alpha-KG dehydrogenase, minus CO2, plus NADH| SCoA[Succinyl-CoA]
    SCoA -->|Succinyl-CoA synthetase, plus GTP| SUC[Succinate]
    SUC -->|Succinate dehydrogenase, plus FADH2| FUM[Fumarate]
    FUM -->|Fumarase| MAL[Malate]
    MAL -->|Malate dehydrogenase, plus NADH| OAA
```

### Regulation of the Cycle

#### Three Key Regulatory Enzymes

| Enzyme | Activators | Inhibitors |
| --- | --- | --- |
| Citrate synthase | ADP | ATP, NADH, citrate, succinyl-CoA |
| Isocitrate dehydrogenase | ADP, $Ca^{2+}$ | ATP, NADH |
| α-Ketoglutarate dehydrogenase | $Ca^{2+}$ | ATP, NADH, succinyl-CoA |

- The dominant regulatory logic: high NADH/NAD⁺ and ATP/ADP ratios (signaling energy sufficiency) suppress flux at multiple points; $Ca^{2+}$ activation links cycle flux to conditions of high energy demand (e.g., active muscle contraction, where cytosolic $Ca^{2+}$ rises during excitation-contraction coupling and also enters mitochondria)
- Substrate availability (oxaloacetate, acetyl-CoA) also directly influences flux via mass action at citrate synthase

### Amphibolic Role: Cataplerosis and Anaplerosis

The TCA cycle is not solely oxidative; several intermediates are withdrawn for biosynthesis (**cataplerosis**) and must be replenished (**anaplerosis**) to sustain cycle flux:

- **Cataplerotic withdrawals**: citrate exported to cytosol for fatty acid synthesis; α-ketoglutarate for glutamate/amino acid synthesis; succinyl-CoA for heme synthesis; oxaloacetate for gluconeogenesis and aspartate synthesis
- **Anaplerotic replenishment**: the principal anaplerotic reaction is **pyruvate carboxylase**:

$$\text{Pyruvate} + CO_2 + ATP \rightarrow \text{Oxaloacetate} + ADP + P_i$$

- Activated allosterically by acetyl-CoA, providing a feed-forward mechanism ensuring oxaloacetate supply keeps pace with acetyl-CoA input
- Other anaplerotic routes include amino acid catabolism feeding directly into α-ketoglutarate, succinyl-CoA, fumarate, and oxaloacetate

### Diagram: Cataplerosis and Anaplerosis Around the Cycle (svg_diagram)

```mermaid
flowchart TD
    subgraph Cycle[TCA Cycle Core]
        OAA2[Oxaloacetate] --> CIT2[Citrate]
        CIT2 --> AKG2[alpha-Ketoglutarate]
        AKG2 --> SCoA2[Succinyl-CoA]
        SCoA2 --> OAA2
    end
    PYR[Pyruvate] -->|Pyruvate carboxylase, anaplerotic, plus Acetyl-CoA activates| OAA2
    CIT2 -->|Cataplerotic| FA[Fatty acid synthesis]
    AKG2 -->|Cataplerotic| AA[Amino acid synthesis]
    SCoA2 -->|Cataplerotic| HEME[Heme synthesis]
    OAA2 -->|Cataplerotic| GNG[Gluconeogenesis]
```

### Worked Example: Predicting Effect of Arsenite Poisoning

**Example**

Arsenite inhibits lipoic acid-dependent enzymes, blocking both pyruvate dehydrogenase and α-ketoglutarate dehydrogenase.

Prediction: TCA cycle flux stalls at the α-ketoglutarate dehydrogenase step. α-Ketoglutarate accumulates upstream; succinate, fumarate, and malate pools deplete as they are drawn down without replenishment. Since PDC is also blocked, pyruvate accumulates and is shunted toward lactate production, producing clinical lactic acidosis — illustrating how a single cofactor-targeted toxin can simultaneously disable two independently-named but mechanistically homologous complexes.

### Conclusion

The citric acid cycle functions as the oxidative core of aerobic metabolism, completing acetyl-CoA oxidation across eight enzymatic steps while generating the majority of the reducing equivalents that drive oxidative phosphorylation. Its amphibolic character — simultaneously serving catabolic energy extraction and providing precursors for amino acid, heme, and lipid biosynthesis — distinguishes it from purely linear catabolic pathways, and its flux is tightly coordinated with cellular energy charge via NADH/ATP-sensitive regulatory enzymes and calcium-linked activation.

**Related Topics**

- Electron transport chain and oxidative phosphorylation
- Anaplerotic and cataplerotic reactions in detail
- Succinate dehydrogenase as Complex II: dual TCA/ETC role
- TCA cycle intermediates as oncometabolites (e.g., succinate, fumarate in tumor biology)
- Gluconeogenesis and the oxaloacetate-PEP bypass
- Amino acid catabolism entry points into the TCA cycle
- Iron-sulfur cluster biogenesis and aconitase regulation (IRP/IRE system)