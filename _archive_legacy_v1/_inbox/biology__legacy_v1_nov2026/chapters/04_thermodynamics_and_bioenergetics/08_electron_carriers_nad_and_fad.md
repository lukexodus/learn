## Electron Carriers NAD and FAD

Nicotinamide adenine dinucleotide (NAD) and flavin adenine dinucleotide (FAD) are the two principal soluble and enzyme-bound redox cofactors of catabolic metabolism. They capture the free energy released when fuel molecules (carbohydrates, fatty acids, amino acids) are oxidized. They hold it as reducing equivalents (electrons) and deliver those electrons to the mitochondrial electron transport chain (ETC), where it is converted into a proton gradient and ultimately ATP. They are the link between substrate oxidation and ATP synthesis in cellular bioenergetics.

**Key Points**

- NAD cycles between the oxidized form $\text{NAD}^+$ and the reduced form $\text{NADH}$, carrying two electrons as a **hydride ion** ($\text{H}^-$). It acts as a freely diffusing **co-substrate** shared among many dehydrogenases.
- FAD cycles between FAD, the semiquinone radical $\text{FADH}^\bullet$, and $\text{FADH}_2$. It is typically a **tightly or covalently bound prosthetic group** that can carry one or two electrons.
- The standard reduction potential of $\text{NAD}^+/\text{NADH}$ is about $-0.320\ \text{V}$, which makes NADH a strong reductant. Protein-bound FAD potentials span a wide range, so FAD-linked enzymes feed electrons into the ETC at a higher (less negative) energy level.
- Per two electrons, NADH oxidation by $\text{O}_2$ releases roughly $-219\ \text{kJ/mol}$, versus roughly $-152\ \text{kJ/mol}$ for a succinate/$\text{FADH}_2$-level donor. This is why NADH yields more ATP than $\text{FADH}_2$.
- Cells keep $\text{NAD}^+/\text{NADH}$ high (oxidized) in the cytosol to drive catabolism, and $\text{NADP}^+/\text{NADPH}$ low (reduced) to drive biosynthesis.
- NAD is also consumed as a substrate by sirtuins, PARPs, and CD38, so it is a signaling molecule as well as a redox carrier.

### Redox Chemistry Refresher

**Oxidation–reduction (redox) reactions** transfer electrons from a donor (the reductant, which is oxidized) to an acceptor (the oxidant, which is reduced). The tendency of a redox couple to accept electrons is quantified by its **standard reduction potential**, $E^{\circ\prime}$, measured at pH 7, 25 °C, and 1 M concentrations. Electrons flow spontaneously from couples with more negative $E^{\circ\prime}$ toward couples with more positive $E^{\circ\prime}$.

Many biological oxidations are **dehydrogenations**, in which a substrate loses two hydrogen atoms (two electrons plus two protons). Soluble **coenzymes** such as NAD and FAD accept these reducing equivalents. A general NAD-linked dehydrogenase reaction is:

$$\text{AH}_2 + \text{NAD}^+ \rightleftharpoons \text{A} + \text{NADH} + \text{H}^+$$

### Structure of NAD

NAD is a dinucleotide: two nucleotides joined through their 5′-phosphate groups by a pyrophosphate bridge.

- **Nicotinamide mononucleotide (NMN)**: a nicotinamide ring (derived from vitamin B3) attached through an N-glycosidic bond to a ribose-5-phosphate.
- **Adenosine monophosphate (AMP)**: adenine plus ribose-5-phosphate.
- **Pyrophosphate linkage** joining the two phosphates.

The reactive site is **C4 of the nicotinamide ring**. In $\text{NAD}^+$ the ring is aromatic and carries a positive charge on the ring nitrogen. When a hydride adds at C4, the ring becomes a non-aromatic 1,4-dihydropyridine, and this is the structure of NADH.

$$\text{NAD}^+ + 2e^- + \text{H}^+ \rightleftharpoons \text{NADH} \qquad E^{\circ\prime} \approx -0.320\ \text{V}$$

