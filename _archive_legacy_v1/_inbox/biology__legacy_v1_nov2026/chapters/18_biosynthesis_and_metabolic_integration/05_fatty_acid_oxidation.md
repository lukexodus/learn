## Fatty Acid Oxidation


### Overview

Fatty acid oxidation (FAO) is the catabolic process by which fatty acids are broken down to acetyl-CoA, reduced electron carriers (FADH₂ and NADH), and, in some tissues, ketone bodies. The pathway is a major energy source in the heart, skeletal muscle (especially oxidative type I fibers), liver, and renal cortex. It supplies much of the body's energy during fasting, prolonged exercise, and low-carbohydrate states. Triacylglycerol is the most energy-dense storage form in the body, at about 9 kcal/g versus about 4 kcal/g for carbohydrate and protein. It is stored essentially anhydrous, whereas glycogen is stored with several grams of water per gram.

The dominant pathway is **mitochondrial β-oxidation**. Several auxiliary pathways handle substrates that the mitochondrial machinery cannot process directly: **peroxisomal β-oxidation** for very-long-chain and branched-chain fatty acids, **peroxisomal α-oxidation** for 3-methyl-branched fatty acids such as phytanic acid, and **ω-oxidation** in the endoplasmic reticulum.

**Key Points**

- FAO proceeds in stages: mobilization, activation, transport into mitochondria, repeated β-oxidation cycles, and disposal of the products (acetyl-CoA, FADH₂, NADH).
- Long-chain fatty acids need the carnitine shuttle to enter the mitochondrial matrix. Carnitine palmitoyltransferase 1 (CPT1) is the main regulated, rate-controlling entry step.
- Each β-oxidation cycle shortens the acyl-CoA by two carbons and yields one FADH₂, one NADH, and one acetyl-CoA.
- Unsaturated and odd-chain fatty acids require extra enzymes (isomerase, 2,4-dienoyl-CoA reductase, and the propionyl-CoA to succinyl-CoA pathway).
- Defects in FAO cause a family of inherited metabolic diseases, typically presenting as hypoketotic hypoglycemia, cardiomyopathy, or rhabdomyolysis.

### Pathway Architecture

```mermaid
flowchart TD
    TAG["Adipose triacylglycerol"] -->|"ATGL, HSL, MGL"| FFA["Free fatty acids + glycerol"]
    FFA -->|"Albumin transport; CD36, FATPs"| CYT["Cytosolic fatty acid"]
    CYT -->|"ACSL: ATP + CoA"| ACYL["Fatty acyl-CoA"]
    ACYL -->|"CPT1 (inhibited by malonyl-CoA)"| ACARN["Acylcarnitine"]
    ACARN -->|"CACT, CPT2"| MACYL["Matrix acyl-CoA"]
    MACYL --> BOX["Beta-oxidation spiral"]
    BOX --> ACCOA["Acetyl-CoA"]
    BOX --> RED["FADH2 + NADH"]
    ACCOA --> TCA["TCA cycle"]
    ACCOA --> KET["Ketogenesis (liver)"]
    TCA --> RED
    RED --> ETC["Electron transport chain"]
    ETC --> ATP["ATP"]
```

### Mobilization and Cellular Uptake

#### Lipolysis of Stored Triacylglycerol

In adipocytes, triacylglycerol (TAG) is hydrolyzed sequentially by three lipases:

1. **Adipose triglyceride lipase (ATGL, PNPLA2)** hydrolyzes TAG to diacylglycerol (DAG). Its activity is enhanced by the coactivator CGI-58 (ABHD5).
2. **Hormone-sensitive lipase (HSL, LIPE)** hydrolyzes DAG to monoacylglycerol (MAG).
3. **Monoacylglycerol lipase (MGL)** hydrolyzes MAG to glycerol and the final fatty acid.

During fasting or stress, glucagon and epinephrine raise cAMP and activate protein kinase A (PKA). PKA phosphorylates HSL and the lipid-droplet protein perilipin 1, which enables lipolysis. Insulin suppresses lipolysis by lowering cAMP, so the fed state favors storage.

#### Transport in Blood and Uptake

- Long-chain free fatty acids circulate bound to **serum albumin**.
- Fatty acids from lipoprotein-borne TAG (chylomicrons, VLDL) are liberated by **lipoprotein lipase (LPL)** at the capillary endothelium.
- Cellular uptake uses passive diffusion plus protein-facilitated transport via **CD36 (FAT)**, **fatty acid transport proteins (FATPs, SLC27 family)**, and plasma membrane fatty acid-binding proteins.
- Inside cells, **fatty acid-binding proteins (FABPs)** chaperone fatty acids to the mitochondria and peroxisomes.
- The glycerol released by lipolysis is carried to the liver and kidney, where glycerol kinase phosphorylates it for gluconeogenesis. Adipocytes lack glycerol kinase.

