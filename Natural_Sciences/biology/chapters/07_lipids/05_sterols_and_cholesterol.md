## Sterols and Cholesterol

### Definition and Structural Class

Sterols are a subclass of lipids characterized by a fused four-ring hydrocarbon core known as the steroid nucleus (perhydrocyclopentanophenanthrene ring system), distinguishing them structurally from fatty acid–based lipids like triglycerides and phospholipids.

**Key Points:**

- The steroid nucleus consists of three six-membered rings (A, B, C) and one five-membered ring (D), fused together
- Sterols are technically amphipathic but far less polar than phospholipids — they possess only a single small polar hydroxyl group
- Cholesterol is the principal sterol in animal cell membranes; plants contain phytosterols (e.g., sitosterol, stigmasterol), and fungi contain ergosterol

### Cholesterol Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 260" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Cholesterol Structure (svg_diagram)</text>

<polygon points="60,150 100,130 140,150 140,190 100,210 60,190" fill="none" stroke="black" stroke-width="2" />

<polygon points="140,150 180,130 220,150 220,190 180,210 140,190" fill="none" stroke="black" stroke-width="2" />

<polygon points="220,150 260,130 300,150 300,190 260,210 220,190" fill="none" stroke="black" stroke-width="2" />

<polygon points="300,155 335,135 365,160 350,195 310,192" fill="none" stroke="black" stroke-width="2" />

<text x="70" y="230" font-size="10">Rings A-B-C-D: fused steroid nucleus</text>


<line x1="60" y1="150" x2="30" y2="130" stroke="black" stroke-width="2" />
<text x="0" y="125" font-size="10">-OH</text>
<text x="5" y="140" font-size="8">(polar head)</text>

<line x1="365" y1="160" x2="420" y2="140" stroke="black" stroke-width="2" />
<line x1="420" y1="140" x2="450" y2="155" stroke="black" stroke-width="2" />
<line x1="450" y1="155" x2="480" y2="140" stroke="black" stroke-width="2" />
<text x="400" y="120" font-size="9">Branched hydrocarbon tail</text>
<text x="400" y="105" font-size="9">(nonpolar)</text>

<text x="20" y="250" font-size="10">Single -OH group at C3 = only polar feature; rest of molecule is hydrophobic</text>

</svg>

**Key Points:**

- A single hydroxyl group at carbon-3 (C3) of ring A provides the sole polar character
- The fused ring system is rigid and planar, unlike the flexible hydrocarbon chains of fatty acids
- A short branched hydrocarbon tail extends from ring D

### Cholesterol's Position in the Membrane

Cholesterol intercalates between phospholipid molecules within the bilayer, oriented with its hydroxyl group near the polar head groups and its rigid ring system alongside the phospholipid hydrocarbon tails.

```mermaid
flowchart TD
    A[Phospholipid Bilayer] --> B[Cholesterol Insertion]
    B --> C{Temperature Condition}
    C -->|High Temperature| D[Restrains phospholipid tail movement, reduces fluidity]
    C -->|Low Temperature| E[Prevents tight tail packing, prevents rigid gel-phase formation]
    D --> F[Net Effect: Fluidity Buffer]
    E --> F
```

**Key Points:**

- At high temperatures, cholesterol's rigid ring system restrains the movement of adjacent phospholipid fatty acid tails, decreasing membrane fluidity
- At low temperatures, cholesterol disrupts the tight packing of phospholipid tails, preventing the membrane from solidifying into a rigid gel phase
- This dual, temperature-dependent action is generally described as a membrane fluidity "buffer," moderating fluidity within a functional range rather than pushing it strictly in one direction
- Cholesterol also reduces membrane permeability to small water-soluble molecules by filling packing defects in the bilayer

### Lipid Rafts

Cholesterol, along with sphingolipids, tends to cluster into discrete membrane microdomains called lipid rafts.

- Lipid rafts are regions of the plasma membrane enriched in cholesterol and sphingolipids, more ordered and less fluid than surrounding bilayer regions
- [Inference] These domains are widely thought to serve as organizing platforms for signal transduction proteins and receptor clustering, though the precise size, stability, and in vivo behavior of rafts remains an active area of biophysical research

### Cholesterol Biosynthesis (Overview)

Cholesterol is synthesized endogenously, primarily in the liver, via the mevalonate pathway.

**Simplified sequence:**

1. Acetyl-CoA molecules combine to form HMG-CoA (3-hydroxy-3-methylglutaryl-CoA)
2. HMG-CoA reductase (the rate-limiting, regulated enzyme) converts HMG-CoA to mevalonate
3. Mevalonate is converted through several steps to isoprenoid units (isopentenyl pyrophosphate)
4. Isoprenoid units condense to form squalene
5. Squalene is cyclized to form the first sterol, lanosterol, which is further modified to cholesterol