| Property | NAD⁺ / NADH | NADP⁺ / NADPH |
| --- | --- | --- |
| Extra group | None | 2′-phosphate on the adenosine ribose |
| Principal role | Catabolic oxidations, ETC electron donor | Reductive biosynthesis, antioxidant defense |
| Typical free ratio (oxidized : reduced) | High in cytosol (approximately hundreds to 1), lower in mitochondria | Very low (strongly reduced), approximately 0.01 in many tissues |
| Key enzyme examples | GAPDH, LDH, MDH, isocitrate DH | G6PD, 6-phosphogluconate DH, glutathione reductase, fatty acid synthase |
| Discrimination | Enzymes distinguish the two by the 2′-phosphate | Same |

Ratios are approximate, tissue-dependent, and method-dependent estimates (often inferred from equilibrium of reporter redox couples).

### Structure of FAD

FAD consists of:

- **Riboflavin (vitamin B2)**: a tricyclic **isoalloxazine ring** (the redox-active moiety) attached to the sugar alcohol **ribitol**.
- **Phosphorylation and adenylylation**: riboflavin-5′-phosphate is **flavin mononucleotide (FMN)**. Linking FMN to AMP through a pyrophosphate bond gives **FAD**.

The isoalloxazine ring accepts electrons at **N5 and N1**, and can exist in three oxidation states:

| State | Electrons accepted | Approximate appearance |
| --- | --- | --- |
| Oxidized flavin (quinone), $\text{FAD}$ | 0 | Yellow; absorbs near 450 nm; fluorescent |
| Semiquinone radical, $\text{FADH}^\bullet$ (neutral) or $\text{FAD}^{\bullet-}$ (anionic) | 1 | Blue (neutral) or red (anionic) |
| Hydroquinone, $\text{FADH}_2$ (or anionic $\text{FADH}^-$) | 2 | Nearly colorless; not fluorescent |

$$\text{FAD} + 2e^- + 2\text{H}^+ \rightleftharpoons \text{FADH}_2$$

The free-flavin potential is about $-0.219\ \text{V}$, but the protein environment **tunes** the potential over a range of several hundred millivolts. This is why flavoproteins can serve as electron donors and acceptors across a wide span of redox energies.

### Comparison of NAD and FAD

| Feature | NAD | FAD |
| --- | --- | --- |
| Vitamin precursor | Niacin (B3: nicotinic acid, nicotinamide, nicotinamide riboside) and the amino acid tryptophan | Riboflavin (B2) |
| Redox-active group | Nicotinamide ring | Isoalloxazine ring |
| Electrons per cycle | 2 (hydride transfer; no stable radical form) | 1 or 2 (stable semiquinone) |
| Association with enzyme | Loosely bound, diffusible co-substrate | Usually tightly or covalently bound prosthetic group |
| Reduction potential | $-0.320\ \text{V}$ (fixed for the free couple) | $-0.219\ \text{V}$ free; strongly tuned by protein |
| Protons taken up | 1 $\text{H}^+$ per 2 $e^-$ (hydride + proton released to solvent) | 2 $\text{H}^+$ per 2 $e^-$ |
| Compartment of use | Cytosol, mitochondria, nucleus | Mostly mitochondria, peroxisomes, ER |
| Entry point into ETC | Complex I (via FMN) | Complex II, ETF-ubiquinone oxidoreductase, mitochondrial glycerol-3-phosphate dehydrogenase |
| Approximate ATP per reduced carrier | ~2.5 | ~1.5 |

### Mechanisms of Electron Transfer

#### NAD-Dependent Dehydrogenases

- **Hydride transfer**: the enzyme positions the substrate's C–H bond adjacent to C4 of nicotinamide, and a hydride ($\text{H}^-$, two electrons plus one proton) moves directly to C4. The remaining proton is released to solvent.
- **Stereospecificity**: the transferred hydrogen is delivered to one face of the ring. Enzymes such as alcohol dehydrogenase, lactate dehydrogenase, and malate dehydrogenase are **A-side (pro-R)** specific; glyceraldehyde-3-phosphate dehydrogenase and glutamate dehydrogenase are **B-side (pro-S)** specific.
- **Binding fold**: most NAD-binding dehydrogenases share a **Rossmann fold** (a $\beta\alpha\beta\alpha\beta$ nucleotide-binding motif with a characteristic glycine-rich loop) that cradles the dinucleotide.
- **Reversibility**: the direction depends on the cellular concentrations of substrates and the $\text{NAD}^+/\text{NADH}$ ratio, not on the enzyme alone.

#### FAD-Dependent Flavoproteins

