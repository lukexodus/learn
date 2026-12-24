## Citric Acid Cycle


### Overview

The citric acid cycle (also called the Krebs cycle or tricarboxylic acid (TCA) cycle) is a closed, eight-reaction enzymatic pathway that completes the oxidation of acetyl groups derived from carbohydrates, fats, and amino acids. Each turn consumes one two-carbon acetyl unit (delivered as acetyl-CoA), releases two molecules of $CO_2$, and captures the released energy as three $NADH$, one $FADH_2$, and one GTP or ATP (by substrate-level phosphorylation). The four-carbon acceptor, oxaloacetate, is regenerated at the end of every turn.

- **Location (eukaryotes):** mitochondrial matrix. Succinate dehydrogenase is the exception, because it is embedded in the inner mitochondrial membrane (as Complex II of the respiratory chain).
- **Location (prokaryotes):** cytoplasm, with succinate dehydrogenase in the plasma membrane.
- **Oxygen requirement:** none of the eight reactions uses $O_2$ directly. The cycle depends on oxygen indirectly, because the respiratory chain must reoxidize $NADH$ and $FADH_2$ to supply $NAD^+$ and $FAD$.
- **Dual role (amphibolic):** the cycle is both catabolic (oxidizing fuel) and anabolic (supplying precursors for amino acids, heme, glucose, and fatty acids).
- **Discovery:** proposed by Hans Krebs and William Johnson in 1937.

**Net reaction (per acetyl-CoA):**

$$\text{Acetyl-CoA} + 3\,NAD^+ + FAD + GDP + P_i + 2\,H_2O \rightarrow 2\,CO_2 + 3\,NADH + FADH_2 + GTP + 3\,H^+ + CoA\text{-}SH$$

### Prerequisite Concepts (Refreshers)

- **Acetyl-CoA:** a two-carbon acetyl group joined to coenzyme A by a high-energy thioester bond. It is produced from pyruvate by the pyruvate dehydrogenase complex, from fatty acids by β-oxidation, and from some amino acids. Its hydrolysis has a $\Delta G^{\circ\prime}$ of about $-31.4\ kJ/mol$.
- **Pyruvate oxidation:** the oxidative decarboxylation of pyruvate to acetyl-CoA, $CO_2$, and $NADH$ in the mitochondrial matrix. It is the link between glycolysis and this cycle.
- **NAD⁺/NADH and FAD/FADH₂:** soluble ($NAD^+$) and protein-bound ($FAD$) electron carriers. $NAD^+$ accepts a hydride ion ($H^-$). $FAD$ accepts two electrons and two protons.
- **Substrate-level phosphorylation:** direct transfer of a phosphoryl group from a high-energy substrate to ADP or GDP, without a proton gradient.
- **Oxidative phosphorylation:** ATP synthesis driven by the proton gradient that the electron transport chain builds as it reoxidizes $NADH$ and $FADH_2$.
- **Anaplerotic and cataplerotic reactions:** anaplerotic reactions replenish cycle intermediates, and cataplerotic reactions remove intermediates for biosynthesis.
- **Free energy relationship:** $\Delta G = \Delta G^{\circ\prime} + RT\ln Q$, where $Q$ is the mass-action ratio. Reactions with large negative $\Delta G$ in cells are effectively irreversible.