$$\text{Acetyl-CoA} \rightarrow \text{HMG-CoA} \xrightarrow{\text{HMG-CoA reductase}} \text{Mevalonate} \rightarrow \cdots \rightarrow \text{Cholesterol}$$

**Example:**

Statin drugs (e.g., atorvastatin, simvastatin) competitively inhibit HMG-CoA reductase, reducing hepatic cholesterol synthesis. This lowers intracellular cholesterol, upregulating LDL receptor expression and increasing clearance of LDL particles from the blood.

### Regulation of Cholesterol Synthesis

- HMG-CoA reductase activity is regulated at multiple levels: transcriptionally (via SREBP-2, sterol regulatory element-binding protein), post-translationally (phosphorylation via AMP-activated protein kinase reduces activity), and via feedback inhibition by cholesterol itself
- SREBP-2 is held inactive in the ER membrane when cholesterol levels are sufficient; when cholesterol is low, SREBP-2 is transported to the Golgi, proteolytically cleaved, and the active fragment translocates to the nucleus to upregulate genes for cholesterol synthesis and LDL receptor expression

### Cholesterol Transport: Lipoproteins

Because cholesterol (like triglycerides) is insoluble in blood plasma, it is transported in lipoprotein particles.

| Lipoprotein | Density | Primary Function | Clinical Association |
| --- | --- | --- | --- |
| Chylomicrons | Lowest | Transport dietary lipids from intestine | — |
| VLDL | Very low | Transport endogenous triglycerides/cholesterol from liver | Precursor to LDL |
| LDL | Low | Deliver cholesterol to peripheral tissues | "Bad cholesterol" — elevated levels associated with atherosclerosis risk |
| HDL | High | Reverse cholesterol transport — return excess cholesterol to liver | "Good cholesterol" — higher levels generally associated with lower cardiovascular risk |

**Key Points:**

- LDL particles are taken up by cells via receptor-mediated endocytosis, binding the LDL receptor which recognizes apolipoprotein B-100 on the particle surface
- HDL particles accept cholesterol effluxed from peripheral tissues (facilitated by transporters such as ABCA1) and transport it back to the liver for excretion or recycling
- [Unverified] The precise causal relationship between LDL/HDL levels and cardiovascular disease risk involves additional factors (particle size, oxidation state, genetic background) beyond simple concentration, and is the subject of ongoing clinical research

### Biological Functions of Cholesterol

1. **Membrane structure:** fluidity modulation and permeability barrier reinforcement, as described above
2. **Steroid hormone precursor:** substrate for synthesis of glucocorticoids, mineralocorticoids, and sex hormones (progesterone, testosterone, estrogen) via steroidogenic enzyme pathways in the adrenal cortex and gonads
3. **Bile acid precursor:** converted in the liver to bile acids/bile salts, which emulsify dietary fats in the small intestine
4. **Vitamin D precursor:** 7-dehydrocholesterol (a cholesterol derivative) is converted to vitamin D3 (cholecalciferol) in the skin upon UV-B exposure

```mermaid
flowchart TD
    A[Cholesterol] --> B[Membrane Component]
    A --> C[Steroid Hormones]
    A --> D[Bile Acids]
    A --> E[Vitamin D Precursor]
    C --> C1[Glucocorticoids]
    C --> C2[Mineralocorticoids]
    C --> C3[Sex Hormones]
```

### Clinical Relevance

- **Atherosclerosis:** accumulation of oxidized LDL cholesterol within arterial walls triggers an inflammatory response, foam cell formation (lipid-laden macrophages), and plaque development, narrowing arteries and increasing risk of cardiovascular events
- **Familial hypercholesterolemia:** genetic disorder caused by LDL receptor mutations, resulting in markedly elevated LDL cholesterol and early-onset cardiovascular disease
- **Statins:** widely prescribed to reduce cholesterol synthesis, as described above

### Comparison: Cholesterol vs. Phospholipids in Membranes

| Property | Cholesterol | Phospholipids |
| --- | --- | --- |
| Core structure | Fused 4-ring steroid nucleus | Glycerol/sphingosine backbone with fatty acid tails |
| Polar groups | Single -OH | Phosphate-linked head group |
| Shape | Rigid, planar | Flexible, cylindrical/conical |
| Membrane role | Fluidity modulator, permeability barrier | Primary structural bilayer component |
| Abundance in typical animal plasma membrane | Substantial fraction of total lipid content | Majority of total lipid content |

**Related Topics:**

- Steroid Hormone Biosynthesis Pathways
- Lipoprotein Metabolism and Atherosclerosis
- HMG-CoA Reductase Regulation and Statin Pharmacology
- Bile Acid Synthesis and Enterohepatic Circulation
- Vitamin D Synthesis and Metabolism
- Lipid Rafts and Membrane Microdomain Signaling