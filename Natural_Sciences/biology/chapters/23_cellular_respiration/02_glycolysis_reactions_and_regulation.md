## Glycolysis Reactions and Regulation

### Overview

Glycolysis is the near-universal cytosolic pathway that oxidizes glucose to two molecules of pyruvate, generating a net yield of 2 ATP (substrate-level phosphorylation) and 2 NADH per glucose. It is organized into two phases: an energy-investment phase (reactions 1-5) that consumes 2 ATP to phosphorylate and cleave glucose into two three-carbon units, and an energy-payoff phase (reactions 6-10) that oxidizes those units and generates 4 ATP and 2 NADH, for a net gain of 2 ATP.

### The Ten Reactions of Glycolysis

#### Energy Investment Phase

**Reaction 1 — Hexokinase (or Glucokinase in liver/pancreas)**

$$\text{Glucose} + ATP \rightarrow \text{Glucose-6-phosphate} + ADP$$

- Irreversible, committed trapping step; phosphorylation prevents glucose from diffusing back across the plasma membrane
- Hexokinase is inhibited by its own product, glucose-6-phosphate (product inhibition); has low $K_m$ (high affinity) and is present in most tissues
- Glucokinase (liver, pancreatic β-cells) has a much higher $K_m$, is not product-inhibited, and allows the liver to respond to blood glucose over a wide physiological range, key to its role as a glucose sensor

**Reaction 2 — Phosphoglucose Isomerase**

$$\text{Glucose-6-phosphate} \rightleftharpoons \text{Fructose-6-phosphate}$$

- Reversible aldose-ketose isomerization

**Reaction 3 — Phosphofructokinase-1 (PFK-1)**

$$\text{Fructose-6-phosphate} + ATP \rightarrow \text{Fructose-1,6-bisphosphate} + ADP$$

- The primary committed, rate-limiting, and most heavily regulated step of glycolysis
- Irreversible; consumes a second ATP

**Reaction 4 — Aldolase**

$$\text{Fructose-1,6-bisphosphate} \rightarrow \text{Dihydroxyacetone phosphate (DHAP)} + \text{Glyceraldehyde-3-phosphate (G3P)}$$

- Reversible aldol cleavage, splitting the six-carbon sugar into two three-carbon triose phosphates

**Reaction 5 — Triose Phosphate Isomerase**

$$\text{DHAP} \rightleftharpoons \text{Glyceraldehyde-3-phosphate}$$

- Rapidly interconverts the two trioses; only G3P proceeds directly down glycolysis, so DHAP is funneled into G3P, meaning both carbons from the original glucose are eventually processed identically — effectively doubling the yield of all subsequent steps

#### Energy Payoff Phase (×2, per glucose)

**Reaction 6 — Glyceraldehyde-3-phosphate Dehydrogenase (GAPDH)**

$$\text{G3P} + NAD^+ + P_i \rightarrow \text{1,3-Bisphosphoglycerate} + NADH + H^+$$

- Oxidation coupled to substrate phosphorylation using inorganic phosphate, generating a high-energy acyl-phosphate bond
- First ATP-yielding-capable intermediate is produced here; also the first redox step, generating NADH

**Reaction 7 — Phosphoglycerate Kinase**

$$\text{1,3-Bisphosphoglycerate} + ADP \rightarrow \text{3-Phosphoglycerate} + ATP$$

- First substrate-level phosphorylation event; this reaction occurs twice per glucose (once per triose), recouping the 2 ATP invested earlier

**Reaction 8 — Phosphoglycerate Mutase**

$$\text{3-Phosphoglycerate} \rightleftharpoons \text{2-Phosphoglycerate}$$

- Intramolecular phosphate group transfer

**Reaction 9 — Enolase**

$$\text{2-Phosphoglycerate} \rightarrow \text{Phosphoenolpyruvate (PEP)} + H_2O$$

- Dehydration creates a very high-energy enol phosphate bond

**Reaction 10 — Pyruvate Kinase**

$$\text{PEP} + ADP \rightarrow \text{Pyruvate} + ATP$$

- Second irreversible, committed step; second substrate-level phosphorylation, occurring twice per glucose

### Net Reaction and Energy Balance

$$\text{Glucose} + 2\ NAD^+ + 2\ ADP + 2\ P_i \rightarrow 2\ \text{Pyruvate} + 2\ NADH + 2\ H^+ + 2\ ATP + 2\ H_2O$$

| Phase | ATP Consumed | ATP Produced | NADH Produced |
| --- | --- | --- | --- |
| Investment (1 glucose) | 2 | 0 | 0 |
| Payoff (2× triose) | 0 | 4 | 2 |
| **Net** | **2** | **4** | **2** |
| **Net ATP** |  | **+2** |  |

### Regulation of Glycolysis

#### Phosphofructokinase-1 (PFK-1) — The Master Regulatory Point