### Cycle Diagram (Raw SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 720" width="720" height="720" font-family="Arial, Helvetica, sans-serif">
<rect width="720" height="720" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a202c">Citric Acid Cycle (svg_diagram)</text>
<rect x="270" y="50" width="180" height="34" rx="6" fill="#fdf2e3" stroke="#c05621" />
<text x="360" y="72" text-anchor="middle" font-size="13" fill="#1a202c">Acetyl-CoA (C2)</text>
<line x1="360" y1="84" x2="360" y2="108" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<rect x="270" y="110" width="180" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="360" y="132" text-anchor="middle" font-size="13" fill="#1a202c">Citrate (C6)</text>
<rect x="500" y="190" width="180" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="590" y="212" text-anchor="middle" font-size="13" fill="#1a202c">Isocitrate (C6)</text>
<rect x="500" y="300" width="180" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="590" y="322" text-anchor="middle" font-size="13" fill="#1a202c">α-Ketoglutarate (C5)</text>
<rect x="500" y="410" width="180" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="590" y="432" text-anchor="middle" font-size="13" fill="#1a202c">Succinyl-CoA (C4)</text>
<rect x="360" y="520" width="180" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="450" y="542" text-anchor="middle" font-size="13" fill="#1a202c">Succinate (C4)</text>
<rect x="40" y="520" width="180" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="130" y="542" text-anchor="middle" font-size="13" fill="#1a202c">Fumarate (C4)</text>
<rect x="40" y="410" width="180" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="130" y="432" text-anchor="middle" font-size="13" fill="#1a202c">L-Malate (C4)</text>
<rect x="40" y="300" width="180" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="130" y="322" text-anchor="middle" font-size="13" fill="#1a202c">Oxaloacetate (C4)</text>
<path d="M450,127 L590,127 L590,188" fill="none" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<line x1="590" y1="224" x2="590" y2="298" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<line x1="590" y1="334" x2="590" y2="408" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<path d="M590,444 L590,537 L542,537" fill="none" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<line x1="360" y1="537" x2="222" y2="537" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<line x1="130" y1="520" x2="130" y2="446" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<line x1="130" y1="410" x2="130" y2="336" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<path d="M130,300 L130,127 L268,127" fill="none" stroke="#4a5568" stroke-width="1.5" marker-end="url(#ca)" />
<text x="500" y="118" font-size="11" fill="#1a202c">2. Aconitase</text>
<text x="600" y="262" font-size="11" fill="#1a202c">3. Isocitrate DH</text>
<text x="600" y="276" font-size="11" fill="#6b46c1">NAD⁺ → NADH</text>
<text x="600" y="290" font-size="11" fill="#c05621">CO₂ out</text>
<text x="600" y="372" font-size="11" fill="#1a202c">4. α-KG DH complex</text>
<text x="600" y="386" font-size="11" fill="#6b46c1">NAD⁺ → NADH</text>
<text x="600" y="400" font-size="11" fill="#c05621">CO₂ out</text>
<text x="600" y="486" font-size="11" fill="#1a202c">5. Succinyl-CoA synthetase</text>
<text x="600" y="500" font-size="11" fill="#2f855a">GDP + Pi → GTP</text>
<text x="290" y="574" font-size="11" fill="#1a202c">6. Succinate DH</text>
<text x="290" y="588" font-size="11" fill="#6b46c1">FAD → FADH₂</text>
<text x="20" y="478" font-size="11" fill="#1a202c">7. Fumarase</text>
<text x="20" y="364" font-size="11" fill="#1a202c">8. Malate DH</text>
<text x="20" y="378" font-size="11" fill="#6b46c1">NAD⁺ → NADH</text>
<text x="140" y="108" font-size="11" fill="#1a202c">1. Citrate synthase</text>
</svg>

### Step-by-Step Reactions

#### Step 1: Acetyl-CoA + Oxaloacetate → Citrate (Citrate Synthase)

- **Reaction:** aldol (Claisen-type) condensation; acetyl-CoA's methyl carbon attacks the carbonyl carbon of oxaloacetate, forming citryl-CoA, which is then hydrolyzed to citrate and CoA-SH.
- **Mechanism:** oxaloacetate binds first and induces a conformational change that creates the acetyl-CoA binding site (ordered binding). Active-site histidine and aspartate residues act as general acid–base catalysts through an enol(ate) intermediate. This induced fit prevents wasteful hydrolysis of acetyl-CoA.
- **Thermodynamics:** $\Delta G^{\circ\prime} \approx -32.2\ kJ/mol$. The hydrolysis of the thioester drives the condensation. The reaction is highly exergonic and effectively irreversible.
- **Regulation:** a key control point (see Regulation).

#### Step 2: Citrate ⇌ Isocitrate (Aconitase)

- **Reaction:** isomerization by dehydration followed by rehydration through the enzyme-bound intermediate **cis-aconitate**. A tertiary alcohol (citrate) becomes a secondary alcohol (isocitrate) that can be oxidized in step 3.
- **Cofactor:** an iron–sulfur cluster ([4Fe–4S]) coordinates the substrate directly (the cluster acts as a Lewis acid, not as an electron carrier).
- **Stereochemistry:** although citrate is symmetric, aconitase distinguishes its two $-CH_2COO^-$ arms (a prochiral center), so only one arm is acted upon.
- **Thermodynamics:** $\Delta G^{\circ\prime} \approx +13.3\ kJ/mol$, but the reaction is pulled forward by the rapid consumption of isocitrate. Near equilibrium in cells.
- **Inhibitor:** fluoroacetate is converted to fluorocitrate, which inhibits aconitase (see Clinical and Toxicological Relevance).

#### Step 3: Isocitrate → α-Ketoglutarate + CO₂ (Isocitrate Dehydrogenase)

- **Reaction:** oxidative decarboxylation in two chemical stages: oxidation of the secondary alcohol to the ketone **oxalosuccinate** (with hydride transfer to $NAD^+$), then decarboxylation (loss of the β-carboxyl as $CO_2$) assisted by a bound $Mn^{2+}$ or $Mg^{2+}$ ion.
- **Isoforms:** the mitochondrial NAD-dependent IDH3 (an α₂βγ heterotetramer) drives the cycle. NADP-dependent IDH1 (cytosol and peroxisomes) and IDH2 (mitochondria) mainly generate NADPH.
- **Thermodynamics:** $\Delta G^{\circ\prime} \approx -20.9\ kJ/mol$. Effectively irreversible and a major regulatory step.
- **Carbon fate:** this is the first of two $CO_2$ releases. The carbon lost comes from the oxaloacetate-derived portion of citrate, not from the incoming acetyl group.

