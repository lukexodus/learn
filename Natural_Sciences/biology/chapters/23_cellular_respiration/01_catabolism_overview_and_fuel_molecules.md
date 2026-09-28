## Catabolism Overview and Fuel Molecules


### Overview

Catabolism is the degradative arm of metabolism, encompassing the enzymatic breakdown of complex organic molecules into smaller units, with concomitant release of chemical energy captured as ATP and reduced electron carriers (NADH, FADH₂). It stands in contrast to anabolism (biosynthesis), and together they constitute the two poles of metabolic flux. Catabolic pathways converge on a small set of common intermediates — most centrally acetyl-CoA — funneling diverse fuel sources into a unified oxidative machinery.

### General Principles of Catabolism

#### The Three-Stage Model

Catabolic breakdown of macronutrients is classically organized into three stages:

- **Stage 1 — Depolymerization**: Large polymers (polysaccharides, triglycerides, proteins) are hydrolyzed into their monomeric building blocks (monosaccharides, fatty acids/glycerol, amino acids). No significant energy is captured here; this is largely digestive/hydrolytic.
- **Stage 2 — Conversion to Acetyl-CoA**: Monomers are further degraded via pathway-specific routes (glycolysis, β-oxidation, amino acid catabolism) into a common two-carbon unit, acetyl-CoA, generating some ATP and reduced coenzymes along the way.
- **Stage 3 — Terminal Oxidation**: Acetyl-CoA enters the citric acid cycle (TCA cycle), which is completely oxidized to $CO_2$, generating NADH and FADH₂ that feed the electron transport chain, driving oxidative phosphorylation and the bulk of ATP synthesis.

#### Energy Currency and Redox Carriers

- **ATP**: the primary energy currency, generated via substrate-level phosphorylation (direct enzymatic transfer of a phosphate group to ADP) and oxidative phosphorylation (chemiosmotic coupling of electron transport to ATP synthase)
- **NADH / NAD⁺**: primary electron carrier for catabolic oxidations; NADH delivers electrons to Complex I of the electron transport chain
- **FADH₂ / FAD**: electron carrier associated with enzymes like succinate dehydrogenase and acyl-CoA dehydrogenase; delivers electrons to Complex II or directly to the ubiquinone pool, yielding a lower ATP yield per carrier than NADH due to bypassing Complex I

$$\text{NAD}^+ + 2e^- + 2H^+ \rightarrow \text{NADH} + H^+$$

### Fuel Molecule Classes

#### Carbohydrates

- **Storage forms**: glycogen (animals, in liver and muscle), starch (plants)
- **Catabolic entry point**: glycolysis, converting glucose to pyruvate in the cytosol
- Net glycolytic yield per glucose: 2 ATP (net, substrate-level phosphorylation), 2 NADH, 2 pyruvate
- Pyruvate is oxidatively decarboxylated by the **pyruvate dehydrogenase complex** to acetyl-CoA (mitochondrial matrix), generating 1 NADH per pyruvate and releasing $CO_2$
- Glucose yields roughly ~30-32 ATP per molecule under aerobic conditions when carried through complete oxidation (value varies by shuttle system used to import cytosolic NADH electrons and P/O ratio assumptions)
- **[Inference]** Older textbooks cite ~36-38 ATP per glucose; the lower ~30-32 figure reflects revised P/O ratio estimates (2.5 ATP/NADH, 1.5 ATP/FADH₂) now considered more accurate, so the exact number is source-dependent

#### Lipids

- **Storage form**: triacylglycerols (triglycerides), stored in adipocytes as a high-density energy reserve
- **Mobilization**: lipolysis, catalyzed by hormone-sensitive lipase and adipose triglyceride lipase, releasing free fatty acids and glycerol
- **Catabolic entry point**: β-oxidation, occurring in the mitochondrial matrix, sequentially cleaving two-carbon units from fatty acyl-CoA as acetyl-CoA
- Each round of β-oxidation yields 1 FADH₂, 1 NADH, and 1 acetyl-CoA
- Glycerol backbone enters glycolysis via conversion to dihydroxyacetone phosphate (DHAP)
- Fatty acids yield substantially more ATP per gram than glucose (~9 kcal/g vs. ~4 kcal/g) due to their highly reduced, anhydrous carbon backbone
- **Carnitine shuttle**: long-chain fatty acyl-CoA requires conjugation to carnitine (via carnitine palmitoyltransferase I/II) to cross the inner mitochondrial membrane, a key regulatory checkpoint

#### Proteins/Amino Acids