### Activation of Fatty Acids

Before oxidation, fatty acids are converted to their CoA thioesters by **acyl-CoA synthetases (ACS)** in a two-step reaction through an acyl-adenylate intermediate:

$$\text{RCOO}^- + \text{ATP} + \text{CoA-SH} \rightarrow \text{RCO-S-CoA} + \text{AMP} + \text{PP}_i$$

Inorganic pyrophosphatase hydrolyzes PPᵢ to 2 Pᵢ, making the reaction effectively irreversible. Activation therefore consumes two high-energy phosphate bonds (ATP → AMP), equivalent to 2 ATP.

| Synthetase class | Substrate chain length | Typical location |
| --- | --- | --- |
| ACSS (short-chain) | C2–C4 | Cytosol/mitochondria |
| ACSM (medium-chain) | C4–C12 | Mitochondrial matrix |
| ACSL (long-chain) | C12–C20 | Outer mitochondrial membrane, ER, peroxisomal membrane |
| ACSVL/FATP (very-long-chain) | ≥C22 | ER, peroxisomes |

### The Carnitine Shuttle

The inner mitochondrial membrane is impermeable to long-chain acyl-CoA. Fatty acids of roughly C12 or shorter diffuse into the matrix and are activated there. Long-chain acyl groups use the **carnitine shuttle**:

1. **CPT1 (carnitine palmitoyltransferase 1)**, on the outer mitochondrial membrane, transfers the acyl group from CoA to carnitine, forming acylcarnitine and releasing CoA-SH.
2. **CACT (carnitine-acylcarnitine translocase, SLC25A20)** exchanges cytosolic-side acylcarnitine for matrix free carnitine across the inner membrane.
3. **CPT2 (carnitine palmitoyltransferase 2)**, on the matrix face of the inner membrane, regenerates acyl-CoA and free carnitine.

The free carnitine is returned to the cytosolic side by CACT, and the matrix acyl-CoA enters β-oxidation.

CPT1 has three tissue isoforms: **CPT1A** (liver, kidney), **CPT1B** (heart, skeletal muscle, brown fat), and **CPT1C** (brain, with a less defined role). The muscle isoform CPT1B is considerably more sensitive to inhibition by malonyl-CoA than the liver isoform.

Carnitine (β-hydroxy-γ-trimethylaminobutyrate) is obtained from the diet (especially red meat and dairy) and synthesized from lysine and methionine in the liver and kidney. Tissues take it up through the sodium-dependent transporter **OCTN2 (SLC22A5)**.

### Mitochondrial β-Oxidation

β-Oxidation is a cyclic ("spiral") pathway in the matrix. Each turn comprises four reactions that oxidize the β-carbon (C3) of the acyl-CoA and cleave off a two-carbon unit as acetyl-CoA.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img">
<title>Mitochondrial beta-oxidation cycle (svg_diagram)</title>
<rect x="0" y="0" width="760" height="450" fill="#ffffff" stroke="#b0bec5" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">β-Oxidation Cycle (svg_diagram)</text>
<rect x="40" y="75" width="200" height="50" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="140" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Acyl-CoA (Cₙ)</text>
<rect x="520" y="75" width="200" height="50" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="620" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">trans-Δ²-Enoyl-CoA</text>
<rect x="520" y="305" width="200" height="50" rx="8" fill="#fff8e1" stroke="#ef6c00" stroke-width="2" />
<text x="620" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">L-3-Hydroxyacyl-CoA</text>
<rect x="40" y="305" width="200" height="50" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="140" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">3-Ketoacyl-CoA</text>
<line x1="244" y1="100" x2="516" y2="100" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="620" y1="129" x2="620" y2="301" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="516" y1="330" x2="244" y2="330" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="140" y1="301" x2="140" y2="129" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">1. Acyl-CoA dehydrogenase (ACAD)</text>
<text x="380" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">FAD → FADH₂ (electrons to ETF)</text>
<text x="610" y="205" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">2. Enoyl-CoA hydratase</text>
<text x="610" y="221" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">+ H₂O across the C2=C3 bond</text>
<text x="380" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">3. L-3-Hydroxyacyl-CoA dehydrogenase</text>
<text x="380" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">NAD⁺ → NADH + H⁺</text>
<text x="152" y="185" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">4. β-Ketothiolase (+ CoA-SH)</text>
<text x="152" y="201" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Releases acetyl-CoA</text>
<text x="152" y="217" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Returns acyl-CoA (Cₙ₋₂) to step 1</text>
<rect x="40" y="385" width="680" height="45" rx="6" fill="#f5f5f5" stroke="#b0bec5" />
<text x="380" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Per turn: 1 FADH₂ + 1 NADH + 1 acetyl-CoA; the acyl chain is shortened by two carbons.</text>
<text x="380" y="421" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">ETF = electron-transferring flavoprotein.</text>
</svg>