#### Step 4: α-Ketoglutarate → Succinyl-CoA + CO₂ (α-Ketoglutarate Dehydrogenase Complex)

- **Reaction:** oxidative decarboxylation of a 2-oxoacid (α-keto acid) to a thioester, producing $NADH$ and succinyl-CoA.
- **Enzyme:** a multienzyme complex homologous to the pyruvate dehydrogenase complex. It has its own E1 (*OGDH*), E2 (*DLST*), and shares the E3 subunit (dihydrolipoyl dehydrogenase, *DLD*) with the pyruvate dehydrogenase complex.
- **Cofactors:** thiamine pyrophosphate (TPP), lipoamide, CoA, FAD, and $NAD^+$ (the same five as the pyruvate dehydrogenase complex).
- **Thermodynamics:** $\Delta G^{\circ\prime} \approx -33.5\ kJ/mol$. Effectively irreversible.
- **Carbon fate:** this is the second $CO_2$ release. Together with step 3, two carbons leave as $CO_2$ per turn, equal in number to the two carbons that entered as acetyl-CoA. They are not the same atoms (see Worked Example 1).
- **Difference from pyruvate dehydrogenase complex:** the α-ketoglutarate dehydrogenase complex is not regulated by phosphorylation.

#### Step 5: Succinyl-CoA + GDP + Pᵢ ⇌ Succinate + GTP + CoA-SH (Succinyl-CoA Synthetase)

- **Reaction:** the thioester energy of succinyl-CoA is used for **substrate-level phosphorylation**.
- **Mechanism:** a phosphoenzyme intermediate. Inorganic phosphate displaces CoA to form succinyl phosphate, the phosphoryl group is transferred to an active-site histidine (phosphohistidine), and it is then passed to GDP (or ADP).
- **Isoforms:** the GDP-specific form (SUCLG2) is found in tissues such as liver and kidney (anabolic), and the ADP-specific form (SUCLA2) is found in tissues such as brain and skeletal muscle (catabolic). Both share the α subunit SUCLG1. Nucleoside diphosphate kinase interconverts GTP and ATP: $GTP + ADP \rightleftharpoons GDP + ATP$.
- **Thermodynamics:** $\Delta G^{\circ\prime} \approx -2.9\ kJ/mol$. Near equilibrium and freely reversible.
- **Significance:** the only step of the cycle that directly produces a nucleoside triphosphate.

#### Step 6: Succinate → Fumarate (Succinate Dehydrogenase)

- **Reaction:** stereospecific dehydrogenation across the C2–C3 bond, giving **trans** (E) fumarate.
- **Enzyme:** succinate dehydrogenase (SDH, Complex II) is a membrane-bound flavoprotein with four subunits (SDHA, SDHB, SDHC, SDHD). It carries covalently bound FAD, three iron–sulfur clusters, and a ubiquinone-binding site.
- **Electron flow:** electrons pass from succinate to FAD, through the Fe–S clusters, to ubiquinone (Q), which becomes ubiquinol ($QH_2$). $FADH_2$ does not leave the enzyme.
- **Thermodynamics:** $\Delta G^{\circ\prime} \approx 0\ kJ/mol$. Near equilibrium.
- **Inhibitors:** malonate (a competitive inhibitor, structural analog of succinate) and, at the Q site, carboxin and related compounds.

#### Step 7: Fumarate ⇌ L-Malate (Fumarase)

- **Reaction:** stereospecific hydration of the double bond, adding $H_2O$ across C2–C3 to form only the L-isomer of malate.
- **Mechanism:** [Inference] the generally accepted mechanism involves a carbanion intermediate (E1cB-like) with general acid–base catalysis. The details are debated.
- **Thermodynamics:** $\Delta G^{\circ\prime} \approx -3.8\ kJ/mol$. Near equilibrium.
- **Note:** mitochondrial and cytosolic fumarase are encoded by one gene (*FH*). Mutations in *FH* cause hereditary leiomyomatosis and renal cell cancer.

#### Step 8: L-Malate + NAD⁺ ⇌ Oxaloacetate + NADH + H⁺ (Malate Dehydrogenase)

- **Reaction:** oxidation of the secondary alcohol to a ketone with hydride transfer to $NAD^+$.
- **Thermodynamics:** $\Delta G^{\circ\prime} \approx +29.7\ kJ/mol$, which is strongly endergonic under standard conditions. In the matrix, the reaction proceeds forward because the next reaction (citrate synthase) keeps oxaloacetate concentration extremely low (on the order of micromolar or less) and removes it as it forms.
- **Significance:** regenerates oxaloacetate and closes the cycle.

### Reaction Summary Table

Free-energy values are approximate textbook values and vary with source, temperature, pH, and metabolite concentrations. Cellular $\Delta G$ values are estimates.