- **Tightly bound cofactor**: FAD is held in the enzyme and reoxidized by a second acceptor, so the enzyme follows a cyclic (ping-pong type) pattern. A well-known example is succinate dehydrogenase, which has FAD covalently attached to a histidine in the SDHA subunit.
- **One- versus two-electron flexibility**: because flavins stabilize the semiquinone, they bridge **two-electron donors** (substrates, NADH) and **one-electron acceptors** (iron–sulfur clusters, hemes, quinone radicals).
- **Oxidase reactivity**: some flavoenzymes (oxidases) transfer electrons directly to $\text{O}_2$, producing $\text{H}_2\text{O}_2$ (for example, D-amino acid oxidase and monoamine oxidase).

### Thermodynamics of Electron Carrier Redox Reactions

The free-energy change for a redox reaction links to the difference in reduction potentials:

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}, \qquad \Delta E^{\circ\prime} = E^{\circ\prime}_{\text{acceptor}} - E^{\circ\prime}_{\text{donor}}$$

where $n$ is the number of electrons transferred and $F = 96.485\ \text{kJ}\cdot\text{V}^{-1}\cdot\text{mol}^{-1}$ (Faraday constant). Under non-standard conditions, the **Nernst equation** gives the actual potential:

$$E = E^{\circ\prime} + \frac{RT}{nF}\ln\frac{[\text{ox}]}{[\text{red}]}$$

**Selected Standard Reduction Potentials (pH 7, ~25 °C)**

| Redox couple | $E^{\circ\prime}$ (V) |
| --- | --- |
| $\text{NADP}^+/\text{NADPH}$ | −0.324 |
| $\text{NAD}^+/\text{NADH}$ | −0.320 |
| 1,3-Bisphosphoglycerate / glyceraldehyde-3-phosphate | −0.290 |
| Free $\text{FAD}/\text{FADH}_2$ | −0.219 |
| Acetaldehyde / ethanol | −0.197 |
| Pyruvate / lactate | −0.185 |
| Oxaloacetate / malate | −0.166 |
| Fumarate / succinate | +0.031 |
| Ubiquinone / ubiquinol | +0.045 |
| Cytochrome c ($\text{Fe}^{3+}/\text{Fe}^{2+}$) | +0.254 |
| $\tfrac{1}{2}\text{O}_2 / \text{H}_2\text{O}$ | +0.816 |

**Example: Free energy of NADH oxidation by O₂**

$\Delta E^{\circ\prime} = 0.816 - (-0.320) = 1.136\ \text{V}$, and $n = 2$:

$$\Delta G^{\circ\prime} = -2 \times 96.485 \times 1.136 \approx -219\ \text{kJ/mol}\ (\approx -52\ \text{kcal/mol})$$

**Example: Free energy of succinate (FAD-linked) oxidation by O₂**

$\Delta E^{\circ\prime} = 0.816 - 0.031 = 0.785\ \text{V}$:

$$\Delta G^{\circ\prime} = -2 \times 96.485 \times 0.785 \approx -152\ \text{kJ/mol}\ (\approx -36\ \text{kcal/mol})$$

The roughly 67 kJ/mol difference explains why electrons entering at the FAD level support fewer proton-pumping steps than electrons entering at the NADH level.