#### The Four Reactions

| Step | Enzyme | Reaction | Cofactor change |
| --- | --- | --- | --- |
| 1. Dehydrogenation | Acyl-CoA dehydrogenase (ACAD) | Acyl-CoA → *trans*-Δ²-enoyl-CoA | FAD → FADH₂ |
| 2. Hydration | Enoyl-CoA hydratase (crotonase) | *trans*-Δ²-enoyl-CoA + H₂O → L-3-hydroxyacyl-CoA | None |
| 3. Dehydrogenation | L-3-hydroxyacyl-CoA dehydrogenase (HAD) | L-3-hydroxyacyl-CoA → 3-ketoacyl-CoA | NAD⁺ → NADH |
| 4. Thiolysis | β-Ketothiolase (3-ketoacyl-CoA thiolase) | 3-ketoacyl-CoA + CoA-SH → acetyl-CoA + acyl-CoA (Cₙ₋₂) | None |

#### Chain-Length-Specific Isoenzymes

Several enzymes exist in forms specialized for different chain lengths:

| Step | Very-long/long chain | Medium chain | Short chain |
| --- | --- | --- | --- |
| Acyl-CoA dehydrogenase | VLCAD (ACADVL), also LCAD in some species | MCAD (ACADM) | SCAD (ACADS) |
| Hydratase / HAD / thiolase | **Mitochondrial trifunctional protein (MTP)**, an α₄β₄ complex: α-subunit (HADHA) carries enoyl-CoA hydratase and LCHAD activity; β-subunit (HADHB) carries long-chain thiolase | Soluble matrix enzymes (e.g., SCHAD/HADH, medium-chain thiolase) | Crotonase (ECHS1), SCHAD, short-chain thiolase (ACAT1) |

VLCAD and MTP associate with the inner mitochondrial membrane, whereas the medium- and short-chain enzymes are soluble in the matrix. Long-chain substrates are processed on the membrane until they reach roughly medium length, and the soluble enzymes take over from there.

#### Electron Flow from FADH₂ and NADH

- NADH from the HAD reaction is reoxidized by Complex I of the electron transport chain.
- Electrons from the ACAD-bound FADH₂ pass to **electron-transferring flavoprotein (ETF)** and then to **ETF:ubiquinone oxidoreductase (ETF-QO)**, which reduces ubiquinone (CoQ). This route bypasses Complexes I and II.
- Acetyl-CoA enters the TCA cycle, yielding further NADH, FADH₂, and GTP/ATP, or is diverted to ketogenesis.

### Energetics

#### Stoichiometry for a Saturated Even-Chain Fatty Acid

For a saturated fatty acid with $n$ carbons (n even):

- Number of β-oxidation cycles: $\frac{n}{2} - 1$
- Acetyl-CoA produced: $\frac{n}{2}$
- FADH₂ and NADH produced: $\frac{n}{2} - 1$ each

For palmitoyl-CoA (C16):

$$\text{Palmitoyl-CoA} + 7\,\text{FAD} + 7\,\text{NAD}^+ + 7\,\text{CoA-SH} + 7\,\text{H}_2\text{O} \rightarrow 8\,\text{Acetyl-CoA} + 7\,\text{FADH}_2 + 7\,\text{NADH} + 7\,\text{H}^+$$

#### ATP Yield

Using the currently favored P/O ratios (about 2.5 ATP per NADH, 1.5 ATP per FADH₂, and about 10 ATP per acetyl-CoA oxidized in the TCA cycle and respiratory chain):

$$\text{ATP}_{net} = 10\cdot\frac{n}{2} + (2.5 + 1.5)\left(\frac{n}{2} - 1\right) - 2 = 7n - 6$$

For palmitate ($n = 16$): $7(16) - 6 = 106$ ATP. Older textbooks use 3 ATP/NADH, 2 ATP/FADH₂, and 12 ATP/acetyl-CoA, giving 129 ATP for palmitate. These yields are estimates, and actual values vary with proton leak, tissue, and physiological conditions.

#### Overall Oxidation and Respiratory Quotient

$$\text{C}_{16}\text{H}_{32}\text{O}_2 + 23\,\text{O}_2 \rightarrow 16\,\text{CO}_2 + 16\,\text{H}_2\text{O}$$