| # | Enzyme | Reaction type | $\Delta G^{\circ\prime}$ (kJ/mol) | Cellular behavior | Products per turn |
| --- | --- | --- | --- | --- | --- |
| 1 | Citrate synthase | Condensation | −32.2 | Irreversible (regulated) | Citrate, CoA |
| 2 | Aconitase | Isomerization | +13.3 | Near-equilibrium | Isocitrate |
| 3 | Isocitrate dehydrogenase (NAD) | Oxidative decarboxylation | −20.9 | Irreversible (regulated) | $NADH$, $CO_2$ |
| 4 | α-Ketoglutarate dehydrogenase complex | Oxidative decarboxylation | −33.5 | Irreversible (regulated) | $NADH$, $CO_2$, succinyl-CoA |
| 5 | Succinyl-CoA synthetase | Substrate-level phosphorylation | −2.9 | Near-equilibrium | GTP (or ATP) |
| 6 | Succinate dehydrogenase | Oxidation | ≈ 0 | Near-equilibrium | $FADH_2$ (as $QH_2$) |
| 7 | Fumarase | Hydration | −3.8 | Near-equilibrium | L-Malate |
| 8 | Malate dehydrogenase | Oxidation | +29.7 | Pulled forward | $NADH$ |

**Key Points**

- Three reactions (steps 1, 3, 4) operate far from equilibrium and carry the regulatory control.
- Step 8 is strongly unfavorable under standard conditions, which illustrates why $\Delta G^{\circ\prime}$ alone cannot predict direction in cells.
- Two of the three oxidations that produce $NADH$ also release $CO_2$, and only succinate dehydrogenase links directly to the quinone pool.

### Mechanistic Grouping of the Reactions

| Group | Steps | Function |
| --- | --- | --- |
| Condensation | 1 | Joins the acetyl group to the four-carbon acceptor |
| Isomerization | 2 | Repositions the hydroxyl group for oxidation |
| Oxidative decarboxylations | 3, 4 | Release two $CO_2$ and capture $NADH$ |
| Substrate-level phosphorylation | 5 | Conserves thioester energy as GTP/ATP |
| Regeneration of oxaloacetate | 6, 7, 8 | Oxidation, hydration, oxidation of a four-carbon chain; captures $FADH_2$ and $NADH$ |

The final three reactions follow a pattern also used in fatty acid β-oxidation (dehydrogenation, hydration, dehydrogenation to a carbonyl), which reflects a shared chemical logic for oxidizing a $-CH_2-CH_2-$ unit.

### Cycle Flow Diagram

```mermaid
flowchart TD
    AcCoA["Acetyl-CoA (C2)"] --> CS["1. Citrate synthase"]
    OAA["Oxaloacetate (C4)"] --> CS
    CS --> Cit["Citrate (C6)"]
    Cit --> Acon["2. Aconitase"]
    Acon --> Iso["Isocitrate (C6)"]
    Iso --> IDH["3. Isocitrate dehydrogenase"]
    IDH -->|"NADH, CO2"| AKG["alpha-Ketoglutarate (C5)"]
    AKG --> OGDH["4. alpha-KG dehydrogenase complex"]
    OGDH -->|"NADH, CO2"| SucCoA["Succinyl-CoA (C4)"]
    SucCoA --> SCS["5. Succinyl-CoA synthetase"]
    SCS -->|"GTP or ATP"| Suc["Succinate (C4)"]
    Suc --> SDH["6. Succinate dehydrogenase"]
    SDH -->|"FADH2 to ubiquinone"| Fum["Fumarate (C4)"]
    Fum --> FH["7. Fumarase"]
    FH --> Mal["L-Malate (C4)"]
    Mal --> MDH["8. Malate dehydrogenase"]
    MDH -->|"NADH"| OAA
```

### Stoichiometry and Energetics

#### Yield per turn of the cycle (per acetyl-CoA)

| Product | Count | Approx. ATP equivalents |
| --- | --- | --- |
| $NADH$ | 3 | 3 × 2.5 = 7.5 |
| $FADH_2$ (as $QH_2$) | 1 | 1 × 1.5 = 1.5 |
| GTP or ATP | 1 | 1 |
| **Total** |  | **≈ 10** |

#### Yield per glucose

One glucose yields two acetyl-CoA, so the cycle turns twice:

| Source | Cycle yield per glucose |
| --- | --- |
| $NADH$ | 6 |
| $FADH_2$ | 2 |
| GTP/ATP | 2 |
| $CO_2$ | 4 (plus 2 from pyruvate oxidation) |
| ATP equivalents | ≈ 20 (cycle only) |

Complete oxidation of one glucose is estimated at about 30–32 ATP. The P/O ratios (about 2.5 for $NADH$ and 1.5 for $FADH_2$) are consensus estimates and vary with proton leak and the shuttle used for cytosolic $NADH$, so the totals are best treated as approximate.

#### Why the cycle needs oxygen indirectly

The cycle itself produces no net ATP from oxygen, but it generates reduced carriers faster than the cell can store them. Without oxygen:

1. The electron transport chain stops reoxidizing $NADH$.
2. The matrix $NADH/NAD^+$ ratio rises.
3. Isocitrate dehydrogenase, α-ketoglutarate dehydrogenase, and malate dehydrogenase are inhibited (the first two by product inhibition by $NADH$, the third by thermodynamics).
4. The cycle slows or stops.