### Redox Energy Ladder

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" width="100%" role="img" aria-labelledby="redoxTitle">
<title id="redoxTitle">Redox Potential Ladder of Electron Carriers (svg_diagram)</title>
<rect x="0" y="0" width="900" height="480" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Redox Potential Ladder of Electron Carriers (svg_diagram)</text>
<line x1="60" y1="55" x2="60" y2="425" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text transform="translate(16 240) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">E°' (V), pH 7</text>
<line x1="54" y1="60" x2="66" y2="60" stroke="#333333" />
<text x="50" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">-0.4</text>
<line x1="54" y1="169" x2="66" y2="169" stroke="#333333" />
<text x="50" y="173" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.0</text>
<line x1="54" y1="278" x2="66" y2="278" stroke="#333333" />
<text x="50" y="282" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">+0.4</text>
<line x1="54" y1="386" x2="66" y2="386" stroke="#333333" />
<text x="50" y="390" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">+0.8</text>
<line x1="185" y1="82" x2="845" y2="82" stroke="#999999" stroke-dasharray="4 4" />
<line x1="810" y1="391" x2="845" y2="391" stroke="#999999" stroke-dasharray="4 4" />
<rect x="80" y="77" width="105" height="10" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="132" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">NAD⁺/NADH</text>
<text x="132" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">-0.320 V</text>
<text x="132" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-style="italic" fill="#444444">hydride carrier</text>
<rect x="205" y="104" width="105" height="10" fill="#fff2c2" stroke="#b58900" stroke-width="1.5" />
<text x="257" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">FAD/FADH₂ (free)</text>
<text x="257" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">-0.219 V</text>
<text x="257" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-style="italic" fill="#444444">protein tunes value</text>
<rect x="330" y="172" width="105" height="10" fill="#e6e6e6" stroke="#555555" stroke-width="1.5" />
<text x="382" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Fumarate/succinate</text>
<text x="382" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">+0.031 V</text>
<text x="382" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-style="italic" fill="#444444">Complex II couple</text>
<rect x="455" y="176" width="105" height="10" fill="#e6e6e6" stroke="#555555" stroke-width="1.5" />
<text x="507" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">UQ/UQH₂</text>
<text x="507" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">+0.045 V</text>
<text x="507" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-style="italic" fill="#444444">membrane Q pool</text>
<rect x="580" y="233" width="105" height="10" fill="#e6e6e6" stroke="#555555" stroke-width="1.5" />
<text x="632" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Cyt c (Fe³⁺/Fe²⁺)</text>
<text x="632" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">+0.254 V</text>
<text x="632" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-style="italic" fill="#444444">mobile heme carrier</text>
<rect x="705" y="386" width="105" height="10" fill="#d9f2d9" stroke="#2e7d32" stroke-width="1.5" />
<text x="757" y="379" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">½O₂/H₂O</text>
<text x="757" y="413" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">+0.816 V</text>
<text x="757" y="427" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-style="italic" fill="#444444">terminal acceptor</text>
<line x1="185" y1="82" x2="205" y2="109" stroke="#444444" stroke-width="1.2" marker-end="url(#arr)" />
<line x1="310" y1="109" x2="330" y2="177" stroke="#444444" stroke-width="1.2" marker-end="url(#arr)" />
<line x1="435" y1="177" x2="455" y2="181" stroke="#444444" stroke-width="1.2" marker-end="url(#arr)" />
<line x1="560" y1="181" x2="580" y2="238" stroke="#444444" stroke-width="1.2" marker-end="url(#arr)" />
<line x1="685" y1="238" x2="705" y2="391" stroke="#444444" stroke-width="1.2" marker-end="url(#arr)" />
<line x1="845" y1="85" x2="845" y2="388" stroke="#444444" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text transform="translate(872 236) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">ΔE°' = 1.136 V (NADH to O₂)</text>
<text x="450" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Electrons flow from more negative E°' (top) toward more positive E°' (bottom); larger drops release more free energy.</text>
</svg>

### Metabolic Sources of NADH and FADH₂

| Pathway | Enzyme | Carrier reduced | Location |
| --- | --- | --- | --- |
| Glycolysis | Glyceraldehyde-3-phosphate dehydrogenase | NADH | Cytosol |
| Fermentation (lactate) | Lactate dehydrogenase | Consumes NADH, regenerates NAD⁺ | Cytosol |
| Pyruvate oxidation | Pyruvate dehydrogenase complex (E3 subunit, a FAD enzyme, transfers electrons to NAD⁺) | NADH | Mitochondrial matrix |
| TCA cycle | Isocitrate dehydrogenase | NADH | Matrix |
| TCA cycle | α-Ketoglutarate dehydrogenase complex | NADH | Matrix |
| TCA cycle | Succinate dehydrogenase (Complex II) | FADH₂ (enzyme-bound) | Inner mitochondrial membrane |
| TCA cycle | Malate dehydrogenase | NADH | Matrix |
| β-Oxidation | Acyl-CoA dehydrogenases | FADH₂ (passed to electron-transfer flavoprotein, ETF) | Matrix |
| β-Oxidation | 3-Hydroxyacyl-CoA dehydrogenase | NADH | Matrix |
| Glycerol-3-phosphate shuttle | Mitochondrial glycerol-3-phosphate dehydrogenase | FADH₂ | Outer face of inner membrane |

**Example: Reduced carriers from one glucose (complete oxidation)**