$$RQ = \frac{\text{CO}_2\text{ produced}}{\text{O}_2\text{ consumed}} = \frac{16}{23} \approx 0.70$$

A whole-body RQ near 0.7 indicates predominantly fat oxidation, whereas an RQ near 1.0 indicates predominantly carbohydrate oxidation.

On a per-carbon basis, palmitate yields about $\frac{106}{16} \approx 6.6$ ATP per carbon, versus about $\frac{30\text{–}32}{6} \approx 5\text{–}5.3$ ATP per carbon for glucose. Fatty acids are more highly reduced, which is why their oxidation is so energy-rich.

### Oxidation of Unsaturated Fatty Acids

Natural unsaturated fatty acids contain *cis* double bonds, whose positions do not match the *trans*-Δ² intermediate that enoyl-CoA hydratase requires. Two auxiliary enzymes resolve this.

#### Double Bonds at Odd-Numbered Positions (e.g., Oleate, cis-Δ⁹)

After three normal cycles on oleoyl-CoA, a *cis*-Δ³-enoyl-CoA accumulates. **Δ³,Δ²-Enoyl-CoA isomerase** converts it to *trans*-Δ²-enoyl-CoA, which re-enters the pathway at the hydratase step. Because the acyl-CoA dehydrogenase step is bypassed, **one FADH₂ is lost** per odd-position double bond.

#### Double Bonds at Even-Numbered Positions (e.g., Linoleate, cis-Δ⁹, cis-Δ¹²)

Linoleoyl-CoA is processed as follows:

1. Three cycles of β-oxidation shorten the chain to a 12-carbon *cis*-Δ³,*cis*-Δ⁶-dienoyl-CoA.
2. The isomerase converts the *cis*-Δ³ bond to *trans*-Δ², and one further cycle (starting at the hydratase) gives a 10-carbon *cis*-Δ⁴-enoyl-CoA.
3. Acyl-CoA dehydrogenase acts on this to form *trans*-Δ²,*cis*-Δ⁴-dienoyl-CoA.
4. **2,4-Dienoyl-CoA reductase** reduces it using **NADPH**. In mammals the product is *trans*-Δ³-enoyl-CoA.
5. The isomerase converts *trans*-Δ³ to *trans*-Δ², and oxidation continues normally.

Each even-position double bond consumes one NADPH, which is often treated as roughly one NADH equivalent in energy accounting.

### Oxidation of Odd-Chain Fatty Acids

Odd-chain fatty acids (from certain dietary fats, ruminant products, and bacterial lipids) are oxidized by the normal spiral until a five-carbon acyl-CoA remains. Its thiolytic cleavage yields **acetyl-CoA** plus **propionyl-CoA** (three carbons).

Propionyl-CoA is also produced by catabolism of valine, isoleucine, methionine, threonine, and the side chain of cholesterol. It is converted to succinyl-CoA in three steps:

1. **Propionyl-CoA carboxylase** (biotin-dependent; consumes ATP and HCO₃⁻) forms D-methylmalonyl-CoA.
2. **Methylmalonyl-CoA epimerase (racemase)** converts D- to L-methylmalonyl-CoA.
3. **Methylmalonyl-CoA mutase**, which requires adenosylcobalamin (a vitamin B₁₂ derivative), rearranges L-methylmalonyl-CoA to succinyl-CoA.

Succinyl-CoA enters the TCA cycle and is **anaplerotic**: it can replenish oxaloacetate for gluconeogenesis or TCA cycle intermediates. This distinguishes odd-chain fatty acids from even-chain fatty acids, whose acetyl-CoA cannot give net synthesis of glucose in animals. Defects in these enzymes or in B₁₂ metabolism cause propionic acidemia and methylmalonic acidemia.

### Peroxisomal β-Oxidation

Peroxisomes chain-shorten substrates that mitochondria handle poorly: very-long-chain fatty acids (VLCFA, ≥C22), 2-methyl-branched fatty acids (e.g., pristanic acid), long-chain dicarboxylic acids, bile acid precursors, and some eicosanoids.

#### Key Differences from the Mitochondrial Pathway