- **Allosteric inhibitors**: ATP (at high concentration, binding a regulatory site distinct from its substrate site), citrate (signals TCA cycle sufficiency and links fatty acid synthesis feedback)
- **Allosteric activators**: AMP, ADP (signal low energy charge), and critically, **fructose-2,6-bisphosphate**
- **Fructose-2,6-bisphosphate (F2,6BP)** is the most potent activator of PFK-1 and is not a glycolytic intermediate itself; it is synthesized by the bifunctional enzyme **PFK-2/FBPase-2**, whose kinase/phosphatase activity is reciprocally controlled by phosphorylation (glucagon-stimulated PKA phosphorylation activates the phosphatase domain, lowering F2,6BP and inhibiting glycolysis in the fasted liver; insulin favors the kinase domain, raising F2,6BP and stimulating glycolysis)

#### Hexokinase/Glucokinase Regulation

- Hexokinase: product-inhibited by glucose-6-phosphate, ensuring glycolytic flux doesn't outpace downstream capacity
- Glucokinase: regulated by GKRP (glucokinase regulatory protein), which sequesters the enzyme in the nucleus in an inactive form when fructose-6-phosphate is high and releases it when glucose rises

#### Pyruvate Kinase Regulation

- **Allosteric activation** by fructose-1,6-bisphosphate — a feed-forward activation mechanism, ensuring downstream capacity keeps pace with upstream flux
- **Allosteric inhibition** by ATP and alanine (a gluconeogenic precursor, signaling amino acid sufficiency)
- The liver isoform (L-type) is additionally regulated by glucagon-stimulated PKA phosphorylation, which inhibits the enzyme, suppressing glycolysis during fasting to favor gluconeogenesis

### Diagram: Glycolytic Pathway with Regulatory Points (svg_diagram)

```mermaid
flowchart TD
    G[Glucose] -->|Hexokinase, ATP consumed, minus G6P inhibits| G6P[Glucose-6-P]
    G6P --> F6P[Fructose-6-P]
    F6P -->|PFK-1: rate-limiting, ATP consumed| RATE{{"PFK-1 regulation:<br/>plus AMP/ADP/F2,6BP activate<br/>minus ATP/citrate inhibit"}}
    RATE --> FBP[Fructose-1,6-BP]
    FBP --> DHAP[DHAP]
    FBP --> G3Pa[G3P]
    DHAP --> G3Pa
    G3Pa -->|GAPDH: NADH produced| BPG[1,3-BPG]
    BPG -->|Phosphoglycerate Kinase: ATP produced| PG3[3-PG]
    PG3 --> PG2[2-PG]
    PG2 -->|Enolase| PEP[PEP]
    PEP -->|Pyruvate Kinase: ATP produced| PYR{{"Pyruvate Kinase regulation:<br/>plus F1,6BP activates<br/>minus ATP/alanine inhibit"}}
    PYR --> Pyruvate[Pyruvate]
```

### Fate of Pyruvate (Branch Point)

Pyruvate's downstream fate depends on oxygen availability and cell type:

- **Aerobic conditions**: converted to acetyl-CoA by pyruvate dehydrogenase, entering the TCA cycle
- **Anaerobic conditions (e.g., exercising skeletal muscle)**: reduced to lactate by lactate dehydrogenase, regenerating NAD⁺ to sustain glycolytic flux (Cori cycle links this to hepatic gluconeogenesis)
- **Yeast/some microbes**: converted to ethanol and $CO_2$ via alcoholic fermentation

### Worked Example: Effect of High ATP/Citrate on Flux

**Example**

In a hepatocyte during the fed state with abundant citrate (from active TCA cycle and fatty acid synthesis precursor pools) and high ATP:charge, PFK-1 activity is allosterically suppressed via both ATP and citrate binding, despite abundant substrate (fructose-6-phosphate) being present. This illustrates that glycolytic flux control is dominated by allosteric enzyme regulation rather than substrate mass action — the pathway is metabolically "throttled" even when upstream metabolite concentrations would otherwise favor forward flux, a hallmark of regulated (as opposed to near-equilibrium) enzymatic steps.

### Conclusion

Glycolysis exemplifies a tightly regulated, near-irreversible metabolic pathway whose flux is governed principally at three committed steps — hexokinase, PFK-1, and pyruvate kinase — through a combination of allosteric feedback, hormonally-controlled bifunctional enzyme signaling (PFK-2/FBPase-2), and reciprocal control with gluconeogenesis. Its ten reactions serve as the entry conduit for carbohydrate carbon into the broader oxidative metabolic network.

**Related Topics**

- Gluconeogenesis and reciprocal regulation with glycolysis
- Pyruvate dehydrogenase complex regulation
- Fructose and galactose metabolism entry into glycolysis
- Glycolytic enzyme deficiencies (e.g., pyruvate kinase deficiency, hemolytic anemia)
- Warburg effect and aerobic glycolysis in cancer cells
- Cori cycle and lactate shuttling
- Pentose phosphate pathway as a glycolytic branch point