### Worked Examples

**Example 1: Where do the released CO₂ carbons come from?**

Label the acetyl group of acetyl-CoA with $^{14}C$ at the carboxyl-derived carbon (C-1 of acetate) and follow it through one and two turns.

- **Turn 1:** the labeled acetyl carbons enter citrate and end up in the methyl-derived and carboxyl-derived positions of citrate. Isocitrate dehydrogenase and α-ketoglutarate dehydrogenase remove carbons that originate from oxaloacetate, not from the incoming acetyl group. No labeled $CO_2$ is released during the first turn.
- **After turn 1:** succinate is a symmetric molecule, and succinate dehydrogenase and fumarase treat its two ends equivalently. The label is therefore scrambled across both halves of the four-carbon molecule. Oxaloacetate regenerated at the end of turn 1 carries half of the label at C-1 and half at C-4 (the carboxyl positions) for the carboxyl-derived tracer.
- **Turn 2:** half of the label (the portion at the position lost at the decarboxylation steps) is released as $^{14}CO_2$, and the remainder continues to circulate.

**Result:** the acetyl carbons that enter in one turn are not the carbons lost as $CO_2$ in the same turn. Complete conversion of one specific acetyl carbon to $CO_2$ takes multiple turns. This is a classic result used to confirm the cycle's carbon rearrangement and the symmetry of succinate.

**Example 2: Net carbon balance**

Input per turn: 2 carbons (acetyl). Output per turn: 2 carbons (as 2 $CO_2$). Therefore the cycle itself does not produce net carbon gain, and oxaloacetate is regenerated rather than consumed.

| Compound | C atoms | Role |
| --- | --- | --- |
| Acetyl-CoA | 2 | Enters |
| Oxaloacetate | 4 | Acceptor, regenerated |
| Citrate | 6 | Intermediate |
| α-Ketoglutarate | 5 | Intermediate (one carbon lost) |
| Succinyl-CoA | 4 | Intermediate (second carbon lost) |

Consequence: fatty acids that yield only acetyl-CoA cannot be converted to net glucose in animals, because the two carbons of acetyl-CoA entering the cycle are lost as $CO_2$ before reaching oxaloacetate in a net-productive form (see Common Misconceptions).

**Example 3: Calculating cycle ATP yield with an adjustable P/O ratio**

```python
def tca_atp(p_o_nadh=2.5, p_o_fadh2=1.5, turns=1):
    nadh = 3 * turns
    fadh2 = 1 * turns
    gtp = 1 * turns
    return nadh * p_o_nadh + fadh2 * p_o_fadh2 + gtp

for nadh_ratio, fadh2_ratio, label in [(2.5, 1.5, "Modern consensus"),
                                       (3.0, 2.0, "Older textbook values")]:
    per_turn = tca_atp(nadh_ratio, fadh2_ratio, turns=1)
    per_glucose = tca_atp(nadh_ratio, fadh2_ratio, turns=2)
    print(f"{label}: per turn = {per_turn:.1f}, per glucose = {per_glucose:.1f}")
```

**Output**



```
Modern consensus: per turn = 10.0, per glucose = 20.0
Older textbook values: per turn = 12.0, per glucose = 24.0
```

**Conclusion:** the answer depends on the assumed P/O ratios. The modern consensus values (about 10 ATP per turn) are the ones used in most current courses.

**Example 4: Equilibrium of malate dehydrogenase in the matrix**

At 310 K, $RT \approx 2.577\ kJ/mol$. With $\Delta G^{\circ\prime} = +29.7\ kJ/mol$, the standard equilibrium constant is:

$$K'_{eq} = e^{-29.7/2.577} \approx e^{-11.5} \approx 1\times10^{-5}$$

For the reaction to run forward, the mass-action ratio $Q = \dfrac{[OAA][NADH]}{[Malate][NAD^+]}$ must be much lower than $K'_{eq}$. This is possible if $[OAA]$ is very low. For example, with a hypothetical $NADH/NAD^+$ ratio of 0.1 and $[Malate]=0.2\ mM$:

$$[OAA] < \frac{K'_{eq}\,[Malate]}{[NADH]/[NAD^+]} = \frac{(1\times10^{-5})(2\times10^{-4})}{0.1} = 2\times10^{-8}\ M$$

**Conclusion:** the oxaloacetate concentration must stay in the low-nanomolar to micromolar range, so rapid citrate synthase consumption is what makes the final step work. These numbers are illustrative; measured matrix concentrations are variable and difficult to determine.

**Example 5: Spectrophotometric assay of isocitrate dehydrogenase**

$NADH$ (and $NADPH$) absorb at 340 nm ($\varepsilon = 6.22\ mM^{-1}cm^{-1}$), while the oxidized forms do not. For an NAD-dependent assay of a mitochondrial extract (1 mL, 1 cm path length) with $\Delta A_{340} = +0.124\ /min$:

$$\text{rate} = \frac{0.124}{6.22} = 0.0199\ mM/min \approx 19.9\ \mu M/min$$

In 1 mL this is about 19.9 nmol/min, or 0.0199 U. With 0.1 mg of protein, specific activity is about 0.2 U/mg.

### Regulation

The cycle is regulated at three levels: substrate availability, product inhibition and allosteric effectors, and covalent or transcriptional control.

#### Substrate availability

- **Acetyl-CoA** supply (from pyruvate dehydrogenase complex and β-oxidation) and **oxaloacetate** supply determine citrate synthase flux.
- Oxaloacetate is usually present at concentrations below its $K_m$ for citrate synthase, so its availability is rate-limiting in many tissues. [Inference] Exact limiting factors vary by tissue and metabolic state.

#### Allosteric and product control of the three regulated steps

| Enzyme | Inhibitors | Activators | Notes |
| --- | --- | --- | --- |
| Citrate synthase | Citrate (competitive with oxaloacetate), succinyl-CoA (competitive with acetyl-CoA), $NADH$, ATP |  | Product and feedback inhibition |
| Isocitrate dehydrogenase (IDH3) | $NADH$, ATP | ADP (allosteric), $Ca^{2+}$ | Isocitrate also acts as a positive homotropic effector; main rate-limiting step in many tissues |
| α-Ketoglutarate dehydrogenase complex | Succinyl-CoA, $NADH$, ATP (via energy charge) | $Ca^{2+}$ | Not controlled by phosphorylation; sensitive to reactive oxygen species |

#### Regulation by calcium, energy state, and redox

- **Calcium:** in muscle and other excitable tissues, $Ca^{2+}$ entering the matrix stimulates pyruvate dehydrogenase phosphatase, isocitrate dehydrogenase, and α-ketoglutarate dehydrogenase. This coordinates oxidative metabolism with contraction (hormone-stimulated $Ca^{2+}$ signals also act in liver).
- **Energy charge:** high ATP/ADP and high $NADH/NAD^+$ slow the dehydrogenases. High ADP and low $NADH$ speed them up.
- **Oxidative stress:** aconitase and α-ketoglutarate dehydrogenase are sensitive to reactive oxygen species. Aconitase's iron–sulfur cluster can be inactivated by superoxide, so the enzyme acts as a redox sensor.
- **Lysine acylation:** acetylation, succinylation, and related modifications by sirtuins (for example, SIRT3, a mitochondrial deacetylase) modify the activity of many cycle enzymes. [Inference] The physiological significance of each individual modification is still under study.

```mermaid
flowchart LR
    NADH["High NADH/NAD+"] -.->|"inhibits"| CS["Citrate synthase"]
    NADH -.->|"inhibits"| IDH["Isocitrate dehydrogenase"]
    NADH -.->|"inhibits"| OGDH["alpha-KG dehydrogenase"]
    ATP["High ATP"] -.->|"inhibits"| CS
    ATP -.->|"inhibits"| IDH
    SucCoA["Succinyl-CoA"] -.->|"inhibits"| CS
    SucCoA -.->|"inhibits"| OGDH
    Citrate["Citrate"] -.->|"inhibits"| CS
    ADP["ADP"] -->|"activates"| IDH
    Ca["Ca2+"] -->|"activates"| IDH
    Ca -->|"activates"| OGDH
```

### Amphibolic Role: Cataplerosis and Anaplerosis

Intermediates leave the cycle to serve biosynthesis (cataplerosis), so they must be replaced (anaplerosis) or the cycle would stall.

#### Biosynthetic exits (cataplerosis)

| Intermediate | Product(s) |
| --- | --- |
| Citrate | Exported to cytosol for fatty acid, sterol synthesis (cleaved by ATP-citrate lyase to acetyl-CoA and oxaloacetate) |
| α-Ketoglutarate | Glutamate (by transamination or glutamate dehydrogenase), then glutamine, proline, arginine |
| Succinyl-CoA | Porphyrins and heme (with glycine, via ALA synthase) |
| Oxaloacetate | Aspartate (by transamination), then asparagine, nucleotides (pyrimidines, purines via aspartate), and glucose (gluconeogenesis via PEP carboxykinase) |
| Malate | Exported to the cytosol (malate-aspartate shuttle); converted to pyruvate by malic enzyme, generating $NADPH$ |

#### Anaplerotic reactions

| Reaction | Enzyme | Notes |
| --- | --- | --- |
| Pyruvate + $HCO_3^-$ + ATP → Oxaloacetate + ADP + $P_i$ | Pyruvate carboxylase | Mitochondrial, requires biotin; activated by acetyl-CoA, so abundant acetyl-CoA signals the need for more oxaloacetate |
| PEP + $CO_2$ + GDP → Oxaloacetate + GTP | PEP carboxykinase (reversible direction) | Tissue and organism dependent |
| Pyruvate + $CO_2$ + NADPH → Malate | Malic enzyme | Reversible |
| Glutamate → α-Ketoglutarate | Glutamate dehydrogenase, transaminases | Important for glutaminolysis in proliferating cells |
| Propionyl-CoA → Succinyl-CoA | Propionyl-CoA carboxylase, methylmalonyl-CoA mutase | From odd-chain fatty acids, valine, isoleucine, methionine, threonine (mutase requires vitamin B12) |
| Amino acid catabolism | Various | Gives acetyl-CoA, fumarate, succinyl-CoA, α-ketoglutarate, or oxaloacetate |

**Key Points**

- Even-chain fatty acids give only acetyl-CoA, which cannot replenish cycle intermediates in net terms. Anaplerosis from pyruvate carboxylase, amino acids, and odd-chain fatty acids fills this gap.
- "Fats burn in the flame of carbohydrates" is a traditional phrase that summarizes this dependence on oxaloacetate supply. It is a simplification.

### Compartmentation and Transport

The mitochondrial matrix holds the cycle enzymes, so substrates and products need transporters in the inner mitochondrial membrane.

| Transporter | Function |
| --- | --- |
| Mitochondrial pyruvate carrier (MPC) | Imports pyruvate |
| Dicarboxylate carrier (SLC25A10) | Exchanges malate or succinate for phosphate |
| Citrate carrier (SLC25A1) | Exports citrate in exchange for malate |
| α-Ketoglutarate/malate carrier (SLC25A11) | Part of the malate–aspartate shuttle |
| Aspartate–glutamate carrier (SLC25A12/13) | Part of the malate–aspartate shuttle |
| Adenine nucleotide translocase (ANT) | Exchanges matrix ATP for cytosolic ADP |

Citrate export links the cycle to cytosolic lipid synthesis, and the malate–aspartate shuttle links the cycle to the cytosolic $NADH$ pool from glycolysis.

### Variants and Evolution

| Variant | Organisms | Key features |
| --- | --- | --- |
| Canonical oxidative cycle | Aerobic eukaryotes and many bacteria | Described above |
| Glyoxylate cycle | Plants (glyoxysomes), many bacteria, fungi, nematodes | Isocitrate lyase and malate synthase bypass the two decarboxylation steps, allowing net conversion of acetyl-CoA to four-carbon compounds and therefore to carbohydrate |
| Reductive (reverse) TCA cycle | Some anaerobic and microaerophilic bacteria and archaea | Runs in the carbon-fixing direction using ATP citrate lyase or citryl-CoA synthetase, plus reduced ferredoxin-dependent enzymes |
| Branched or incomplete cycles | Many anaerobic and facultative bacteria | Lack α-ketoglutarate dehydrogenase; operate as two branches (oxidative and reductive) mainly for biosynthesis |
| GABA shunt | Brain, bacteria, plants | Bypasses α-ketoglutarate dehydrogenase and succinyl-CoA synthetase through glutamate, GABA, and succinic semialdehyde |

[Inference] The reductive TCA cycle's occurrence in deep-branching lineages suggests that an ancestral form of the pathway may predate oxygen-dependent metabolism, but this interpretation is debated.

### Clinical and Toxicological Relevance

- **Fumarate hydratase deficiency (*FH* mutations):** the heterozygous state predisposes to hereditary leiomyomatosis and renal cell cancer (HLRCC), and the homozygous state causes severe neurological disease. Accumulated fumarate acts as an "oncometabolite."
- **Succinate dehydrogenase mutations (*SDHx*):** associated with hereditary paragangliomas and pheochromocytomas, and gastrointestinal stromal tumors. Accumulated succinate inhibits α-ketoglutarate-dependent dioxygenases, including prolyl hydroxylases that regulate HIF.
- **IDH1 and IDH2 mutations:** gain-of-function mutations in gliomas and acute myeloid leukemia that convert α-ketoglutarate to the oncometabolite **2-hydroxyglutarate (2-HG)**. Mutant IDH inhibitors (such as ivosidenib and enasidenib) are used clinically.
- **Fluoroacetate poisoning:** fluoroacetate is converted to fluoroacetyl-CoA, then to fluorocitrate by citrate synthase ("lethal synthesis"). Fluorocitrate inhibits aconitase, which causes citrate accumulation and energy failure. It is found in some plants and in rodenticides (for example, sodium fluoroacetate).
- **Arsenite (As³⁺) toxicity:** binds the thiol groups of dihydrolipoamide and thereby inhibits the α-ketoglutarate dehydrogenase complex (and the pyruvate dehydrogenase complex).
- **Thiamine deficiency:** impairs TPP-dependent α-ketoglutarate dehydrogenase (and pyruvate dehydrogenase), causing lactic acidosis and associated with beriberi and Wernicke–Korsakoff syndrome.
- **Malonate:** a competitive inhibitor of succinate dehydrogenase, historically important in the experiments that helped establish the cycle.
- **Neurodegenerative disease:** reduced α-ketoglutarate dehydrogenase activity is reported in Alzheimer's disease brain. [Inference] Whether this is a cause or consequence of disease is not established.
- **Mitochondrial disease:** defects in cycle enzymes (such as *DLD*, *SUCLA2*, *SUCLG1*, *OGDH*) cause multisystem disorders, often with lactic acidosis.
- **Immunometabolism:** in activated macrophages, aconitase-related decarboxylation of cis-aconitate by IRG1 produces itaconate, which inhibits succinate dehydrogenase and has anti-inflammatory and antimicrobial effects. Succinate accumulation also acts as an inflammatory signal.

**Key Points**

- Several intermediates (fumarate, succinate, 2-hydroxyglutarate) act as oncometabolites by inhibiting α-ketoglutarate-dependent dioxygenases, which links metabolism to epigenetic and hypoxia-response regulation.
- Many cycle disorders affect tissues with high oxidative demand, such as brain, heart, and muscle.

### Experimental Approaches

- **Classical inhibitors:** malonate (succinate dehydrogenase), fluoroacetate (aconitase, via fluorocitrate), and arsenite (dehydrogenase complexes) were used to dissect the cycle in tissue preparations.
- **Spectrophotometric enzyme assays:** monitor $NADH$ or $NADPH$ at 340 nm, or couple reactions to a chromogenic reporter.
- **Oxygen consumption:** polarography or extracellular flux analysis in isolated mitochondria or cells, using substrates such as pyruvate plus malate, glutamate plus malate, or succinate (with rotenone) to test different entry points.
- **Stable isotope tracing:** [U-¹³C]glucose or [U-¹³C]glutamine followed by LC-MS or GC-MS of cycle intermediates. Mass isotopologue patterns separate pyruvate dehydrogenase flux from pyruvate carboxylase flux and oxidative from reductive glutamine metabolism (for example, M+2 versus M+3 citrate, or M+5 versus M+4 citrate).
- **Metabolomics:** LC-MS or NMR quantification of intermediates, sometimes with compartment-specific extraction or mitochondrial isolation.
- **Genetic and pharmacological perturbation:** CRISPR knockouts, siRNA, and chemical inhibitors of cycle enzymes or transporters.
- **Structural biology:** X-ray crystallography and cryo-EM of citrate synthase, aconitase, and the dehydrogenase complexes.
- **Isolated enzymes:** purified citrate synthase is often used as a mitochondrial content marker in tissue extracts.

### Common Misconceptions

- **"The cycle directly makes most of the ATP."** It makes only one GTP/ATP per turn. Most ATP comes later from oxidative phosphorylation of the $NADH$ and $FADH_2$ it produces.
- **"The cycle uses oxygen."** None of its eight reactions has $O_2$ as a substrate. The dependence is indirect, through reoxidation of $NADH$ and $FADH_2$.
- **"The $CO_2$ released in a turn comes from the acetyl-CoA that just entered."** The carbons lost in one turn come from the oxaloacetate-derived part of the molecule. Acetyl carbons are lost in later turns.
- **"All cycle enzymes are in the matrix."** Succinate dehydrogenase is embedded in the inner mitochondrial membrane.
- **"A positive $\Delta G^{\circ\prime}$ means a reaction cannot proceed."** Malate dehydrogenase has a strongly positive value but runs forward because of low oxaloacetate concentration.
- **"Animals can convert fatty acids to glucose."** The cycle's two decarboxylations remove both acetyl carbons as $CO_2$, and animals lack the glyoxylate cycle enzymes, so there is no net conversion of acetyl-CoA to oxaloacetate.
- **"Each turn yields exactly 12 ATP."** This figure comes from older P/O ratios (3 and 2). Current consensus estimates give about 10.
- **"The cycle is purely catabolic."** It is amphibolic, supplying biosynthetic precursors as well as oxidizing fuel.

### Summary

**Conclusion:** the citric acid cycle oxidizes the acetyl group of acetyl-CoA to two $CO_2$ through eight enzyme-catalyzed reactions in the mitochondrial matrix, regenerating oxaloacetate and capturing energy as three $NADH$, one $FADH_2$, and one GTP/ATP per turn. These reduced carriers supply the electron transport chain, which makes the cycle a central hub of aerobic metabolism. Control at citrate synthase, isocitrate dehydrogenase, and the α-ketoglutarate dehydrogenase complex matches flux to cellular energy demand, while cataplerotic and anaplerotic reactions connect the cycle to amino acid, lipid, heme, and glucose metabolism. Its enzymes and intermediates are also tied to human diseases, including cancers and inherited metabolic disorders.

**Related Topics**

- Pyruvate oxidation and the pyruvate dehydrogenase complex
- Oxidative phosphorylation and the electron transport chain
- Chemiosmosis and ATP synthase
- Fatty acid β-oxidation
- Amino acid catabolism and the urea cycle
- Gluconeogenesis
- Glyoxylate cycle
- Malate–aspartate and glycerol 3-phosphate shuttles
- Oncometabolites and epigenetic regulation
- Mitochondrial structure and transport systems
- Inborn errors of mitochondrial metabolism