- **First step:** Peroxisomal **acyl-CoA oxidase (ACOX)** transfers electrons from FADH₂ directly to O₂, producing **H₂O₂**, which **catalase** detoxifies. This step does not conserve energy as ATP and releases the energy as heat.
- **Enzymes:** ACOX1 handles straight-chain substrates, ACOX2 handles branched-chain and bile acid intermediates, and ACOX3 handles pristanoyl-CoA. The second and third reactions are performed by multifunctional proteins, **L-bifunctional protein (EHHADH)** and **D-bifunctional protein (HSD17B4)**, and thiolysis by **ACAA1** or **SCPx**.
- **Stereochemistry:** Pristanoyl-CoA is a mix of 2R and 2S forms. **α-Methylacyl-CoA racemase (AMACR)** converts 2R to 2S, which ACOX3 requires.
- **Import:** VLCFA-CoA enters through the peroxisomal ABC transporter **ABCD1 (ALDP)**.
- **Incomplete oxidation:** Peroxisomes shorten chains to medium-chain acyl-CoAs (for example, octanoyl-CoA) and acetyl-CoA. These are exported, typically as carnitine esters via **CROT** and **CRAT**, and completed in mitochondria.
- **Regulation:** Peroxisome proliferator-activated receptor α (PPARα) induces peroxisomal and mitochondrial FAO genes. Fibrate drugs act through this receptor.

#### Comparison

| Feature | Mitochondrial β-oxidation | Peroxisomal β-oxidation |
| --- | --- | --- |
| Preferred substrates | C4–C20 (long, medium, short) | VLCFA, branched chains, dicarboxylic acids |
| Carnitine requirement | Yes for long-chain (CPT1/CACT/CPT2) | Different export system (CROT, CRAT) |
| First enzyme | Acyl-CoA dehydrogenase (FADH₂ → ETF → CoQ) | Acyl-CoA oxidase (FADH₂ → O₂, H₂O₂) |
| ATP coupling | Direct via respiratory chain | Not coupled for first step; NADH reoxidized via shuttles |
| End products | Acetyl-CoA (complete oxidation) | Chain-shortened acyl-CoAs + acetyl-CoA |
| Regulation | CPT1/malonyl-CoA, redox state, AMPK | Substrate supply, PPARα |

### α-Oxidation of Branched Fatty Acids

**Phytanic acid** (3,7,11,15-tetramethylhexadecanoic acid) is derived from chlorophyll-containing plants and ruminant fats. Its 3-methyl group blocks β-oxidation. Peroxisomal α-oxidation removes one carbon from the carboxyl end:

1. Phytanic acid is activated to phytanoyl-CoA.
2. **Phytanoyl-CoA 2-hydroxylase (PHYH)**, which requires Fe²⁺, 2-oxoglutarate, O₂, and ascorbate, forms 2-hydroxyphytanoyl-CoA.
3. **2-Hydroxyphytanoyl-CoA lyase (HACL1)**, a thiamine pyrophosphate (TPP)-dependent enzyme, cleaves it to **pristanal** and **formyl-CoA**.
4. Pristanal is oxidized to **pristanic acid**, which is activated to pristanoyl-CoA, racemized by AMACR, and oxidized by peroxisomal β-oxidation.

**Refsum disease** (PHYH deficiency, or less commonly PEX7 defects) leads to phytanic acid accumulation, causing retinitis pigmentosa, peripheral neuropathy, ataxia, and anosmia.

### ω-Oxidation

ω-Oxidation is a minor pathway in the smooth endoplasmic reticulum of liver and kidney. Cytochrome P450 enzymes (CYP4A and CYP4F families) hydroxylate the terminal (ω) methyl group using NADPH and O₂. Alcohol and aldehyde dehydrogenases then oxidize it to a dicarboxylic acid. The resulting dicarboxylic acids can undergo β-oxidation from either end, mainly in peroxisomes. This pathway becomes more prominent when mitochondrial β-oxidation is impaired or overloaded, and it produces the **dicarboxylic aciduria** seen in many FAO disorders.

### Choosing the Pathway

```mermaid
flowchart TD
    S["Fatty acid substrate"] --> Q1{"Chain length and structure"}
    Q1 -->|"C4 to C20, straight chain"| M["Mitochondrial beta-oxidation"]
    Q1 -->|"C22 or longer (VLCFA)"| P["Peroxisomal beta-oxidation, then mitochondria"]
    Q1 -->|"2-methyl branched (pristanic acid)"| P
    Q1 -->|"3-methyl branched (phytanic acid)"| A["Peroxisomal alpha-oxidation, then beta-oxidation"]
    Q1 -->|"Beta-oxidation impaired or overloaded"| W["Omega-oxidation in ER, then dicarboxylic acid oxidation"]
    M --> AC["Acetyl-CoA + reducing equivalents"]
    P --> AC
    A --> AC
    W --> AC
```

### Fate of Acetyl-CoA and Ketogenesis

In most tissues, acetyl-CoA enters the TCA cycle by condensing with oxaloacetate. During prolonged fasting, hepatic oxaloacetate is diverted to gluconeogenesis, so acetyl-CoA accumulates in liver mitochondria and is converted to **ketone bodies**:

1. Two acetyl-CoA condense (thiolase) to **acetoacetyl-CoA**.
2. **HMG-CoA synthase 2 (HMGCS2)**, the rate-limiting enzyme, adds a third acetyl-CoA to form **HMG-CoA**.
3. **HMG-CoA lyase** cleaves HMG-CoA to **acetoacetate** and acetyl-CoA.
4. **β-Hydroxybutyrate dehydrogenase (BDH1)** reduces acetoacetate to **β-hydroxybutyrate**. Acetone forms by spontaneous decarboxylation.

Extrahepatic tissues (brain, heart, muscle) oxidize ketone bodies using **succinyl-CoA:3-oxoacid CoA transferase (SCOT, OXCT1)**. The liver lacks SCOT and so cannot use the ketones it makes. The brain cannot use long-chain fatty acids efficiently as fuel, but it adapts to oxidize ketone bodies during prolonged fasting.

### Regulation

#### Hormonal and Substrate Control

| Signal | Effect on FAO |
| --- | --- |
| Glucagon, epinephrine, norepinephrine | ↑ lipolysis (cAMP/PKA phosphorylates HSL and perilipin 1); ↑ FFA supply |
| Insulin | ↓ lipolysis; ↑ acetyl-CoA carboxylase (ACC) activity, raising malonyl-CoA and inhibiting CPT1 |
| Exercise, low energy charge | AMPK activation; ↑ FAO |
| Fasting | ↑ PPARα, PGC-1α targets; ↑ ketogenesis |

#### Malonyl-CoA and CPT1

**Malonyl-CoA**, the product of acetyl-CoA carboxylase and the first committed intermediate of fatty acid synthesis, is a potent allosteric inhibitor of CPT1. This prevents a futile cycle in which newly synthesized fatty acids are immediately oxidized. In the fed state, insulin favors ACC activity and therefore high malonyl-CoA, which suppresses entry of fatty acids into mitochondria. During fasting or exercise, **AMPK** phosphorylates and inactivates ACC and malonyl-CoA decarboxylase (MCD) lowers malonyl-CoA, relieving CPT1 inhibition.

#### Product Inhibition and Redox Control

- High NADH/NAD⁺ ratios inhibit L-3-hydroxyacyl-CoA dehydrogenase.
- High acetyl-CoA/CoA ratios inhibit β-ketothiolase.
- Accumulating 3-ketoacyl-CoA intermediates feed back on upstream enzymes.
- Reversible post-translational modifications, such as lysine acetylation (reversed by the mitochondrial deacetylase SIRT3), modulate FAO enzyme activity.

#### Transcriptional Control

**PPARα** (activated by fatty acids and fibrates) and its coactivator **PGC-1α** induce genes for fatty acid uptake, CPT1, acyl-CoA dehydrogenases, and ketogenic enzymes, especially in liver, heart, and muscle during fasting.

### Comparative and Tissue-Specific Biology

- **Heart:** FAO supplies a large fraction of cardiac ATP under normal conditions (often cited as roughly 60–70%), with flexibility to shift toward glucose and lactate under stress.
- **Skeletal muscle:** Type I (oxidative) fibers rely on FAO during endurance exercise. As exercise intensity increases, there is a shift toward carbohydrate use.
- **Brown adipose tissue:** FAO feeds thermogenesis via UCP1-mediated proton leak.
- **Erythrocytes:** They lack mitochondria and cannot oxidize fatty acids.
- **Yeast (*S. cerevisiae*):** β-Oxidation occurs exclusively in peroxisomes.
- **Plants:** Fatty acids from stored oils in germinating seeds are oxidized in peroxisomes (glyoxysomes), and the **glyoxylate cycle** converts the resulting acetyl-CoA to carbohydrate. Animals lack this net conversion.
- ***Escherichia coli*:** β-Oxidation uses the Fad system (FadD acyl-CoA synthetase, FadE dehydrogenase, FadB hydratase/dehydrogenase, FadA thiolase), controlled by the repressor FadR.

### Inherited Disorders of Fatty Acid Oxidation

FAO disorders are mostly autosomal recessive. They commonly present with **hypoketotic hypoglycemia** during fasting or illness, hepatic dysfunction, cardiomyopathy, and/or skeletal myopathy with rhabdomyolysis. Many are detected through tandem mass spectrometry acylcarnitine profiling in newborn screening. Clinical presentation varies widely between individuals and mutations.

