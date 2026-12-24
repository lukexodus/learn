## Jasmonates and Salicylic Acid

<syllabot_broad_topic/>

Jasmonates (JAs) and salicylic acid (SA) are two hormone classes that coordinate defense, stress adaptation, and development. Jasmonates are lipid-derived oxylipins that mediate responses to wounding, chewing herbivores, and necrotrophic pathogens, and they control stamen maturation and secondary metabolism. SA is a simple phenolic compound that drives resistance to biotrophic and hemibiotrophic pathogens and establishes systemic acquired resistance (SAR). The two pathways cross-regulate, so a plant can tune its defense to the type of attacker.

**Key Points**

- **Jasmonates** include jasmonic acid (JA, $\mathrm{C_{12}H_{18}O_3}$), its volatile methyl ester (MeJA, $\mathrm{C_{13}H_{20}O_3}$), the precursor 12-oxo-phytodienoic acid (OPDA), and the amino acid conjugate JA-isoleucine (JA-Ile, $\mathrm{C_{18}H_{29}NO_4}$). The conjugate (+)-7-iso-JA-Ile is the main bioactive ligand.
- JA biosynthesis starts in the chloroplast with $\alpha$-linolenic acid, continues in the peroxisome (OPDA reduction and three $\beta$-oxidation cycles), and ends in the cytosol (conjugation to Ile by JAR1).
- JA-Ile acts as a "molecular glue" between the F-box protein COI1 and JAZ repressor proteins. JAZ degradation by the 26S proteasome releases MYC transcription factors and other partners.
- **Salicylic acid** (2-hydroxybenzoic acid, $\mathrm{C_7H_6O_3}$) is made mainly from chorismate through isochorismate synthase (ICS1) and the amido-synthetase PBS3 in Arabidopsis. A phenylalanine ammonia-lyase (PAL) route also exists, and its contribution varies by species.
- SA is perceived by NPR1, NPR3, and NPR4. SA binding reprograms transcription (including the PR genes) through TGA transcription factors and related partners.
- SAR is a long-lasting, broad-spectrum resistance in uninfected tissue. It depends on mobile signals including N-hydroxypipecolic acid (NHP), and evidence for the identity and importance of the mobile signals varies by species and experiment.
- SA and JA signaling are often mutually antagonistic, which produces defense trade-offs. Pathogens exploit this, for example *Pseudomonas syringae* produces coronatine, a JA-Ile mimic that suppresses SA-dependent defense.
- Both hormone pathways carry a growth cost, so their activity is integrated with gibberellin, auxin, ethylene, abscisic acid, and light signaling.

### Comparison at a Glance

| Feature | Jasmonates | Salicylic acid |
| --- | --- | --- |
| Chemical class | Cyclopentanone oxylipin derived from fatty acid ($\alpha$-linolenic acid) | Simple phenolic acid derived from chorismate (or phenylalanine) |
| Main bioactive form | (+)-7-iso-JA-Ile | Free SA |
| Primary receptors | COI1–JAZ co-receptor complex | NPR1, NPR3, NPR4 |
| Core signaling logic | Derepression: JAZ degradation frees MYC and other transcription factors | Coactivation and derepression: NPR1 with TGA factors, NPR3/NPR4 repression relieved |
| Typical triggers | Wounding, chewing herbivores, necrotrophic fungi | Biotrophic and hemibiotrophic pathogens, effector-triggered immunity |
| Marker genes (Arabidopsis) | *VSP2*, *LOX2*, *JAZ10* (MYC branch); *PDF1.2*, *HEL* (ERF branch) | *PR1*, *PR2*, *PR5* |
| Developmental roles | Stamen and pollen maturation, root growth inhibition, trichomes, senescence | Senescence, flowering (context-dependent), thermogenesis in some aroids |
| Mobile forms | JA, JA-Ile, MeJA (volatile), electrical and calcium waves | MeSA (volatile, species-dependent), NHP, other proposed signals |

### Part 1: Jasmonates

#### Discovery and History

- **1962:** Methyl jasmonate was isolated from jasmine (*Jasminum grandiflorum*) oil as a fragrance component.
- **1971:** Jasmonic acid was isolated from the fungus *Lasiodiplodia theobromae* as a growth inhibitor.
- **1980s:** JAs were found to promote senescence and inhibit growth in bioassays, and they were recognized as plant growth regulators.
- **1990 to 1992:** Wounded tomato leaves were found to release volatile signals (MeJA) that induce proteinase inhibitor genes in neighboring plants, and JA was shown to mediate wound signaling.
- **1994 to 1998:** The Arabidopsis mutant *coi1* (coronatine insensitive1) was isolated, and *COI1* was cloned and found to encode an F-box protein. *jar1* was isolated in a root-growth screen and later shown to encode the enzyme that makes JA-Ile.
- **2007:** JAZ proteins were identified as COI1 targets and repressors of JA signaling.
- **2009 and 2010:** JA-Ile was established as the bioactive ligand, and the crystal structure of the COI1–JAZ–ligand complex was solved.
- **2018:** Ligand–receptor coevolution studies showed that the liverwort *Marchantia polymorpha* uses dinor-OPDA derivatives as COI1 ligands and lacks JA-Ile signaling.

#### Chemical Structure

JAs are oxylipins, oxygenated fatty acid derivatives. The core is a cyclopentanone ring with a pentenyl side chain and an acetic acid side chain.

| Compound | Description |
| --- | --- |
| 12-oxo-phytodienoic acid (OPDA, $\mathrm{C_{18}H_{28}O_3}$) | Plastid-derived precursor with signaling activity, in part independent of COI1 |
| Jasmonic acid (JA) | Free acid. (+)-7-iso-JA is the initial product, which epimerizes to the more stable (−)-JA |
| Methyl jasmonate (MeJA) | Volatile ester formed by JA carboxyl methyltransferase (JMT). Its volatility allows airborne signaling |
| (+)-7-iso-JA-Ile | Bioactive conjugate with isoleucine, with 3R,7S stereochemistry |
| 12-OH-JA-Ile, 12-COOH-JA-Ile | Oxidized, inactivated forms of JA-Ile |
| 12-OH-JA (tuberonic acid), JA-Glc and sulfated forms | Catabolites and conjugates, mostly low in activity |

Unit conversion for preparing solutions (molar masses: JA about 210.3 g/mol, MeJA about 224.3 g/mol): a 100 $\mu$M MeJA solution contains about 22.4 $\mu\mathrm{g\,mL^{-1}}$.