- Glycolysis: 2 NADH
- Pyruvate dehydrogenase (2 pyruvate): 2 NADH
- TCA cycle (2 acetyl-CoA): 6 NADH + 2 FADH₂
- **Total: 10 NADH + 2 FADH₂**, plus 4 substrate-level ATP/GTP equivalents (2 net from glycolysis, 2 from the TCA cycle).

**Example: Reduced carriers from palmitoyl-CoA (C16)**

- β-Oxidation: 7 cycles gives 7 FADH₂ + 7 NADH + 8 acetyl-CoA
- TCA cycle (8 acetyl-CoA): 24 NADH + 8 FADH₂ + 8 GTP
- **Total: 31 NADH + 15 FADH₂ + 8 GTP**
- ATP estimate: $31(2.5) + 15(1.5) + 8 = 108$, minus 2 ATP-equivalents for fatty acid activation, giving approximately **106 ATP**.

### Delivery of Electrons to the Electron Transport Chain

```mermaid
flowchart LR
    A["Glycolysis, PDH complex, TCA cycle, beta-oxidation"] -->|"NAD+ reduced"| B["NADH"]
    C["Succinate, fatty acyl-CoA, glycerol-3-phosphate"] -->|"FAD reduced"| D["Enzyme-bound FADH2"]
    B --> E["Complex I (FMN, Fe-S)"]
    D --> F["Complex II, ETF-QO, mtGPD (FAD, Fe-S)"]
    E --> G["Ubiquinone pool Q / QH2"]
    F --> G
    G --> H["Complex III"]
    H --> I["Cytochrome c"]
    I --> J["Complex IV"]
    J --> K["O2 reduced to H2O"]
    E -.->|"4 H+ pumped"| P["Proton motive force"]
    H -.->|"4 H+ pumped"| P
    J -.->|"2 H+ pumped"| P
    P --> L["ATP synthase: ADP + Pi to ATP"]
```

**Entry points and proton pumping**

- **Complex I (NADH:ubiquinone oxidoreductase)** accepts electrons from NADH using a bound **FMN**, passes them through a chain of iron–sulfur clusters, and reduces ubiquinone (Q) to ubiquinol ($\text{QH}_2$). It pumps about 4 $\text{H}^+$ per 2 $e^-$.
- **Complex II (succinate dehydrogenase)** contains covalently bound **FAD**, three Fe–S clusters, and heme b. It reduces Q but **does not pump protons**.
- **ETF-ubiquinone oxidoreductase (ETF-QO)** and **mitochondrial glycerol-3-phosphate dehydrogenase** are additional FAD-containing entry points that feed the Q pool.
- **Complex III** pumps about 4 $\text{H}^+$ and **Complex IV** about 2 $\text{H}^+$ per 2 $e^-$.

Counting these steps gives about **10 $\text{H}^+$ per NADH** and about **6 $\text{H}^+$ per $\text{FADH}_2$**.

**Converting to ATP**

The **proton motive force** (the electrochemical gradient of $\text{H}^+$ across the inner mitochondrial membrane, the basis of chemiosmotic coupling) drives ATP synthase. In animal mitochondria, the c-ring of ATP synthase is commonly taken as having 8 subunits, giving about 2.7 $\text{H}^+$ per ATP synthesized. Including roughly 1 $\text{H}^+$ for import of phosphate and ADP/ATP exchange, the total is about 3.7 $\text{H}^+$ per ATP exported to the cytosol. This gives:

$$\text{NADH} \approx \frac{10}{3.7} \approx 2.7 \rightarrow \text{commonly rounded to } 2.5\ \text{ATP}$$



$$\text{FADH}_2 \approx \frac{6}{3.7} \approx 1.6 \rightarrow \text{commonly rounded to } 1.5\ \text{ATP}$$

Older textbooks use 3 and 2 ATP, respectively. Actual yields vary with c-ring size (which differs among species), proton leak, and tissue conditions, so these values are estimates rather than fixed constants.

#### Shuttles for Cytosolic NADH

The inner mitochondrial membrane is impermeable to NADH, so cytosolic NADH from glycolysis delivers its reducing equivalents by shuttle systems:

| Shuttle | Mechanism | Net outcome per cytosolic NADH | Typical tissues |
| --- | --- | --- | --- |
| **Malate–aspartate** | Cytosolic malate dehydrogenase reduces oxaloacetate to malate; malate enters the matrix and is reoxidized to regenerate matrix NADH (with aspartate/glutamate transamination steps completing the cycle) | Delivers matrix NADH (~2.5 ATP) | Liver, heart, kidney |
| **Glycerol-3-phosphate** | Cytosolic enzyme reduces dihydroxyacetone phosphate to glycerol-3-phosphate using NADH; mitochondrial FAD-dependent enzyme reoxidizes it, passing electrons to Q | Delivers electrons at the Q level (~1.5 ATP) | Skeletal muscle, brain |

Depending on which shuttle is used, complete oxidation of one glucose yields approximately **30 to 32 ATP** under the consensus estimates above.

### Cellular Redox Ratios and the NADH/NADPH Division of Labor

Cells regulate the **free** $\text{NAD}^+/\text{NADH}$ ratio to set the thermodynamic driving force of dehydrogenase reactions.

- **Cytosol**: relatively oxidized (a high $\text{NAD}^+/\text{NADH}$ ratio, on the order of hundreds to one in many estimates), favoring oxidation of substrates such as glyceraldehyde-3-phosphate.
- **Mitochondrial matrix**: considerably more reduced (a ratio on the order of single digits to tens), reflecting rapid NADH production by the TCA cycle and β-oxidation.
- **NADPH pool**: maintained highly reduced (the $\text{NADP}^+/\text{NADPH}$ ratio is very low), supplying reducing power for fatty acid and cholesterol synthesis, nucleotide synthesis, glutathione reduction, and cytochrome P450 reactions. The main source is the oxidative branch of the pentose phosphate pathway.

**Example: Nernst-based potential of the cytosolic NAD couple**

With a ratio $[\text{NAD}^+]/[\text{NADH}] = 700$ at 37 °C (310.15 K):

$$E = -0.320 + \frac{(8.314)(310.15)}{2(96485)}\ln(700) \approx -0.232\ \text{V}$$

In a mitochondrial matrix with a ratio of 8, the same calculation gives about $-0.292\ \text{V}$. The more negative matrix potential means NADH there is a stronger reductant, consistent with its role as the ETC electron supplier.

### Regeneration of NAD⁺

Because NAD is present in limited amounts, oxidative pathways stall unless $\text{NAD}^+$ is regenerated.

- **Aerobic respiration**: NADH donates electrons to Complex I, regenerating $\text{NAD}^+$.
- **Lactate fermentation**: lactate dehydrogenase reduces pyruvate, regenerating cytosolic $\text{NAD}^+$ so glycolysis can continue without $\text{O}_2$.

$$\text{Pyruvate} + \text{NADH} + \text{H}^+ \rightleftharpoons \text{Lactate} + \text{NAD}^+$$

- **Alcoholic fermentation**: pyruvate is decarboxylated to acetaldehyde, which alcohol dehydrogenase reduces to ethanol, oxidizing NADH.

**Example: Ethanol metabolism and redox imbalance**

Hepatic oxidation of ethanol by alcohol dehydrogenase and then aldehyde dehydrogenase produces two NADH per ethanol. The resulting high NADH/$\text{NAD}^+$ ratio shifts the lactate dehydrogenase reaction toward lactate and the malate dehydrogenase reaction toward malate. This diverts pyruvate and oxaloacetate away from gluconeogenesis, which can contribute to hypoglycemia and lactic acidosis in heavy alcohol intake.

### Biosynthesis and Vitamin Precursors

#### NAD⁺ Biosynthesis

| Pathway | Starting material | Key steps |
| --- | --- | --- |
| **De novo (kynurenine)** | Tryptophan | Tryptophan to quinolinic acid, then quinolinate phosphoribosyltransferase forms nicotinic acid mononucleotide (NaMN) |
| **Preiss–Handler** | Nicotinic acid (niacin) | NAPRT forms NaMN, NMNAT forms nicotinic acid adenine dinucleotide, NAD synthetase amidates to NAD⁺ |
| **Salvage** | Nicotinamide (NAM) or nicotinamide riboside | NAMPT converts NAM to nicotinamide mononucleotide (NMN); NMNAT converts NMN to NAD⁺ |

The salvage pathway recycles the nicotinamide released by NAD-consuming enzymes and is the dominant route in many mammalian tissues. About 60 mg of dietary tryptophan is commonly counted as equivalent to 1 mg of niacin ("niacin equivalents").

#### FAD Biosynthesis