| Disorder | Gene(s) | Defect | Typical biochemical finding |
| --- | --- | --- | --- |
| Primary carnitine deficiency | SLC22A5 (OCTN2) | Carnitine uptake | Very low plasma free carnitine |
| CPT1A deficiency | CPT1A | Hepatic CPT1 | Elevated free carnitine, low acylcarnitines, hypoketotic hypoglycemia |
| CACT deficiency | SLC25A20 | Translocase | Elevated long-chain acylcarnitines; severe neonatal presentation |
| CPT2 deficiency | CPT2 | Matrix CPT2 | Elevated C16 and C18:1 acylcarnitines; adult form causes exertional rhabdomyolysis |
| VLCAD deficiency | ACADVL | Very-long-chain ACAD | Elevated C14:1 acylcarnitine |
| MCAD deficiency | ACADM | Medium-chain ACAD | Elevated C8 (octanoylcarnitine), C6, C10:1; urinary hexanoylglycine and suberylglycine |
| SCAD deficiency | ACADS | Short-chain ACAD | Elevated C4 acylcarnitine and ethylmalonic acid; clinical significance debated |
| LCHAD / MTP deficiency | HADHA, HADHB | Trifunctional protein | Elevated 3-hydroxy long-chain acylcarnitines; retinopathy, neuropathy; maternal liver disease of pregnancy |
| MADD (glutaric acidemia type II) | ETFA, ETFB, ETFDH | ETF / ETF-QO | Elevated multiple acylcarnitines (C4–C18); some cases riboflavin-responsive |
| X-linked adrenoleukodystrophy | ABCD1 | Peroxisomal VLCFA-CoA import | Elevated C26:0 VLCFA (e.g., lysophosphatidylcholine) |
| Refsum disease | PHYH, PEX7 | Phytanic acid α-oxidation | Elevated plasma phytanic acid |
| Zellweger spectrum | PEX genes | Peroxisome biogenesis | Elevated VLCFA, phytanic and pristanic acids |

MCAD deficiency is the most common FAO disorder in many populations, and the *ACADM* c.985A>G (K304E) variant is the most frequent pathogenic allele in people of Northern European ancestry. Management of long-chain and medium-chain defects commonly involves avoiding prolonged fasting, providing adequate carbohydrate, and, for some long-chain defects, supplementing medium-chain triglycerides, but treatment is individualized and must be directed by specialist clinicians.

**Hypoglycin A** from unripe ackee fruit causes "Jamaican vomiting sickness" by inhibiting acyl-CoA dehydrogenases (a toxic metabolite inhibits MCAD, SCAD, and other enzymes), producing a hypoglycemic, MADD-like picture.

### Experimental Measurement of Fatty Acid Oxidation

| Method | Principle |
| --- | --- |
| Radiolabeled substrate ([1-¹⁴C] or [9,10-³H]palmitate) | Measure ¹⁴CO₂ and acid-soluble metabolites (ASM), or ³H₂O released |
| Stable isotopes (¹³C-palmitate) | Track labeled acetyl-CoA, TCA intermediates, and acylcarnitines by mass spectrometry |
| Extracellular flux analysis (e.g., Seahorse XF) | Oxygen consumption of cells given palmitate-BSA; etomoxir-sensitive fraction estimates FAO |
| Acylcarnitine profiling (tandem MS) | Diagnostic pattern of chain-length-specific blocks |
| Indirect calorimetry | Whole-body RQ estimates fat versus carbohydrate oxidation |
| Cultured fibroblast probe assays | Radiolabeled or ETF fluorescence reduction assays for specific enzyme defects |

**Etomoxir** is an irreversible CPT1 inhibitor widely used to probe FAO. At high concentrations it has documented off-target effects (for example, on adenine nucleotide translocase and CoA homeostasis), so concentration choice and orthogonal genetic controls such as *CPT1A* knockdown are important.

### Worked Calculation Example

**Example**

The following Python function computes the net ATP yield for saturated and unsaturated even-chain fatty acids. It accounts for activation cost, the lost FADH₂ for each double bond handled by the isomerase, and the NADPH consumed by 2,4-dienoyl-CoA reductase (treated as one NADH equivalent, a simplifying convention).