- Not a primary storage fuel under normal conditions, but mobilized during fasting, starvation, or high protein turnover
- **Transamination**: amino group transferred to α-ketoglutarate, forming glutamate, catalyzed by aminotransferases (e.g., ALT, AST), using pyridoxal phosphate (vitamin B6) as cofactor
- **Oxidative deamination**: glutamate dehydrogenase releases the amino group as free ammonia ($NH_4^+$), which is detoxified via the urea cycle (in ureotelic organisms)
- Resulting carbon skeletons are classified as:
  - **Glucogenic**: convertible to pyruvate or TCA cycle intermediates, usable for gluconeogenesis
  - **Ketogenic**: convertible only to acetyl-CoA or acetoacetyl-CoA (leucine and lysine are purely ketogenic)
  - Several amino acids are both glucogenic and ketogenic (e.g., isoleucine, phenylalanine, tryptophan, tyrosine, threonine)

### Comparative Fuel Metabolism Table

| Fuel | Storage Form | Entry Pathway | Entry Point to TCA | Energy Density |
| --- | --- | --- | --- | --- |
| Carbohydrate | Glycogen | Glycolysis | Acetyl-CoA (via pyruvate) | ~4 kcal/g |
| Lipid | Triacylglycerol | β-oxidation | Acetyl-CoA | ~9 kcal/g |
| Protein | (none dedicated) | Transamination/deamination | Various TCA intermediates or acetyl-CoA | ~4 kcal/g |

### Regulatory Integration: Fuel Selection

- **Randle cycle (glucose-fatty acid cycle)**: elevated fatty acid oxidation generates citrate and acetyl-CoA that allosterically inhibit phosphofructokinase-1 and pyruvate dehydrogenase, sparing glucose when lipid fuel is abundant — a key mechanism of metabolic fuel switching
- **Hormonal control**: insulin promotes glucose uptake, glycogenesis, and lipogenesis (fed state); glucagon and catecholamines promote glycogenolysis and lipolysis (fasted state)
- **AMPK** acts as a cellular energy sensor, activated by a rising AMP:ATP ratio, switching on catabolic ATP-generating pathways (fatty acid oxidation, glucose uptake) while switching off ATP-consuming anabolic pathways

### Diagram: Convergence of Fuel Catabolism on Acetyl-CoA (svg_diagram)

```mermaid
flowchart TD
    A[Carbohydrates: Glycogen/Starch] --> A1[Glucose]
    A1 --> A2[Glycolysis]
    A2 --> A3[Pyruvate]
    A3 --> A4[Pyruvate Dehydrogenase Complex]

    B[Lipids: Triacylglycerols] --> B1[Fatty Acids + Glycerol]
    B1 --> B2[beta-oxidation]
    B1 --> B3[Glycerol to DHAP to Glycolysis]

    C[Proteins] --> C1[Amino Acids]
    C1 --> C2[Transamination/Deamination]
    C2 --> C3[Carbon Skeletons]

    A4 --> D[Acetyl-CoA]
    B2 --> D
    C3 --> D
    C3 --> A3

    D --> E[Citric Acid Cycle]
    E --> F[NADH and FADH2]
    F --> G[Electron Transport Chain]
    G --> H[Oxidative Phosphorylation: ATP]
```

### Worked Example: Estimating Caloric Yield from Mixed Fuel Intake

**Example**

A meal contains 50 g carbohydrate, 20 g fat, and 15 g protein.

$$E = (50 \times 4) + (20 \times 9) + (15 \times 4) = 200 + 180 + 60 = 440\ \text{kcal}$$

This illustrates the disproportionate caloric contribution of fat despite lower mass, consistent with its role as the most energy-dense catabolic fuel, reflecting its highly reduced carbon-hydrogen bonds relative to the partially oxidized carbons in carbohydrates.

### Conclusion

Catabolism operates as a convergent funnel: three structurally distinct fuel classes — carbohydrates, lipids, and proteins — are degraded through pathway-specific routes that all deposit their carbon skeletons into the acetyl-CoA pool (or directly into TCA cycle intermediates), from which terminal oxidation and oxidative phosphorylation extract the majority of usable cellular energy. Understanding this convergence is foundational to interpreting cellular respiration, metabolic regulation, and fuel selection physiology.

**Related Topics**

- Glycolysis: detailed enzymology and regulation
- β-oxidation: enzymatic steps and regulation by carnitine shuttle
- The citric acid cycle: reactions, regulation, and anaplerosis
- Electron transport chain and chemiosmotic ATP synthesis
- Urea cycle and nitrogen disposal
- Ketogenesis and ketone body utilization during fasting
- Hormonal regulation of fuel metabolism (insulin, glucagon, AMPK)