#### Biosynthesis

**Stage 1: Chloroplast**

1. Phospholipases (for example the phospholipase A1 DAD1 in Arabidopsis flowers) release $\alpha$-linolenic acid (18:3) from chloroplast membrane lipids.
2. 13-Lipoxygenases (LOX2, LOX3, LOX4, and LOX6 in Arabidopsis) add oxygen to produce 13-hydroperoxy-octadecatrienoic acid (13-HPOT).
3. Allene oxide synthase (AOS, CYP74A) converts 13-HPOT to an unstable allene oxide.
4. Allene oxide cyclase (AOC) cyclizes the allene oxide to *cis*-(+)-OPDA.

**Stage 2: Peroxisome**

5. OPDA is exported from the plastid and imported into the peroxisome. The envelope protein JASSY and the peroxisomal ABC transporter PXA1 (also called CTS or PED3) are implicated in this transport.
6. OPDA reductase 3 (OPR3) reduces OPDA to 3-oxo-2-(2'-pentenyl)-cyclopentane-1-octanoic acid (OPC-8:0).
7. OPC-8:0 is activated by OPC-8:0 CoA ligase 1 (OPCL1) and shortened by three rounds of $\beta$-oxidation (acyl-CoA oxidase ACX, multifunctional protein MFP, and 3-ketoacyl-CoA thiolase KAT). This yields (+)-7-iso-JA.

An alternative route through dinor-OPDA (dn-OPDA) that depends on OPR2 has been reported in Arabidopsis, and its contribution relative to the main route is still being clarified.

**Stage 3: Cytosol**

8. JAR1 (GH3.11), an acyl-adenylate-forming enzyme, conjugates JA to isoleucine, producing (+)-7-iso-JA-Ile.
9. JMT converts JA to MeJA. Methylesterases can reverse this.

```mermaid
flowchart TD
    subgraph Plastid["Chloroplast"]
        MEM["Membrane lipids (18:3 fatty acids)"] -->|"PLA1 (e.g., DAD1)"| LNA["alpha-linolenic acid (18:3)"]
        LNA -->|"13-LOX (LOX2/3/4/6)"| HPOT["13-HPOT"]
        HPOT -->|"AOS (CYP74A)"| EOT["12,13-EOT (allene oxide)"]
        EOT -->|"AOC"| OPDA["cis-(+)-OPDA"]
    end
    OPDA -->|"JASSY, PXA1/CTS transport"| OPDAp["OPDA (in peroxisome)"]
    subgraph Peroxisome
        OPDAp -->|"OPR3"| OPC["OPC-8:0"]
        OPC -->|"OPCL1 (CoA ligase)"| OPCCoA["OPC-8:0-CoA"]
        OPCCoA -->|"ACX, MFP, KAT: 3 beta-oxidation cycles"| JA7["(+)-7-iso-JA"]
    end
    subgraph Cytosol
        JA7 -->|"JAR1 / GH3.11 + Ile"| JAIle["(+)-7-iso-JA-Ile (bioactive)"]
        JA7 -->|"JMT"| MEJA["MeJA (volatile)"]
        JAIle -->|"CYP94B3, CYP94C1"| OXI["12-OH-JA-Ile, 12-COOH-JA-Ile (inactive)"]
        JAIle -->|"IAR3, ILL6 amidohydrolases"| JA7
        JA7 -->|"JOX enzymes"| OHJA["12-OH-JA"]
    end
```

**Regulation of synthesis and catabolism**

- JA-Ile levels rise within minutes of wounding. Pre-existing biosynthetic enzymes are activated by substrate release from membranes, so the initial burst does not require new transcription.
- JA induces transcription of its own biosynthetic genes (*LOX2*, *AOS*, *AOC*, *OPR3*), a positive feedback loop that amplifies the signal. JA also induces *JAZ* genes and catabolic enzymes, which restores the resting state.
- Catabolism includes $\omega$-oxidation of JA-Ile by the cytochrome P450 enzymes CYP94B3 and CYP94C1, hydrolysis of JA-Ile by amidohydrolases (IAR3 and ILL6), and hydroxylation of JA by JASMONATE-INDUCED OXYGENASES (JOX).
- Cell-level and long-distance movement involves transporters such as ABCG16 (JAT1) and members of the NPF2 (GTR) family. Wounded tissues also generate long-distance signals including electrical potentials and calcium waves (involving glutamate receptor-like channels GLR3.3 and GLR3.6), which trigger JA synthesis in distal leaves. In tomato, the peptide systemin also contributes to wound signaling.

#### Perception and Signal Transduction

**Core components**

| Component | Family | Role |
| --- | --- | --- |
| COI1 | F-box protein, subunit of the SCF$^{\mathrm{COI1}}$ E3 ubiquitin ligase | Binds JA-Ile and JAZ, which allows JAZ ubiquitination |
| JAZ1 to JAZ13 | JASMONATE ZIM-DOMAIN repressors (TIFY family) | Bind and repress transcription factors, and are degraded in response to JA-Ile |
| NINJA, TOPLESS (TPL/TPR) | Adaptor and Groucho/Tup1-type corepressor | Link JAZ to histone-modifying enzymes (HDA6, HDA19) |
| MYC2, MYC3, MYC4, MYC5 | bHLH transcription factors | Activate JA-responsive genes (bind G-box, CACGTG) |
| MED25 | Mediator subunit | Recruited by MYC2 to activate transcription |
| EIN3/EIL1, ERF1, ORA59 | Ethylene-pathway transcription factors | Mediate the ethylene-integrated "ERF branch" |
| MYB21, MYB24, bHLH, and others | Transcription factors targeted by JAZ | Control stamen development, anthocyanin and trichome programs |

(An F-box protein is the substrate-recognition subunit of an SCF-type ubiquitin ligase. SCF is a multi-subunit enzyme complex that attaches ubiquitin chains to target proteins and marks them for destruction by the 26S proteasome.)

**Signaling sequence**

*Low JA-Ile (resting state)*

1. JAZ proteins bind MYC2 (and related transcription factors) through the Jas motif and the N-terminal region.
2. JAZ recruits NINJA and TOPLESS, which bring histone deacetylases that condense chromatin. MYC2 is inactive and target genes are silent.

*High JA-Ile (induced state)*

1. JA-Ile binds a pocket in COI1 that also contains an inositol polyphosphate cofactor (InsP5 in crystal structures, and InsP8 implicated in vivo). The ligand then traps the JAZ degron (Jas motif) against COI1.
2. SCF$^{\mathrm{COI1}}$ polyubiquitinates JAZ, and the 26S proteasome degrades it.
3. Freed MYC2 recruits MED25 and the transcriptional machinery, and activates target genes, including the *JAZ* genes themselves.
4. The new JAZ proteins accumulate, and, together with catabolism of JA-Ile, return the system to the resting state.

Several mechanisms limit the response. Some JAZ splice variants (for example JAZ10.4) lack part of the Jas motif and resist degradation. Other negative regulators include the bHLH repressors JAM1, JAM2, and JAM3, which compete with MYC2 for target sites.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" role="img" aria-labelledby="ja-svg-title">
<title id="ja-svg-title">Jasmonate Signaling Switch (svg_diagram)</title>
<rect width="800" height="480" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Jasmonate Signaling Switch (svg_diagram)</text>
<rect x="20" y="50" width="370" height="410" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="205" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Low JA-Ile: pathway OFF</text>
<rect x="105" y="96" width="200" height="36" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="205" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">MYC2 (inactive)</text>
<rect x="105" y="136" width="200" height="36" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="205" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">JAZ repressor (bound)</text>
<line x1="205" y1="174" x2="205" y2="202" stroke="#333333" stroke-width="2" marker-end="url(#arrja)" />
<text x="220" y="193" font-family="Arial, sans-serif" font-size="12" fill="#222222">recruits</text>
<rect x="85" y="206" width="240" height="38" rx="8" fill="#e8e8a8" stroke="#8a8a20" />
<text x="205" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">NINJA + TOPLESS + HDA6/19</text>
<text x="205" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">histones deacetylated, chromatin repressed</text>
<rect x="85" y="292" width="240" height="38" rx="8" fill="#e0e0e0" stroke="#777777" />
<text x="205" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">G-box promoters silent</text>
<text x="205" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#c0392b">JA-responsive genes OFF</text>
<rect x="410" y="50" width="370" height="410" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="595" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">High JA-Ile: pathway ON</text>
<circle cx="452" cy="118" r="22" fill="#8ad18a" stroke="#2d7a2d" />
<text x="452" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">JA-Ile</text>
<text x="490" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" fill="#222222">+</text>
<rect x="505" y="98" width="170" height="40" rx="8" fill="#c9a7e8" stroke="#6b3f94" />
<text x="590" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SCF(COI1)</text>
<line x1="585" y1="140" x2="585" y2="168" stroke="#333333" stroke-width="2" marker-end="url(#arrja)" />
<text x="600" y="159" font-family="Arial, sans-serif" font-size="12" fill="#222222">binds JAZ degron</text>
<rect x="475" y="172" width="220" height="38" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="585" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">JAZ ubiquitinated</text>
<line x1="585" y1="212" x2="585" y2="236" stroke="#333333" stroke-width="2" marker-end="url(#arrja)" />
<text x="600" y="229" font-family="Arial, sans-serif" font-size="12" fill="#222222">26S proteasome</text>
<rect x="475" y="240" width="220" height="38" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="585" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">JAZ degraded</text>
<line x1="585" y1="280" x2="585" y2="304" stroke="#333333" stroke-width="2" marker-end="url(#arrja)" />
<text x="600" y="297" font-family="Arial, sans-serif" font-size="12" fill="#222222">MYC2 released</text>
<rect x="475" y="308" width="220" height="38" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="585" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">MYC2 + MED25 (active)</text>
<line x1="585" y1="348" x2="585" y2="372" stroke="#333333" stroke-width="2" marker-end="url(#arrja)" />
<text x="600" y="365" font-family="Arial, sans-serif" font-size="12" fill="#222222">activates</text>
<rect x="475" y="376" width="220" height="38" rx="8" fill="#8ad18a" stroke="#2d7a2d" />
<text x="585" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">VSP2, LOX2, JAZ genes ON</text>
<text x="595" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#2d7a2d">Wound and herbivore defense ON</text>
</svg>

**Two output branches**

- **MYC branch:** MYC2, MYC3, and MYC4 drive responses to wounding and herbivory (*VSP1*, *VSP2*, *LOX2*, proteinase inhibitors, and the NAC factors ANAC019, ANAC055, ANAC072).
- **ERF branch:** EIN3/EIL1 (ethylene-pathway transcription factors) and their targets ERF1 and ORA59 activate genes such as *PDF1.2* and *HEL* that contribute to defense against necrotrophic pathogens. This branch needs both JA and ethylene.
- The branches are partly antagonistic, so MYC2 loss (*jin1*) can increase *PDF1.2* expression and resistance to some necrotrophs while compromising resistance to herbivores.

**Other JAZ-interacting factors** connect JA to specific processes: MYB21/MYB24 (stamen maturation), the bHLH/MYB/WD40 anthocyanin and trichome complex (TT8, GL3, EGL3, MYB75), ICE1/ICE2 (cold acclimation), and EIN3/EIL1 (ethylene). DELLA proteins (nuclear growth repressors that gibberellin signaling degrades) bind JAZ proteins and compete with MYC2 for JAZ, which links gibberellin signaling to JA output.

**OPDA signaling:** OPDA and dn-OPDA have activity that does not depend on COI1, including effects on cyclophilin CYP20-3 and on redox-sensitive responses [Inference, since the mechanisms are still being worked out].

#### Physiological Roles

**Defense against herbivores and necrotrophs**

- Chewing insects rapidly induce JA-Ile. Downstream responses include proteinase inhibitors, polyphenol oxidases, glucosinolates (Brassicaceae), nicotine and other alkaloids (*Nicotiana*), terpenoids, and trichome production.
- JA-induced volatile organic compounds, including MeJA and green leaf volatiles, attract parasitoids and predators of herbivores and can prime defense in neighboring plants.
- JA signaling is required for resistance to necrotrophic fungi such as *Botrytis cinerea* and *Alternaria brassicicola*, and to root-feeding or chewing insects. *coi1* plants are highly susceptible to insects and some necrotrophs.

**Reproductive development**

- JA is essential for stamen filament elongation, anther dehiscence, and pollen viability in Arabidopsis. Mutants in JA biosynthesis (*dad1*, *aos*/*dde2*, *opr3*/*dde1*, and the triple fatty acid desaturase mutant *fad3 fad7 fad8*) and signaling (*coi1*) are male sterile. Applying JA restores fertility to biosynthesis mutants.
- The tomato JA receptor mutant *jai1* has female sterility, which indicates a role in seed and ovule function in that species.

**Growth and development**

- JA inhibits primary root elongation (a standard bioassay). Part of this effect involves JA-induced auxin biosynthesis in roots [Inference, relative contribution varies].
- JA affects leaf senescence, tendril coiling, tuber formation in potato, and fruit ripening in some species. JA also contributes to leaf size control through effects on cell division.

**Abiotic stress**

- JA signaling interacts with cold acclimation (ICE1–CBF module), salinity, drought, and ozone responses. The direction and size of the effect depend on species and conditions.

**Growth–defense balance**

- Activating JA signaling slows growth, and the response is integrated with gibberellin (through DELLA–JAZ interaction), auxin, brassinosteroid, and light signaling. For example, low red to far-red light ratios (shade) reduce JA responsiveness in several species, partly through DELLA–JAZ interplay, and the mechanism is still under study.

#### Genetic and Mutant Analysis (Jasmonates)

| Mutant | Gene / lesion | Class | Phenotype |
| --- | --- | --- | --- |
| *coi1-1* | COI1 | Perception | JA-insensitive, male sterile, susceptible to herbivores and necrotrophs |
| *jar1-1* | JAR1 (GH3.11) | Conjugation | Reduced JA-Ile, partial JA insensitivity (roots), mild defects |
| *jin1* (*myc2*) | MYC2 | Transcription | Reduced root-growth inhibition by JA, increased ERF-branch expression |
| *aos* (*dde2*), *opr3* (*dde1*), *dad1* | JA biosynthesis | Biosynthesis | Male sterile, rescued by JA |
| *lox3 lox4* | LOX | Biosynthesis | Sterile (defects in anther and inflorescence development) |
| *jaz10* variants lacking Jas | JAZ degron | Stabilized repressor | Dominant JA insensitivity |
| *cev1* | CELLULOSE SYNTHASE3 | Constitutive response | JA and ethylene signaling activated by wall stress, enhanced resistance |

Phenotypes vary with allele and conditions.

### Part 2: Salicylic Acid

#### Discovery and History

- **Antiquity:** Willow (*Salix*) bark was used to treat pain and fever.
- **1828 to 1838:** Salicin was isolated from willow, and salicylic acid was prepared from it.
- **1897:** Acetylsalicylic acid (aspirin) was synthesized at Bayer. Aspirin is a synthetic derivative that is hydrolyzed to SA in animals. It is not the plant hormone itself.
- **1979:** SA was shown to induce resistance to tobacco mosaic virus in tobacco and to induce pathogenesis-related (PR) proteins.
- **1990:** SA levels were shown to rise in infected tissue, and SA was linked to systemic acquired resistance (SAR).
- **1993:** Transgenic plants carrying the bacterial salicylate hydroxylase gene *NahG* (which converts SA to catechol) cannot accumulate SA and fail to establish SAR.
- **1994 to 1997:** Mutant screens identified *npr1* (also called *nim1* or *sai1*), and *NPR1* was cloned.
- **2000s:** *ICS1/SID2* and *EDS5*, *PBS3*, and the *EDS1*/*PAD4* regulators were characterized. Methyl salicylate was proposed as a mobile signal in tobacco.
- **2012:** NPR1, NPR3, and NPR4 were reported to bind SA.
- **2018:** Pipecolic acid and its derivative NHP were identified as key SAR regulators. A revised model of NPR1 and NPR3/NPR4 function based on structural and genetic data was also proposed.
- **2019:** PBS3 was shown to conjugate glutamate to isochorismate, completing the plant ICS-dependent route to SA.

#### Chemical Structure and Forms

| Form | Description |
| --- | --- |
| Salicylic acid (SA) | 2-hydroxybenzoic acid, molar mass about 138.1 g/mol, pKa about 2.97 |
| Methyl salicylate (MeSA) | Volatile ester made by SA methyltransferase (BSMT1). Hydrolyzed back to SA by the esterase SABP2 |
| SA 2-O-$\beta$-glucoside (SAG) | Inactive vacuolar storage form made by UDP-glucosyltransferases such as UGT74F1 and UGT76B1 |
| SA glucose ester (SGE) | Alternative glucose conjugate |
| 2,5-DHBA, 2,3-DHBA | Hydroxylated catabolites made by SA 5-hydroxylase (S5H/DMR6) and SA 3-hydroxylase (S3H) |
| Functional analogs | Benzothiadiazole (BTH/acibenzolar-S-methyl), 2,6-dichloroisonicotinic acid (INA), and other chemical inducers of SAR |

SA is a weak acid with a pKa of about 3, so in most cell compartments it is deprotonated. The protonated form crosses membranes more readily, so acidic compartments such as the apoplast can favor SA movement across membranes (an anion-trap effect). Concentrations in the micromolar range are common in infected Arabidopsis tissue, and basal levels differ strongly among species (rice and some other species have much higher basal SA than Arabidopsis) [Inference, from published surveys].

#### Biosynthesis

**ICS pathway (main pathway in Arabidopsis)**

1. In the chloroplast, isochorismate synthase 1 (ICS1, also called SID2) converts chorismate to isochorismate. ICS1 accounts for the large majority of pathogen-induced SA in Arabidopsis.
2. The MATE-family transporter EDS5 (SID1) moves isochorismate-derived intermediates from the chloroplast to the cytosol.
3. In the cytosol, PBS3 (GH3.12), an acyl acid amido-synthetase, conjugates glutamate to isochorismate to form isochorismate-9-glutamate.
4. Isochorismate-9-glutamate breaks down to SA, either spontaneously or aided by the acyltransferase EPS1 (found in the Brassicaceae).

**PAL pathway**

- Phenylalanine is converted by phenylalanine ammonia-lyase (PAL) to *trans*-cinnamic acid, then through benzoic acid to SA. In some species, a benzoic acid 2-hydroxylase (BA2H) catalyzes the last step.
- In Arabidopsis the PAL route contributes a smaller share of SA. In other species its contribution can be larger, and the balance depends on tissue and condition [Inference, species-dependent].

```mermaid
flowchart TD
    subgraph Plastid
        CHO["Chorismate"] -->|"ICS1 (SID2)"| ISO["Isochorismate"]
    end
    ISO -->|"EDS5 (MATE transporter)"| ISOc["Isochorismate (cytosol)"]
    subgraph Cytosol
        ISOc -->|"PBS3 (GH3.12) + glutamate"| ISG["Isochorismate-9-glutamate"]
        ISG -->|"spontaneous or EPS1"| SA["Salicylic acid"]
        PHE["Phenylalanine"] -->|"PAL"| TCA["trans-cinnamic acid"]
        TCA -->|"several steps"| BA["Benzoic acid"]
        BA -->|"BA2H (species-dependent)"| SA
        SA -->|"UGT74F1 / UGT76B1"| GLUC["SAG / SGE (storage forms)"]
        SA -->|"BSMT1"| MESA["MeSA (volatile)"]
        MESA -->|"SABP2 esterase"| SA
        SA -->|"S5H/DMR6, S3H"| DHBA["2,5-DHBA / 2,3-DHBA"]
    end
    subgraph Systemic["Systemic signal branch"]
        LYS["Lysine"] -->|"ALD1"| P2C["P2C"]
        P2C -->|"SARD4"| PIP["Pipecolic acid"]
        PIP -->|"FMO1"| NHP["N-hydroxypipecolic acid (NHP)"]
    end
    NHP -.->|"promotes SA accumulation (positive feedback)"| SA
```

**Regulation of synthesis**

- Pathogen perception (pattern-triggered immunity and effector-triggered immunity) activates the lipase-like proteins EDS1 and PAD4 and helper NLR proteins (ADR1 family), which promote SA accumulation. In the Arabidopsis effector-triggered immunity model, small molecules produced by TIR-domain NLR enzymes activate EDS1–PAD4 and EDS1–SAG101 complexes. (NLRs are intracellular immune receptors, and TIR domains are an enzymatic NLR domain.)
- The transcription factors SARD1 and CBP60g induce *ICS1*, along with WRKY and TCP family members. Calmodulin-binding transcription activators (CAMTA3 and relatives) repress immune genes in uninfected tissue.
- NHP, produced from lysine through ALD1, SARD4, and FMO1, amplifies SA-pathway genes in a positive feedback loop and is a key regulator of systemic immunity.
- SA is inactivated by glucosylation (UGT74F1, UGT76B1), hydroxylation (S5H/DMR6, S3H), and methylation (BSMT1). Mutants lacking DMR6 show increased SA and resistance to downy mildew, so such genes are targets for disease-resistance breeding.

#### Perception and Signal Transduction

**Receptors**

| Protein | Family | Features |
| --- | --- | --- |
| NPR1 | BTB/POZ and ankyrin-repeat protein | Binds SA (reported affinity in the low hundreds of nM, assay-dependent). Acts mainly as a transcriptional coactivator after SA accumulation |
| NPR3, NPR4 | NPR1 paralogs | Bind SA with different affinities (NPR4 higher, NPR3 lower, spanning tens of nM to about 1 $\mu$M depending on the assay). Act as SA-regulated transcriptional repressors, and have also been described as adaptors for a CUL3 E3 ligase |

Two models describe the NPR proteins, and the details are debated. In the earlier model, NPR3 and NPR4 are adaptors of a CUL3 ubiquitin ligase that degrade NPR1 in an SA concentration-dependent manner. In the model supported by later structural and genetic data, NPR3 and NPR4 are SA-regulated corepressors of defense genes, and SA binding relieves that repression while NPR1 acts as a coactivator. NPR1 also forms SA-induced condensates that promote degradation of negative immune regulators.

**Signaling sequence**

*Low SA*

1. NPR1 is held mainly as a redox-sensitive oligomer in the cytosol, held together by intermolecular disulfide bonds, and its nuclear levels are low.
2. NPR3/NPR4 (with TGA transcription factors) repress SA-responsive promoters.

*High SA*

1. SA binds NPR1, NPR3, and NPR4. SA-linked redox changes (including reduction by thioredoxins) release NPR1 monomers, which enter the nucleus.
2. Repression by NPR3/NPR4 is relieved, and NPR1 interacts with TGA transcription factors (class II: TGA2, TGA5, TGA6) and WRKY factors.
3. Defense genes are induced, including *PR1*, *PR2* (a $\beta$-1,3-glucanase), and *PR5* (a thaumatin-like protein), together with WRKY transcription factors and secretory pathway components that support PR protein secretion.
4. NPR1 is eventually turned over by the proteasome, which limits the response.

(PR proteins are pathogenesis-related proteins, a group of secreted and intracellular defense proteins induced by infection. TGA factors are bZIP transcription factors that bind as-1-type elements in promoters.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" role="img" aria-labelledby="sa-svg-title">
<title id="sa-svg-title">Salicylic Acid Signaling Switch (svg_diagram)</title>
<rect width="800" height="480" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Salicylic Acid Signaling Switch (svg_diagram)</text>
<rect x="20" y="50" width="370" height="410" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="205" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Low SA: response repressed</text>
<rect x="85" y="98" width="240" height="38" rx="8" fill="#e0e0e0" stroke="#777777" />
<text x="205" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">NPR1 (oligomer, cytosol)</text>
<text x="205" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">little NPR1 in the nucleus</text>
<rect x="85" y="190" width="240" height="38" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="205" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">NPR3/NPR4 + TGA factors</text>
<line x1="205" y1="230" x2="205" y2="262" stroke="#c0392b" stroke-width="3" />
<line x1="185" y1="266" x2="225" y2="266" stroke="#c0392b" stroke-width="3" />
<text x="220" y="252" font-family="Arial, sans-serif" font-size="12" fill="#222222">repress</text>
<line x1="50" y1="300" x2="360" y2="300" stroke="#333333" stroke-width="4" />
<text x="205" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">PR1, PR2, PR5 promoters</text>
<text x="205" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#c0392b">SA-responsive genes OFF</text>
<rect x="410" y="50" width="370" height="410" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="595" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">High SA: response ON</text>
<circle cx="452" cy="118" r="22" fill="#8ad18a" stroke="#2d7a2d" />
<text x="452" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">SA</text>
<text x="490" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" fill="#222222">+</text>
<rect x="505" y="98" width="170" height="40" rx="8" fill="#c9a7e8" stroke="#6b3f94" />
<text x="590" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">NPR1 / NPR3 / NPR4</text>
<line x1="585" y1="140" x2="585" y2="168" stroke="#333333" stroke-width="2" marker-end="url(#arrsa)" />
<text x="600" y="159" font-family="Arial, sans-serif" font-size="12" fill="#222222">SA binding</text>
<rect x="475" y="172" width="220" height="38" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="585" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">NPR1 monomers to nucleus</text>
<line x1="585" y1="212" x2="585" y2="236" stroke="#333333" stroke-width="2" marker-end="url(#arrsa)" />
<text x="600" y="229" font-family="Arial, sans-serif" font-size="12" fill="#222222">relieves repression</text>
<rect x="475" y="240" width="220" height="38" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="585" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">NPR1 + TGA2/5/6 + WRKY</text>
<line x1="585" y1="280" x2="585" y2="304" stroke="#333333" stroke-width="2" marker-end="url(#arrsa)" />
<text x="600" y="297" font-family="Arial, sans-serif" font-size="12" fill="#222222">activates</text>
<rect x="475" y="308" width="220" height="38" rx="8" fill="#8ad18a" stroke="#2d7a2d" />
<text x="585" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">PR1, PR2, PR5 genes ON</text>
<text x="585" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">defense priming, cell death control</text>
<text x="595" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#2d7a2d">Local and systemic resistance ON</text>
</svg>

#### Systemic Acquired Resistance

SAR is a defense state in tissue distant from the infection site. It is long lasting (days to weeks), effective against a broad range of pathogens, and associated with accumulation of SA and PR gene expression in distal leaves.

1. A local infection (often one that triggers a hypersensitive response, a rapid localized cell death) generates mobile signals.
2. Candidate mobile signals include NHP, azelaic acid, glycerol-3-phosphate, lipid-transfer-related proteins (DIR1), and in tobacco MeSA. Evidence for which of these is the mobile signal, and their relative importance, differs among species and experimental systems.
3. In distal tissue, NHP and SA accumulate through ICS1, ALD1, and FMO1 induction. NPR1 is required for the transcriptional response, and the tissue is "primed" to respond faster and more strongly to a later challenge.
4. Priming is associated with chromatin changes (such as histone modifications at *WRKY* gene promoters), which may help explain the persistence of the state [Inference, since causal links are still being tested].

Airborne signals matter too. MeSA and MeJA volatiles can induce defense in neighboring plants.

#### Physiological Roles

**Pathogen defense**

- SA is central to resistance against biotrophic and hemibiotrophic pathogens, including *Pseudomonas syringae*, the oomycete *Hyaloperonospora arabidopsidis*, powdery mildews, and many viruses. SA-deficient plants (*sid2*, *eds5*, *pbs3*, *NahG*) are hypersusceptible to these pathogens.
- SA promotes the hypersensitive response and controls the extent of cell death. Mutants with excess SA show spontaneous lesions and dwarfism (for example *cpr1*, *cpr5*, *acd6*, *lsd1*).

**Development and abiotic stress**

- SA promotes leaf senescence, and SA-deficient plants show delayed senescence. SA also modulates flowering time, with effects that depend on the species and conditions.
- SA contributes to thermogenesis in inflorescences of some aroids. This is a classical early finding in the voodoo lily (*Sauromatum guttatum*).
- SA affects stomatal closure, responses to heat, cold, salinity, drought, and UV-B, and nutrient responses. The direction of effect can depend on concentration, and high exogenous SA is toxic.
- High SA levels restrict growth, so chronic SA pathway activation produces dwarfs (a growth–defense trade-off).
- SA also shapes the root microbiome and affects nodulation and mycorrhizal colonization in some species [Inference, effects vary by system].

#### Genetic and Mutant Analysis (Salicylic Acid)

| Mutant / line | Gene / lesion | Class | Phenotype |
| --- | --- | --- | --- |
| *sid2* / *eds16* | ICS1 | Biosynthesis | Strongly reduced pathogen-induced SA, enhanced susceptibility |
| *eds5* / *sid1* | EDS5 transporter | Biosynthesis | Reduced SA, enhanced susceptibility |
| *pbs3* | PBS3 (GH3.12) | Biosynthesis | Reduced SA, enhanced susceptibility to *P. syringae* |
| *NahG* transgenic | Bacterial salicylate hydroxylase | SA depletion | Cannot accumulate SA, fails SAR. Catechol product may have side effects |
| *eds1*, *pad4* | Lipase-like immune regulators | Upstream regulators | Reduced SA and effector-triggered immunity |
| *ald1*, *fmo1* | NHP biosynthesis | Systemic signaling | Impaired SAR |
| *npr1* | NPR1 | Perception | SA-insensitive, no *PR1* induction, susceptible. Not rescued by SA |
| *npr3 npr4* | NPR3, NPR4 | Perception | Elevated defense gene expression, SA-hypersensitive phenotypes (varies by allele) |
| *cpr1*, *cpr5*, *acd6* | Various | Constitutive SA response | Dwarf, high SA, constitutive *PR* expression |
| *dmr6* | SA 5-hydroxylase | Catabolism | Elevated SA, resistance to downy mildew, reduced growth |

SA-deficient mutants are rescued by SA or functional analogs (BTH), whereas *npr1* is not.

### Crosstalk Between Jasmonates and Salicylic Acid

**Antagonism and synergy**

- In Arabidopsis, SA generally suppresses JA-dependent responses. Mechanisms include cytosolic NPR1 function, the TGA-interacting glutaredoxin GRX480, WRKY70, and SA-dependent suppression of the ERF-branch regulator ORA59.
- JA signaling can in turn suppress SA, including through ANAC019, ANAC055, and ANAC072, which repress *ICS1* and activate SA-inactivating *BSMT1*.
- At low concentrations or early time points the two hormones can act synergistically, and the interaction is concentration- and time-dependent.
- Different attacker lifestyles trigger different pathways, which suggests an adaptive trade-off. Biotrophs and hemibiotrophs mainly engage SA, while necrotrophs and chewing herbivores mainly engage JA.

**Pathogen and herbivore exploitation**

- *Pseudomonas syringae* pv. *tomato* DC3000 produces coronatine, a structural mimic of JA-Ile that activates COI1. This promotes stomatal reopening and suppresses SA-dependent defense.
- Some phloem-feeding insects (for example whiteflies) induce SA signaling, which dampens JA defenses that would be more effective against them.

```mermaid
flowchart LR
    BIO["Biotrophs / hemibiotrophs"] --> SA["SA pathway (NPR1, TGA factors)"]
    NEC["Necrotrophs, wounding, chewing herbivores"] --> JA["JA-Ile pathway (COI1, JAZ)"]
    COR["Coronatine (P. syringae)"] -->|"mimics JA-Ile"| JA
    SA -->|"suppresses (GRX480, WRKY70, ORA59)"| JA
    JA -->|"suppresses (ANAC019/055/072 lower ICS1)"| SA
    JA --> MYC["MYC branch (VSP2, LOX2)"]
    JA --> ERF["ERF branch with ethylene (ORA59, PDF1.2)"]
    MYC -->|"antagonizes"| ERF
    SA --> PR["PR1, PR2, PR5"]
```

**Crosstalk with other hormones and signals**

| Signal | Interaction |
| --- | --- |
| Gibberellin | DELLA proteins bind JAZ proteins, which frees MYC2. Gibberellin-triggered DELLA degradation therefore raises JAZ availability and lowers JA output, favoring growth over defense. DELLAs also modulate the balance between SA and JA responses |
| Ethylene | Synergistic with JA in the ERF branch (EIN3/EIL1 with ORA59 and ERF1) and in necrotroph defense. Context-dependent with SA |
| Auxin | JA induces auxin biosynthesis genes in roots. Auxin and JA both contribute to stamen development (ARF6/ARF8 and MYB21/MYB24). SA can repress auxin signaling in some conditions, which contributes to growth reduction |
| Abscisic acid | MYC2 integrates ABA and JA signals, and PYL receptors can interact with MYC2. ABA antagonizes SA defense in many contexts |
| Brassinosteroids | Growth-promoting BR signaling can dampen both JA and SA defense outputs in some contexts [Inference, context-dependent] |
| Light | Phytochrome signaling and low red to far-red ratios modulate JA and SA responsiveness, for example through DELLA–JAZ interplay and effects on NPR1-linked defenses |
| Circadian clock | Both JA and SA responses are gated by the clock, so the strength of a response can vary by time of day |

### Evolution

- **Jasmonates:** JA-Ile signaling through COI1–JAZ is characterized in vascular plants. The bryophyte *Marchantia polymorpha* has COI1 and JAZ but responds to dn-OPDA derivatives and lacks JA-Ile, which supports a model in which receptor specificity shifted as the lineage diverged. OPDA-type ligands are therefore regarded as ancestral signals [Inference, based on a small number of species].
- **Salicylic acid:** ICS and PAL routes both exist in land plants. Bacteria use isochorismate pyruvate lyase for SA production, an enzyme not found in plants, so the plant route is independent. NPR1-like proteins occur across land plants, but the SA receptor role is best characterized in angiosperms [Inference, other lineages less studied].
- **Microbial interplay:** Many microbes make, degrade, or manipulate SA and JA signaling. Bacterial *NahG*-type enzymes degrade SA, and some pathogens produce coronatine or other JA mimics.

### Experimental Methods

**Quantification**

- LC–MS/MS with stable-isotope-labeled internal standards (for example deuterated JA and JA-Ile, and $^{13}\mathrm{C}_6$-SA) is the standard approach. Both free and conjugated forms (SAG, SGE, JA-Ile and its oxidized forms) can be measured.
- GC–MS is used for volatile forms (MeJA, MeSA).
- Genetically encoded biosensors such as Jas9-VENUS report JA-Ile-triggered degradation of a JAZ degron fusion in living tissue.

**Assays and reporters**

- Root-growth inhibition on MeJA and seedling hypocotyl or cotyledon assays for JA signaling mutants.
- Marker gene qPCR: *VSP2*, *LOX2*, *JAZ10*, *PDF1.2* (JA); *PR1*, *PR2*, *PR5*, *ICS1* (SA). Promoter reporters (for example *PR1::GUS* and *JAZ10::LUC*) allow spatial analysis.
- Pathogen growth assays: *P. syringae* colony-forming units, *H. arabidopsidis* sporulation, and *B. cinerea* lesion size.
- Insect feeding assays (larval weight gain for caterpillars such as *Spodoptera* or *Trichoplusia*).
- Protein interaction assays (yeast two-hybrid, split-luciferase, co-immunoprecipitation, in vitro ubiquitination of JAZ), ChIP-seq for MYC2 and TGA binding sites.
- Electrolyte leakage assays for cell death, and trypan blue staining for lesions.

**Chemical tools and typical working concentrations** (laboratory ranges, which vary by species and tissue)

| Tool | Target or action | Typical use |
| --- | --- | --- |
| Methyl jasmonate (MeJA) | Applied JA source | Roughly 10 to 100 $\mu$M in media or sprays, or vapor treatment |
| Coronatine (COR) | COI1 agonist, much higher affinity than JA-Ile | Nanomolar to low micromolar |
| Phenidone, BHAM | Lipoxygenase inhibitors | Reduce JA biosynthesis |
| Jarin-1 | JAR1 inhibitor | Blocks JA-Ile formation |
| Salicylic acid | Applied SA | Often 0.1 to 1 mM, and high doses can be phytotoxic |
| Benzothiadiazole (BTH), INA | SA functional analogs that induce SAR | Tens to hundreds of $\mu$M |
| *NahG* | Degrades SA | Transgenic SA depletion |
| Probenazole, tiadinil | Chemical SAR inducers | Used in rice and other crops |

### Quantitative Modeling

**Ligand binding to the COI1–JAZ receptor**

For a simple one-site model, the fraction of receptor complex occupied by ligand $L$ with dissociation constant $K_d$ is:

$$\theta = \frac{[L]}{K_d + [L]}$$

Coronatine binds the co-receptor with much higher affinity than JA-Ile, so a lower dissociation constant means a larger fraction occupied at the same concentration.

**Example: Receptor Occupancy for JA-Ile and Coronatine**

The dissociation constants are illustrative and arbitrary (not measured data).

```python
Kd = {"JA-Ile": 1.0, "coronatine": 0.05}   # uM, illustrative values
ligand = [0.01, 0.1, 1.0, 10.0]            # uM

print(f"{'ligand (uM)':>12} {'JA-Ile':>9} {'coronatine':>11}")
for L in ligand:
    row = [L / (Kd[n] + L) for n in Kd]
    print(f"{L:12.2f} {row[0]:9.2%} {row[1]:11.2%}")
```

**Output**



```
 ligand (uM)    JA-Ile  coronatine
        0.01     0.99%      16.67%
        0.10     9.09%      66.67%
        1.00    50.00%      95.24%
       10.00    90.91%      99.50%
```

A higher-affinity mimic occupies the receptor at concentrations where the natural ligand barely does. This is the quantitative logic behind coronatine's ability to hijack JA signaling at low doses. Real receptor binding involves the JAZ degron and the inositol polyphosphate cofactor, so a one-site model is a simplification.

**Mutual antagonism between SA and JA outputs**

A conceptual model with mutual repression of the two pathway activities $S$ (SA output) and $J$ (JA output) is:

$$\frac{dS}{dt}=\frac{a_S}{1+(J/K_J)^{n}}-k_S S$$



$$\frac{dJ}{dt}=\frac{a_J}{1+(S/K_S)^{n}}-k_J J$$

Here $a$ terms are maximal production rates, $K$ terms are half-repression constants, $k$ terms are decay rates, and $n$ is a cooperativity coefficient. When mutual repression is strong and cooperative enough, such systems can show switch-like behavior in which one pathway dominates [Inference, conceptual model of network behavior and not a fitted plant model]. At steady state, JA output as a function of SA level is:

$$J_{ss}=\frac{a_J/k_J}{1+(S/K_S)^{n}}$$

**Example: SA-Dependent Suppression of JA Output**

The parameters are illustrative (not measured data). JA output is in arbitrary units.

```python
aJ_over_kJ = 10.0   # maximal JA output (arbitrary units)
K_S, n = 1.0, 2     # half-repression constant and Hill coefficient

print(f"{'SA level':>9} {'JA output':>10}")
for S in (0.0, 0.5, 1.0, 2.0, 4.0):
    J = aJ_over_kJ / (1 + (S / K_S) ** n)
    print(f"{S:9.1f} {J:10.2f}")
```

**Output**



```
 SA level  JA output
      0.0      10.00
      0.5       8.00
      1.0       5.00
      2.0       2.00
      4.0       0.59
```

Output falls to half at $S=K_S$ and is strongly suppressed at higher SA. Real tissues add time dependence, spatial gradients, synergy at low doses, and the different JA branches, which this model leaves out.

### Agricultural and Biotechnological Applications

- **Chemical SAR inducers:** BTH (acibenzolar-S-methyl), probenazole, and tiadinil are used as plant activators that induce resistance without direct antimicrobial action. Probenazole is widely used against rice blast. Protection is partial, depends on timing and crop, and can carry a yield or growth cost.
- **JA-based treatments:** Exogenous JA or MeJA can induce herbivore resistance and secondary metabolite production, and are explored for resistance priming and for boosting metabolite yield in cell culture. Results vary and growth costs can occur.
- **Genetic strategies:** Overexpression of *NPR1* confers broad-spectrum resistance in several species, often with growth or fitness costs unless expression is controlled. Knocking out SA-inactivating genes such as *DMR6* produces disease-resistant lines. Manipulating *JAZ* or *MYC* genes can alter herbivore resistance and secondary metabolism.
- **Volatile-mediated protection:** Herbivore-induced volatiles that recruit natural enemies are used in integrated pest management concepts [Inference, field effectiveness varies].
- **Postharvest:** MeJA, SA, and related compounds have been tested to reduce chilling injury and decay in fruit, with outcomes that depend on species, dose, and timing.
- **Medicine connection:** Aspirin and other salicylates were developed from willow-derived compounds, but plant SA signaling and human pharmacology are separate processes.

### Common Misconceptions

- **"Jasmonic acid itself is the receptor ligand."** The main bioactive ligand is JA-Ile, a conjugate made by JAR1.
- **"JA and SA are always antagonistic."** Antagonism is common but depends on concentration, timing, tissue, and species. Synergy is also reported.
- **"JA is only a defense hormone."** It is also required for male fertility in Arabidopsis, and it affects root growth, senescence, and secondary metabolism.
- **"SA is a single-pathway signal through NPR1 only."** NPR3 and NPR4 are also SA-binding proteins, and NPR1-independent SA responses exist.
- **"SAR is carried by a single mobile signal."** Multiple candidates exist (including NHP, azelaic acid, glycerol-3-phosphate, and MeSA), and their relative importance varies.
- **"Aspirin is the plant hormone."** Aspirin (acetylsalicylic acid) is synthetic. SA is the plant hormone.
- **"All plants make SA by the same route."** The ICS route dominates pathogen-induced SA in Arabidopsis, but the PAL route and ICS route contribute differently across species.
- **"COI1 is the only JA-related receptor."** COI1 is the established JA-Ile receptor. OPDA and dn-OPDA also have COI1-independent activity.
- **"Activating defense is free."** Both pathways reduce growth when strongly or constitutively active.

**Conclusion**

Jasmonates and salicylic acid are complementary defense hormones with distinct chemistry, biosynthesis, and signaling logic. JA-Ile is produced in a chloroplast–peroxisome–cytosol pathway and acts as a molecular glue that triggers COI1-dependent degradation of JAZ repressors, freeing MYC and ethylene-linked transcription factors. SA is produced mainly through ICS1 and PBS3 in Arabidopsis and perceived by NPR1, NPR3, and NPR4, which together reprogram transcription, establish PR gene expression, and support systemic acquired resistance with NHP as a key regulator. Cross-regulation between the two lets plants favor the pathway matched to the attacker, and attackers such as *P. syringae* exploit it with mimics like coronatine. Integration with gibberellin, ethylene, auxin, ABA, brassinosteroid, and light signaling sets the balance between growth and defense, and applications in crop protection depend on tuning that balance through plant activators, targeted genetic changes, or controlled induction.

**Related Topics**

- Ubiquitin–proteasome system and SCF E3 ligases in plant hormone signaling
- DELLA proteins and the gibberellin–jasmonate growth–defense trade-off
- Ethylene signaling and the ERF branch of JA responses
- Plant innate immunity: pattern-triggered and effector-triggered immunity
- NLR immune receptors and the EDS1–PAD4–SAG101 modules
- Systemic acquired resistance and pipecolic acid/NHP signaling
- Herbivore-induced plant volatiles and indirect defense
- Plant secondary metabolism: glucosinolates, alkaloids, and terpenoids
- Wound signaling: electrical, calcium, and glutamate receptor-like channel signals
- Chemical plant activators and resistance priming in crop protection