```python
def net_atp_even_chain(n_carbons, odd_position_db=0, even_position_db=0,
                       atp_per_nadh=2.5, atp_per_fadh2=1.5,
                       atp_per_acetyl_coa=10.0, activation_cost=2.0):
    """Net ATP from complete oxidation of an even-chain fatty acid."""
    if n_carbons % 2 != 0 or n_carbons < 4:
        raise ValueError("Use an even chain length of at least 4 carbons.")
    cycles = n_carbons // 2 - 1
    acetyl_coa = n_carbons // 2
    fadh2 = cycles - odd_position_db       # isomerase bypasses ACAD step
    nadh = cycles
    nadph_cost = even_position_db * atp_per_nadh  # NADPH treated as NADH-equivalent
    net = (acetyl_coa * atp_per_acetyl_coa
           + fadh2 * atp_per_fadh2
           + nadh * atp_per_nadh
           - nadph_cost
           - activation_cost)
    return {"cycles": cycles, "acetyl_coa": acetyl_coa,
            "fadh2": fadh2, "nadh": nadh, "net_atp": net}

cases = [
    ("Myristate (14:0)",         14, 0, 0, {}),
    ("Palmitate (16:0)",         16, 0, 0, {}),
    ("Stearate (18:0)",          18, 0, 0, {}),
    ("Oleate (18:1 d9)",         18, 1, 0, {}),
    ("Linoleate (18:2 d9,12)",   18, 1, 1, {}),
    ("Palmitate (legacy P/O)",   16, 0, 0,
     dict(atp_per_nadh=3.0, atp_per_fadh2=2.0, atp_per_acetyl_coa=12.0)),
]
for name, n, odd, even, kw in cases:
    r = net_atp_even_chain(n, odd, even, **kw)
    print(f"{name:<24} cycles={r['cycles']} acetyl-CoA={r['acetyl_coa']} "
          f"FADH2={r['fadh2']} NADH={r['nadh']} net ATP={r['net_atp']:.1f}")
```

**Output**

```text
Myristate (14:0)         cycles=6 acetyl-CoA=7 FADH2=6 NADH=6 net ATP=92.0
Palmitate (16:0)         cycles=7 acetyl-CoA=8 FADH2=7 NADH=7 net ATP=106.0
Stearate (18:0)          cycles=8 acetyl-CoA=9 FADH2=8 NADH=8 net ATP=120.0
Oleate (18:1 d9)         cycles=8 acetyl-CoA=9 FADH2=7 NADH=8 net ATP=118.5
Linoleate (18:2 d9,12)   cycles=8 acetyl-CoA=9 FADH2=7 NADH=8 net ATP=116.0
Palmitate (legacy P/O)   cycles=7 acetyl-CoA=8 FADH2=7 NADH=7 net ATP=129.0
```

The output matches the closed-form result $7n - 6$ for saturated chains (92, 106, 120). Each odd-position *cis* double bond lowers the yield by 1.5 ATP (one FADH₂), and the even-position bond additionally costs about 2.5 ATP-equivalents of NADPH.

### Common Pitfalls

- Confusing the number of cycles with the number of acetyl-CoA: a C16 fatty acid undergoes **7** cycles but yields **8** acetyl-CoA, because the last cycle releases two acetyl-CoA.
- Forgetting the activation cost: it is 2 ATP-equivalents (ATP → AMP + PPᵢ), not 1.
- Assuming all β-oxidation occurs in mitochondria: peroxisomal β-oxidation handles VLCFA and branched substrates, and yeast and plants rely primarily on peroxisomes.
- Assuming even-chain fatty acids can give net glucose in animals: only propionyl-CoA from odd-chain fatty acids (and certain amino acids) provides a net anaplerotic carbon source.
- Treating ketogenesis as a separate pathway from FAO: it is the hepatic overflow route for acetyl-CoA when oxaloacetate is limiting and the TCA cycle is saturated.
- Treating published ATP yields as exact: P/O ratios, proton leak, and tissue conditions vary, so all totals are estimates.

**Conclusion**

Fatty acid oxidation is a highly regulated, multi-compartment pathway that converts stored lipid energy into acetyl-CoA, reducing equivalents, and ketone bodies. Mitochondrial β-oxidation, entered through the carnitine shuttle and controlled chiefly at CPT1 by malonyl-CoA, provides the bulk of the flux. Auxiliary enzymes extend the pathway to unsaturated and odd-chain substrates, while peroxisomal α- and β-oxidation and ER ω-oxidation handle substrates that mitochondria cannot process directly. Inherited defects at nearly every step have been described, which makes the pathway central to both bioenergetics and clinical metabolism.

**Related Topics**

- Fatty acid synthesis and the regulation of acetyl-CoA carboxylase
- Ketone body metabolism and ketoacidosis
- Lipolysis and adipose tissue biology
- Carnitine biosynthesis and carnitine deficiency syndromes
- Mitochondrial electron transport chain and oxidative phosphorylation
- PPAR family of nuclear receptors and metabolic gene regulation
- Peroxisome biogenesis and peroxisomal disorders
- Propionate and methylmalonate metabolism
- AMPK signaling and energy sensing
- Newborn screening by tandem mass spectrometry
- Metabolic flexibility, the Randle cycle, and insulin resistance
- Brown adipose tissue thermogenesis