$$\text{Riboflavin} \xrightarrow{\text{riboflavin kinase, ATP}} \text{FMN} \xrightarrow{\text{FAD synthetase, ATP}} \text{FAD}$$

### NAD⁺ as a Consumed Substrate

Besides serving as a recycling cofactor, $\text{NAD}^+$ is **cleaved** at the glycosidic bond between nicotinamide and ribose by several enzyme families:

- **Sirtuins (SIRT1–7)**: NAD⁺-dependent protein deacylases that release nicotinamide and O-acetyl-ADP-ribose while removing acyl groups from lysines; involved in metabolic regulation and stress responses.
- **PARPs (poly-ADP-ribose polymerases)**: transfer ADP-ribose units to proteins, central to DNA damage response; heavy PARP activation can deplete cellular NAD⁺.
- **CD38 / CD157**: NAD glycohydrolases and ADP-ribosyl cyclases producing ADP-ribose and cyclic ADP-ribose (a calcium-mobilizing messenger).
- **SARM1**: an NAD⁺-cleaving enzyme implicated in programmed axon degeneration.

Supplementation with NAD precursors (such as nicotinamide riboside or NMN) to raise NAD⁺ levels is actively studied in aging and metabolic disease; the extent of clinical benefit in humans remains under investigation [Unverified].

### Measuring NAD and FAD Experimentally

#### Absorbance at 340 nm

NADH absorbs strongly at **340 nm**, whereas $\text{NAD}^+$ does not (both absorb near 260 nm because of adenine). Dehydrogenase activity is therefore routinely followed spectrophotometrically using the Beer–Lambert law:

$$A = \varepsilon c l, \qquad \varepsilon_{340}(\text{NADH}) = 6220\ \text{M}^{-1}\text{cm}^{-1}$$

**Example: Rate calculation**

An LDH assay shows $\Delta A_{340} = 0.311\ \text{min}^{-1}$ in a 1 cm cuvette:

$$\frac{\Delta c}{\Delta t} = \frac{0.311}{6220} = 5.0\times10^{-5}\ \text{M/min} = 50\ \mu\text{M/min}$$

In a 3.0 mL reaction volume this corresponds to $0.15\ \mu\text{mol/min}$ of NADH formed or consumed.

#### Autofluorescence Imaging

Free and bound NADH fluoresce (excitation ~340 nm, emission ~460 nm), and oxidized flavins (FAD) fluoresce (excitation ~450 nm, emission ~530 nm), whereas $\text{NAD}^+$ and $\text{FADH}_2$ do not. The ratio of these signals (the "optical redox ratio") and fluorescence lifetime imaging (FLIM) are used as label-free indicators of cellular metabolic state.

#### Computational Example

```python
import math

F = 96.485      # kJ/(V·mol)

def delta_g_standard(n, e_acceptor, e_donor):
    """ΔG°' in kJ/mol = -n F (E_acceptor - E_donor)."""
    return -n * F * (e_acceptor - e_donor)

def nernst(e0, n, ratio_ox_over_red, temperature=310.15):
    """Actual potential (V) for a couple given [ox]/[red]."""
    return e0 + (8.314 * temperature / (n * 96485)) * math.log(ratio_ox_over_red)

print(f"NADH -> O2      : {delta_g_standard(2, 0.816, -0.320):.1f} kJ/mol")
print(f"Succinate -> O2 : {delta_g_standard(2, 0.816, 0.031):.1f} kJ/mol")
print(f"Cytosol  E(NAD+/NADH), ratio 700 : {nernst(-0.320, 2, 700):.3f} V")
print(f"Matrix   E(NAD+/NADH), ratio 8   : {nernst(-0.320, 2, 8):.3f} V")
```

**Output**



```
NADH -> O2      : -219.2 kJ/mol
Succinate -> O2 : -151.5 kJ/mol
Cytosol  E(NAD+/NADH), ratio 700 : -0.232 V
Matrix   E(NAD+/NADH), ratio 8   : -0.292 V
```

These values use textbook standard potentials and illustrative ratios; real cellular values depend on pH, temperature, ionic conditions, and measurement method.

### Clinical and Physiological Relevance

| Condition | Link to NAD/FAD |
| --- | --- |
| **Pellagra** | Severe niacin (and tryptophan) deficiency; classically dermatitis, diarrhea, and dementia. Prevalent historically in maize-dependent diets where niacin is poorly available. |
| **Ariboflavinosis** | Riboflavin deficiency; cheilosis, angular stomatitis, glossitis, and seborrheic dermatitis. |
| **MCAD deficiency** | Defect in a FAD-dependent acyl-CoA dehydrogenase; impaired fatty acid oxidation with hypoketotic hypoglycemia. |
| **Multiple acyl-CoA dehydrogenase deficiency (MADD)** | Defects in ETF or ETF-QO; some forms are riboflavin-responsive. |
| **Complex I deficiency** | Impaired NADH oxidation; lactic acidosis and neurologic disease (including Leigh syndrome in some cases). |
| **SDH (Complex II) mutations** | Associated with paragangliomas and pheochromocytomas, in part through succinate accumulation. |
| **Alcohol-induced redox shift** | Elevated NADH/NAD⁺ ratio in liver, as described above. |

### Common Pitfalls

- NADH does **not** reduce $\text{O}_2$ directly; its electrons pass through the ETC complexes, with Complex IV reducing $\text{O}_2$.
- "$\text{FADH}_2$" in respiratory chains is generally **enzyme-bound**, not a freely diffusing pool like NADH.
- Standard potentials ($E^{\circ\prime}$) describe 1 M conditions; actual driving forces depend on concentration ratios through the Nernst equation.
- Complex I uses **FMN**, not FAD, as its flavin cofactor.
- NAD and NADP are chemically similar but kept in opposite redox states in cells; they are not interchangeable in function.
- ATP-per-carrier values (2.5 and 1.5) are approximations that depend on proton stoichiometries.

### Practice Problems

**Example 1: Lactate dehydrogenase thermodynamics**

Calculate $\Delta G^{\circ\prime}$ for NADH reducing pyruvate to lactate ($E^{\circ\prime}_{\text{pyruvate/lactate}} = -0.185\ \text{V}$).

$\Delta E^{\circ\prime} = -0.185 - (-0.320) = +0.135\ \text{V}$

$$\Delta G^{\circ\prime} = -2(96.485)(0.135) \approx -26.1\ \text{kJ/mol}$$

The reaction is favorable under standard conditions in the direction of lactate formation.

**Example 2: Carriers from lauric acid (C12)**

Five β-oxidation cycles yield 5 FADH₂ + 5 NADH + 6 acetyl-CoA. The 6 acetyl-CoA through the TCA cycle add 18 NADH + 6 FADH₂ + 6 GTP. Totals: 23 NADH, 11 FADH₂, 6 GTP. Using 2.5 and 1.5 ATP per carrier: $23(2.5) + 11(1.5) + 6 = 80$, minus 2 for activation gives approximately **78 ATP**.

**Example 3: Why does FADH₂ yield less ATP than NADH?**

NADH donates electrons at Complex I, which pumps protons, and the electrons then pass through Complexes III and IV. FAD-linked enzymes (such as Complex II) deliver electrons directly to ubiquinone, bypassing Complex I's proton pumping. Fewer protons are pumped per electron pair (about 6 versus 10), so less ATP is made.

**Conclusion**

NAD and FAD translate the chemical energy of fuel oxidation into reducing equivalents that the respiratory chain converts into a proton gradient and ATP. NAD acts as a diffusible hydride carrier at a strongly negative potential and links dehydrogenases throughout the cell, while FAD acts as a tunable, enzyme-bound one- or two-electron carrier that bridges substrates and the quinone pool. Their redox potentials, ratios, and entry points into the ETC determine the energetic yield of different fuels, and their biosynthesis, regeneration, and consumption tie bioenergetics to nutrition, signaling, and disease.

**Related Topics**

- Mitochondrial electron transport chain complexes and the Q cycle
- Chemiosmotic theory and ATP synthase structure and mechanism
- Substrate-level versus oxidative phosphorylation
- The TCA cycle and its regulation by $\text{NADH}/\text{NAD}^+$
- Fatty acid β-oxidation and the electron-transfer flavoprotein system
- Pentose phosphate pathway and NADPH-dependent antioxidant systems
- Sirtuins, PARPs, and NAD⁺ metabolism in aging
- Reactive oxygen species production by flavoenzymes and Complex I
- Fermentation pathways and the Warburg effect
- Photosynthetic electron transport and ferredoxin–NADP⁺ reductase
- Free energy, equilibrium constants, and coupled reactions in biochemistry