## Auxin

<syllabot_broad_topic/>

### Overview

A **plant hormone** is a small signaling molecule that is made in one place, acts at very low concentrations, and coordinates growth and development, often in tissues away from its site of synthesis. **Auxin** (Greek *auxein*, "to grow") was the first plant hormone discovered. It is a major regulator of cell expansion, cell division, organ initiation, vascular patterning, tropisms, and responses to light, gravity, and nutrients.

The main natural auxin is **indole-3-acetic acid (IAA)**. Its effects depend on four coupled processes:

- **Biosynthesis** from the amino acid tryptophan (and by less well-defined routes).
- **Conjugation and catabolism**, which store, inactivate, or degrade IAA.
- **Directional cell-to-cell transport**, called **polar auxin transport**, which is a distinctive feature of auxin among plant hormones.
- **Perception and signaling**, through a nuclear co-receptor system that controls gene transcription, plus faster non-transcriptional responses.

**Key Points**

- IAA is a weak organic acid (pKa about 4.75). Its protonation state depends on the pH of the compartment, which underlies the chemiosmotic model of polar transport.
- Local auxin concentration is set by synthesis, conjugation, degradation, and transport together. Concentration peaks, called **auxin maxima**, mark sites of organ initiation and stem-cell niches.
- PIN-FORMED (PIN) efflux carriers are positioned on specific faces of the cell. This produces directional flow and underlies tropisms, phyllotaxis, vascular patterning, and embryo axis formation.
- In the nuclear pathway, auxin acts as a **molecular glue** between a TIR1/AFB F-box protein and an Aux/IAA repressor. The repressor is then degraded, which frees AUXIN RESPONSE FACTOR (ARF) transcription factors.
- Responses are tissue- and dose-dependent. Roots and shoots differ in sensitivity by orders of magnitude, and supra-optimal auxin inhibits growth.
- Synthetic auxins (2,4-D, NAA, dicamba, picloram) are used as herbicides, rooting agents, and fruit-set regulators.
- Numerical values below (concentrations, velocities, half-lives) are representative and vary with species, tissue, method, and conditions.

### Historical Development

| Period | Contribution |
| --- | --- |
| 1880 | Charles and Francis Darwin showed that the coleoptile tip of grasses perceives light and sends a signal to the growing zone below. |
| 1913 | Boysen-Jensen showed that the signal passes through a gelatin block but not through mica, so it is a diffusible chemical. |
| 1919 | Paál showed that a tip placed off-center on a decapitated coleoptile causes curvature in the dark, so asymmetric distribution of the signal causes bending. |
| 1926–1928 | Went collected the substance in agar blocks and developed the *Avena* curvature test, which quantified auxin activity. |
| 1930s | Kögl, Haagen-Smit, and Thimann identified IAA chemically as a natural plant auxin. |
| 1933 | Thimann and Skoog showed that auxin can replace the apical bud's inhibition of lateral buds (apical dominance). |
| 1957 | Skoog and Miller showed that the auxin to cytokinin ratio controls root versus shoot regeneration in tissue culture. |
| 1970–1971 | Rayle and Cleland, and Hager, formulated the acid growth hypothesis. |
| 1974–1975 | Rubery and Sheldrake, and Raven, formulated the chemiosmotic model of polar transport. |
| 1998–2007 | TIR1 was identified as an auxin receptor (Dharmasiri et al. and Kepinski and Leyser, 2005). Aux/IAA degradation was demonstrated (Gray et al., 2001). The TIR1–auxin–Aux/IAA crystal structure was solved (Tan et al., 2007). |
| 2001–2011 | The YUCCA and TAA1 biosynthetic pathway was defined (Zhao et al. 2001, Stepanova et al. 2008, Tao et al. 2008, Mashiguchi et al. 2011, Won et al. 2011). |
| 2012 onward | Ratiometric and degradation-based biosensors (DII-VENUS, R2D2) enabled visualization of auxin distribution (Brunoud et al. 2012, Liao et al. 2015). |
| 2022 | Cryo-EM structures of PIN auxin transporters were reported. |

### Chemistry and Classes of Auxin

IAA has formula C₁₀H₉NO₂ and molecular mass about 175.2 g mol⁻¹. It consists of an indole ring joined to an acetic acid side chain. It is light-sensitive and can be oxidized by peroxidases and photo-oxidation, so stock solutions are kept cold and dark.

**Structure–activity requirements.** Active auxins generally have:

- An aromatic ring system, which is planar.
- A carboxylic acid group (or a group converted to one in the plant), which is negatively charged at cytosolic pH.
- A defined spacing between the ring and the carboxyl, with a partial positive charge on the ring about 0.5 nm from the negative charge (classical Porter and Thimann model).

| Class | Compounds | Notes |
| --- | --- | --- |
| Natural | **IAA** | Main endogenous auxin. Polar transported. |
| Natural | 4-chloroindole-3-acetic acid (4-Cl-IAA) | Found in seeds of some legumes (for example pea). Potent. |
| Natural | Phenylacetic acid (PAA) | Widespread. Weaker activity and not strongly polar transported. |
| Natural precursor/storage | Indole-3-butyric acid (IBA) | Converted to IAA by peroxisomal β-oxidation. Widely used for rooting. |
| Synthetic (naphthalene) | 1-naphthaleneacetic acid (NAA) | Enters cells largely by diffusion and is exported by efflux carriers. |
| Synthetic (phenoxy) | 2,4-dichlorophenoxyacetic acid (2,4-D), MCPA | Selective broadleaf herbicides. 2,4-D is taken up by influx carriers and is a poor efflux substrate. |
| Synthetic (benzoate) | Dicamba | Herbicide. |
| Synthetic (pyridine/quinoline carboxylates) | Picloram, clopyralid, triclopyr, aminopyralid, quinclorac | Herbicides. Picloram is preferentially perceived by the AFB4/AFB5 receptors. |
| Synthetic (arylpicolinates) | Halauxifen-methyl, florpyrauxifen-benzyl | Newer herbicides. |

### Biosynthesis

IAA is made mainly from **L-tryptophan (Trp)**. Trp-independent synthesis also occurs. The pathway network differs among species.

```mermaid
flowchart TD
    TRP["L-Tryptophan"] -->|"TAA1, TAR1, TAR2 aminotransferases"| IPYA["Indole-3-pyruvic acid (IPyA)"]
    IPYA -->|"YUCCA flavin monooxygenases, NADPH and O2"| IAA["IAA"]
    IPYA -->|"VAS1 reverses the reaction"| TRP
    TRP -->|"CYP79B2 and CYP79B3"| IAOX["Indole-3-acetaldoxime (IAOx)"]
    IAOX -->|"CYP71A13"| IAN["Indole-3-acetonitrile (IAN)"]
    IAN -->|"NIT1 to NIT3 nitrilases"| IAA
    IAOX -->|"Side branches"| SEC["Indole glucosinolates and camalexin"]
    TRP -->|"Decarboxylation"| TAM["Tryptamine (TAM)"]
    TAM -.->|"Route less certain in Arabidopsis"| IAA
    IGP["Indole-3-glycerol phosphate"] -.->|"Trp-independent route, steps unresolved"| IAA
```

#### The Main IPyA Pathway

1. **Trp → IPyA.** The aminotransferases TRYPTOPHAN AMINOTRANSFERASE OF ARABIDOPSIS 1 (TAA1, also known as SAV3, WEI8, and TIR2) and TAA1-RELATED 1 and 2 (TAR1, TAR2) transfer the amino group of Trp to an α-keto acid acceptor. IPyA is chemically unstable.
2. **IPyA → IAA.** The **YUCCA (YUC)** flavin-containing monooxygenases (eleven genes in Arabidopsis) catalyze oxidative decarboxylation using NADPH and O₂. This step is generally considered rate-limiting.
3. **Reversal and control.** REVERSAL OF *sav3* PHENOTYPE 1 (VAS1) converts IPyA back to Trp and so limits auxin production.

Genetic evidence supports a central role:

- Overexpression of YUC genes (for example *yuc1-D*, "yucca") increases IAA and gives long hypocotyls, epinastic leaves, and apical dominance defects.
- Multiple *yuc* mutants (for example *yuc1 yuc2 yuc4 yuc6*) and *taa1 tar2* mutants lack normal vascular tissue and floral organs.

#### Other Routes

- **IAOx pathway** (mainly Brassicaceae): Trp → IAOx → IAN → IAA. IAOx is also a precursor for glucosinolates and camalexin.
- **Tryptamine (TAM) route:** reported in some species. Its contribution in Arabidopsis is less certain.
- **Indole-3-acetamide (IAM) route:** the main route in several plant-associated bacteria (*iaaM* and *iaaH* genes). It is present at low levels in some plants.
- **Trp-independent route:** labeling studies suggest that some IAA derives from indole or indole-3-glycerol phosphate. The enzymes involved are not fully resolved.

#### Sites and Regulation

- Auxin is made in young leaves, shoot apical meristems, developing seeds and fruits, root tips, and other tissues. It is not made only at the shoot tip. Local synthesis in specific cells is important for patterning, and different YUC genes are expressed in different tissues.
- Transcription of TAA1 and YUC genes responds to light quality, temperature, other hormones, and developmental signals (see the sections on crosstalk and environmental regulation).
- Some YUC proteins are cytosolic and others are associated with the endoplasmic reticulum membrane.

### Conjugation, Storage, and Catabolism

| Process | Enzymes | Products | Fate |
| --- | --- | --- | --- |
| Amide conjugation (irreversible, catabolic) | Group II GH3 amido synthetases | IAA-Asp, IAA-Glu | Further oxidized, then removed from the active pool |
| Amide conjugation (reversible storage) | Group II GH3 enzymes. Amidohydrolases (ILR1, IAR3, ILL2) reverse the reaction | IAA-Ala, IAA-Leu, IAA-Phe | Hydrolyzed back to free IAA |
| Oxidation | DIOXYGENASE FOR AUXIN OXIDATION 1 (DAO1) | 2-oxindole-3-acetic acid (oxIAA) | Inactive, may be glucosylated |
| Ester conjugation | UDP-glucosyltransferases (for example UGT84B1) | IAA-glucose | Storage |
| Methylation | IAA CARBOXYL METHYLTRANSFERASE 1 (IAMT1) | Methyl-IAA | Inactive until hydrolyzed by methylesterases |
| IBA conversion | Peroxisomal β-oxidation (IBR1, IBR3, IBR10, ECH2) | IAA | Supplies IAA in specific tissues such as roots |

- Free IAA is often a small fraction of total IAA. Conjugates can exceed free IAA several-fold.
- Many GH3 genes are themselves auxin-induced, so conjugation provides **negative feedback** that buffers auxin levels.
- Conjugate hydrolysis during seed germination can supply free IAA to the seedling.

### Transport

#### Two Modes of Transport

1. **Long-distance, non-polar transport in the phloem.** IAA made in mature leaves moves with the bulk flow of phloem sap toward sinks such as roots. This is relatively fast.
2. **Polar, cell-to-cell transport** through parenchyma and other living tissue, using membrane carriers. Typical velocities are about 5–20 mm h⁻¹, which is slower than phloem flow but much faster than diffusion. This mode creates local gradients and directional signals.

#### Chemiosmotic Model of Polar Transport

The **apoplast** is the continuum of cell walls and intercellular spaces outside the plasma membrane. It is kept acidic (about pH 5.5) by the **plasma membrane H⁺-ATPase**, which pumps protons out of the cell. The cytosol is near pH 7.2. IAA is a weak acid with pKa about 4.75. The model has these elements:

- In the acidic wall, a significant fraction of IAA is **protonated (IAAH)**, which is neutral and lipophilic enough to cross the plasma membrane by diffusion.
- In the near-neutral cytosol, almost all IAA is deprotonated as the anion **IAA⁻**, which cannot readily cross the membrane. IAA is therefore "trapped" and accumulates.
- Influx carriers (AUX1/LAX) add active uptake.
- IAA⁻ leaves the cell only through **efflux carriers**. If these are located at one end of the cell (for example the basal end), net transport is directional.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 490" width="900" height="490" role="img" aria-labelledby="atT atD">
<title id="atT">Chemiosmotic Polar Auxin Transport (svg_diagram)</title>
<desc id="atD">Two vertically stacked plant cells separated by a cell wall. IAA anions leave the upper cell through basal PIN efflux carriers, are partly protonated in the acidic wall, and re-enter the lower cell through AUX1/LAX carriers or by diffusion of the neutral form.</desc>
<rect x="0" y="0" width="900" height="490" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Chemiosmotic Polar Auxin Transport (svg_diagram)</text>
<line x1="45" y1="95" x2="45" y2="405" stroke="#333333" stroke-width="3" marker-end="url(#atA)" />
<text x="45" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#333333">Apical</text>
<text x="45" y="424" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#333333">Basal</text>
<rect x="260" y="222" width="360" height="36" fill="#fff3e0" stroke="#ef6c00" stroke-dasharray="5 3" />
<rect x="280" y="80" width="320" height="140" rx="10" fill="#e8f5e9" stroke="#2e7d32" stroke-width="3" />
<rect x="280" y="260" width="320" height="140" rx="10" fill="#e8f5e9" stroke="#2e7d32" stroke-width="3" />
<text x="70" y="245" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#bf360c">Wall: IAA⁻ + H⁺ ⇌ IAAH</text>
<text x="632" y="245" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#bf360c">Apoplast (wall), pH ≈ 5.5</text>
<text x="440" y="112" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#1b5e20">Cytosol, pH ≈ 7.2</text>
<text x="440" y="132" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1b5e20">Mostly IAA⁻ (ion trapping)</text>
<text x="440" y="330" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#1b5e20">Cytosol, pH ≈ 7.2</text>
<text x="440" y="350" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1b5e20">IAA⁻ trapped, exported at basal PIN</text>
<rect x="360" y="72" width="36" height="16" rx="4" fill="#1565c0" />
<line x1="378" y1="40" x2="378" y2="110" stroke="#333333" stroke-width="3" marker-end="url(#atA)" />
<text x="388" y="52" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">IAA from apical cell</text>
<text x="404" y="70" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1565c0">AUX1/LAX</text>
<rect x="500" y="212" width="36" height="16" rx="4" fill="#ef6c00" />
<line x1="518" y1="165" x2="518" y2="238" stroke="#333333" stroke-width="3" marker-end="url(#atA)" />
<text x="528" y="186" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">IAA⁻</text>
<text x="544" y="224" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#e65100">PIN efflux (basal)</text>
<rect x="360" y="252" width="36" height="16" rx="4" fill="#1565c0" />
<line x1="378" y1="236" x2="378" y2="300" stroke="#333333" stroke-width="3" marker-end="url(#atA)" />
<text x="372" y="292" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1565c0">AUX1/LAX</text>
<line x1="450" y1="236" x2="450" y2="300" stroke="#1565c0" stroke-width="3" stroke-dasharray="6 4" marker-end="url(#atA)" />
<text x="458" y="292" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1565c0">IAAH diffusion</text>
<rect x="500" y="392" width="36" height="16" rx="4" fill="#ef6c00" />
<line x1="518" y1="372" x2="518" y2="452" stroke="#333333" stroke-width="3" marker-end="url(#atA)" />
<text x="528" y="440" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">to next cell</text>
<text x="544" y="404" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#e65100">PIN efflux (basal)</text>
<rect x="594" y="140" width="12" height="34" rx="3" fill="#6a1b9a" />
<line x1="575" y1="157" x2="650" y2="157" stroke="#6a1b9a" stroke-width="3" marker-end="url(#atA)" />
<text x="656" y="161" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#6a1b9a">H⁺ out</text>
<text x="612" y="132" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#6a1b9a">PM H⁺-ATPase</text>
<rect x="650" y="290" width="235" height="110" rx="6" fill="#f5f5f5" stroke="#9e9e9e" />
<text x="662" y="312" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#222222">Chemiosmotic basis</text>
<text x="662" y="332" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Wall pH 5.5: about 15% IAAH</text>
<text x="662" y="350" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Cytosol pH 7.2: about 0.35% IAAH</text>
<text x="662" y="368" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Equilibrium cytosol : wall</text>
<text x="662" y="386" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">total IAA about 43 : 1</text>
<rect x="250" y="462" width="14" height="10" fill="#ef6c00" />
<text x="270" y="471" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">PIN efflux carrier</text>
<rect x="390" y="462" width="14" height="10" fill="#1565c0" />
<text x="410" y="471" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">AUX1/LAX influx carrier</text>
<rect x="590" y="462" width="14" height="10" fill="#6a1b9a" />
<text x="610" y="471" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">PM H⁺-ATPase</text>
</svg>

The model explains why IAA shows polar transport while NAA behaves differently. NAA is more lipophilic, enters largely by diffusion, and is a good efflux substrate. 2,4-D depends on influx carriers and is a poor substrate for efflux, so it accumulates in cells. The thermodynamics of efflux (the electrical gradient opposes anion export, so the high cytosolic IAA⁻ concentration contributes) and carrier regulation are active research topics.

#### Carrier Families

| Carrier | Family | Direction and energy | Localization and notes |
| --- | --- | --- | --- |
| AUX1, LAX1–LAX3 | AUX/LAX (amino acid permease-like) | Influx, H⁺ symport | AUX1 in root epidermis, lateral root cap, and protophloem. LAX3 in cells overlying lateral root primordia. |
| PIN1, PIN2, PIN3, PIN4, PIN7 | "Long" PIN | Efflux, secondary active transport | Polar on the plasma membrane. PIN1 is basal in the stele and PIN2 is apical in root epidermis. |
| PIN5, PIN8 | "Short" PIN | Intracellular | Mainly endoplasmic reticulum. Regulate intracellular auxin distribution. |
| PILS (PIN-LIKES) | PIN-related | ER-localized | Limit nuclear auxin availability by ER compartmentation. |
| ABCB1, ABCB19 | ABC transporter (B subfamily) | Efflux, ATP-driven | Largely non-polar. Interact with PINs and the immunophilin-like TWD1. |
| ABCB4, ABCB21 | ABC transporter | Influx or efflux depending on concentration | Root hairs and epidermis. |
| ABCG36, ABCG37 | ABC transporter (G subfamily) | Efflux | Export IBA and other compounds. |
| NRT1.1/NPF6.3 | Nitrate transporter | Auxin transport reported | Links nitrate status to auxin distribution. |
| WAT1 | Vacuolar transporter | Vacuolar auxin transport | Affects cell wall and growth. |

Cryo-EM structures of PIN proteins (PIN1, PIN3, and PIN8, reported in 2022) show an elevator-type transporter fold. The inhibitor NPA binds within the substrate-binding region.

#### Establishing and Regulating Polarity

- PIN proteins are **continually recycled** between the plasma membrane and endosomes by clathrin-mediated endocytosis, and delivered back to the membrane by the ARF-GEF GNOM. Brefeldin A (BFA) blocks this recycling.
- The kinase **PINOID (PID)** and related WAG kinases phosphorylate the PIN hydrophilic loop. PROTEIN PHOSPHATASE 2A (PP2A) reverses this. The phosphorylation state helps determine apical versus basal targeting.
- D6 PROTEIN KINASE phosphorylation increases PIN transport activity.
- Auxin itself regulates PIN transcription and trafficking, which creates feedback loops.
- Light, gravity, and mechanical forces change PIN localization (see the sections on tropisms).

#### Canalization and Self-Organizing Models

Sachs's **canalization hypothesis** (1969) proposes that auxin flux through a cell reinforces the capacity of that cell to transport auxin in the same direction. Files of high-flux cells then differentiate into vascular strands. Two computational classes of models, "with-the-flux" and "up-the-gradient", describe how cell polarity could follow flux or concentration differences. They have been used to explain vein formation and phyllotaxis, and their relative importance in real tissues is debated.

#### Transport Inhibitors

- **NPA** (1-N-naphthylphthalamic acid) and TIBA inhibit efflux.
- **BFA** disrupts vesicle trafficking and PIN recycling.
- **1-NOA** inhibits influx carriers. 2,4-D is a good influx-carrier substrate and NAA mainly enters by diffusion, so these two help separate carrier-dependent from carrier-independent uptake.

#### Representative Tissue Transport Patterns

| Tissue | Dominant polarity |
| --- | --- |
| Stems, hypocotyls | Shoot-to-root (basipetal), in vascular parenchyma and cambium |
| Root central cylinder | Toward the root tip (acropetal), with PIN1 basal |
| Root epidermis and cortex | Toward the shoot (basipetal or "shootward"), with PIN2 apical, forming the reflux loop |
| Root cap columella | PIN3 and PIN7 redistribute auxin laterally in gravistimulation |
| Shoot apical meristem epidermis | PIN1 polarity points toward incipient primordia |

### Perception and Signaling

#### The Nuclear TIR1/AFB Pathway

The pathway has four components.

- **TIR1/AFB receptors.** TRANSPORT INHIBITOR RESPONSE 1 (TIR1) and AUXIN SIGNALING F-BOX 1–5 (AFB1–AFB5) are **F-box proteins**, which are the substrate-recognition subunits of **SCF** (Skp1–Cullin–F-box) **E3 ubiquitin ligases**. An E3 ligase attaches ubiquitin chains to target proteins, marking them for destruction by the **26S proteasome**.
- **Aux/IAA proteins** (29 in Arabidopsis) are transcriptional repressors. They have four domains. Domain I carries an EAR motif that recruits the co-repressor TOPLESS (TPL). **Domain II** is the **degron** that binds TIR1/AFB with auxin. Domains III and IV form a PB1 interaction module that binds ARFs.
- **ARFs** (23 in Arabidopsis) are transcription factors. They contain a DNA-binding domain that recognizes **auxin response elements (AuxREs)** with a core TGTC motif (the TGTCTC element was first described, and TGTCGG is a high-affinity variant bound by several ARFs). Class A ARFs (ARF5/MONOPTEROS, ARF6, ARF7, ARF8, ARF19) act mainly as activators. Other ARFs act mainly as repressors.
- **TOPLESS (TPL)** is a co-repressor that recruits histone-modifying enzymes and keeps chromatin in a repressed state.

```mermaid
flowchart TD
    subgraph LOW["Low auxin"]
        L1["Aux/IAA binds ARF through PB1 domains"] --> L2["TOPLESS co-repressor recruited, chromatin repressed"]
        L2 --> L3["Auxin-response genes off"]
    end
    subgraph HIGH["High auxin"]
        H1["Auxin binds TIR1/AFB pocket and stabilizes contact with Aux/IAA degron"] --> H2["SCF TIR1/AFB ubiquitinates Aux/IAA"]
        H2 --> H3["26S proteasome degrades Aux/IAA"]
        H3 --> H4["ARF released, transcription activated"]
        H4 --> H5["Early genes: Aux/IAA, GH3, SAUR, LBD"]
        H5 -->|"Negative feedback"| L1
    end
```

#### Auxin as Molecular Glue

The crystal structure (Tan et al., 2007) shows that IAA binds at the bottom of a pocket in the leucine-rich-repeat domain of TIR1. The pocket also contains **inositol hexakisphosphate (InsP₆)** as a structural cofactor. Auxin fills the pocket and presents a hydrophobic surface that increases the affinity of the Aux/IAA degron peptide for TIR1. The hormone therefore does not cause a large conformational change. It stabilizes a protein–protein interaction.

TIR1/AFB and Aux/IAA proteins act as **co-receptors**. Different TIR1/AFB–Aux/IAA pairs have different auxin affinities, and this provides a way to tune sensitivity. Aux/IAA protein half-lives range from minutes to about an hour or more, and auxin shortens them.

#### Early Response Genes

- **Aux/IAA** genes, which provide negative feedback.
- **GH3** genes, which conjugate IAA.
- **SAUR** (SMALL AUXIN UP RNA) genes, which promote cell expansion.
- **LBD** genes (for example LBD16, LBD18, LBD29), which drive lateral root and callus formation.

#### Rapid and Non-Transcriptional Responses

Some auxin effects happen in seconds to minutes, which is too fast for transcription and translation.

- **Acid growth.** SAUR proteins inhibit PP2C-D phosphatases. These phosphatases normally dephosphorylate the penultimate threonine of plasma membrane H⁺-ATPases, so SAUR action keeps the ATPases active. Apoplast acidification activates cell wall-loosening proteins such as **expansins**, and turgor-driven cell expansion follows. The cell-surface kinases TRANSMEMBRANE KINASE 1 (TMK1) and related proteins have also been reported to promote H⁺-ATPase phosphorylation in response to auxin.
- **AFB1.** AFB1 is implicated in rapid, non-transcriptional root growth inhibition and in gravitropic responses. An adenylate cyclase activity of TIR1/AFB proteins has been reported, and its role is still being evaluated.
- **Ion fluxes.** Rapid membrane depolarization and Ca²⁺ influx (involving the channel CNGC14) have been reported in roots.
- **ABP1.** AUXIN BINDING PROTEIN 1 was long proposed as a cell-surface receptor. Its role is contested, because a knockout allele lacking the protein (Gao et al., 2015) lacked the strong phenotypes previously attributed to it.

### Auxin Distribution, Gradients, and Maxima

Cells interpret not only the concentration of auxin but also the context, including the set of Aux/IAA and ARF proteins they express.

- **Auxin maxima** form at the root tip (quiescent center and columella initials), at sites of lateral organ initiation, in the hypophysis during embryogenesis, in developing vascular strands, and in the stigma and ovule.
- In roots, the **PLETHORA (PLT)** transcription factors form gradients that depend on auxin and together with it define the stem-cell niche and meristem size.
- Auxin responses can be non-monotonic. Moderate auxin promotes elongation and high auxin inhibits it, and the optimum differs for each organ.

**Visualization tools**

| Tool | Principle | Caution |
| --- | --- | --- |
| DR5 reporters (DR5::GUS, DR5::GFP, DR5::VENUS) | Synthetic promoter of inverted AuxRE repeats drives a reporter | Reports transcriptional output of ARF activity, not auxin concentration directly |
| DII-VENUS | A fusion of the Aux/IAA degron domain to VENUS, degraded in response to auxin | Fluorescence decreases when auxin signaling increases. Depends on TIR1/AFB abundance |
| R2D2 and qDII | Ratiometric versions (DII-VENUS normalized to a stable reference) | Improved quantification of auxin input |
| FRET biosensor (AuxSen) | Conformational biosensor from a bacterial tryptophan repressor | Direct reporting of auxin concentration |
| LC–MS/MS of dissected tissue | Isotope-dilution quantification | Sample size and sampling stress can be limiting |

### Physiological and Developmental Roles

| Process | Auxin function | Selected components |
| --- | --- | --- |
| Cell elongation | Acid growth plus gene regulation | SAURs, PP2C-D, H⁺-ATPases, expansins |
| Phototropism | Lateral auxin redistribution | Phototropins, NPH3, PIN3, ABCB19 |
| Gravitropism | Asymmetric flux across the organ | PIN3, PIN7, PIN2, AUX1 |
| Apical dominance | Indirect inhibition of axillary buds | Strigolactones, cytokinin, sugars, BRC1 |
| Root development | Stem-cell niche, lateral roots, root hairs | PLTs, ARF7/ARF19, IAA14, LBD16 |
| Embryogenesis | Axis formation, cotyledons, root pole | MP/ARF5, BODENLOS/IAA12, PIN1, PIN7 |
| Organ initiation (phyllotaxis) | Auxin maxima mark primordium sites | PIN1, MP, PID |
| Vascular patterning | Canalization and procambium formation | PIN1, MP, ATHB8 |
| Flower and fruit | Organ identity and growth, fruit set | ARF6, ARF8, ETTIN/ARF3 |
| Abscission | Delays abscission, interacts with ethylene | Auxin gradient across abscission zone |
| Regeneration | Callus and organogenesis | LBD16, WOX11 |

#### Cell Elongation and the Acid Growth Hypothesis

In stems, coleoptiles, and hypocotyls, auxin promotes elongation after a lag of about 10–15 min. The acid growth hypothesis (Rayle and Cleland, 1970) proposes that:

1. Auxin activates the plasma membrane H⁺-ATPase.
2. Apoplast acidification activates **expansins**, which loosen the wall by disrupting non-covalent links between cellulose microfibrils and matrix polysaccharides.
3. Turgor pressure drives wall extension, and water and solute uptake supports the volume increase.

Sustained growth also requires gene expression (SAURs, wall-modifying enzymes) and new wall synthesis. In some tissues, outer layers such as the epidermis constrain growth, and the extent to which auxin signaling in the epidermis controls organ growth is under study.

#### Phototropism

Directional blue light is perceived by **phototropins** (phot1 and phot2). Lateral auxin redistribution toward the shaded side raises elongation there, so the stem bends toward light (the **Cholodny–Went hypothesis**). Reported mechanisms in the Arabidopsis hypocotyl include phototropin-dependent relocalization of PIN3 in the endodermis and regulation of ABCB19 activity. NPH3 acts as a phototropin signaling partner. Other models propose that growth-inhibiting compounds also contribute.

#### Gravitropism

```mermaid
flowchart TD
    G1["Root tilted from vertical: statoliths (starch-filled amyloplasts) sediment in columella cells"] --> G2["PIN3 and PIN7 relocalize to the lower cell faces"]
    G2 --> G3["Auxin flows to the lower flank of the root cap"]
    G3 --> G4["Lateral root cap and epidermis carry auxin shootward through PIN2 and AUX1"]
    G4 --> G5["Higher auxin on the lower side inhibits cell elongation there"]
    G5 --> G6["Root bends downward"]
```

In shoots, higher auxin on the lower flank promotes elongation, so shoots bend upward. The same hormone produces opposite organ responses because roots and shoots differ in the auxin concentration that is optimal for growth (roots are far more sensitive).

#### Apical Dominance

In many plants the growing shoot tip inhibits outgrowth of axillary buds. Auxin does not enter the buds in large amounts. The inhibition is largely indirect:

```mermaid
flowchart TD
    AP["Shoot apex: strong auxin source"] --> ST["Auxin in the main stem"]
    ST --> SLB["Promotes strigolactone biosynthesis in stem"]
    ST --> CKB["Represses cytokinin biosynthesis in nodes"]
    ST --> CAN["Bud auxin export blocked, no canalized path to stem"]
    SLB --> BUD["Axillary bud: BRC1 expression maintained, outgrowth inhibited"]
    CKB --> BUD
    CAN --> BUD
    DEC["Decapitation: auxin supply falls, sugar and cytokinin rise"] --> REL["Bud release and outgrowth"]
```

- Strigolactones can reduce PIN1 abundance on the plasma membrane in the stem, which reduces the capacity of buds to export auxin.
- Experiments in pea show that decapitation rapidly changes sugar supply to buds, before auxin depletion would be expected to act. This supports a role for sugars. The relative importance of auxin, sugars, strigolactones, and cytokinin varies with species and conditions, and it is debated.

#### Root Development

- **Primary root.** Auxin and PLT gradients maintain the stem-cell niche. Supra-optimal exogenous auxin inhibits primary root elongation, and low nanomolar concentrations are often sufficient in Arabidopsis seedlings.
- **Lateral root initiation.** Pericycle founder cells are specified by oscillating gene expression in the basal meristem (the "root clock"). Auxin degrades IAA14 (SLR), which frees ARF7 and ARF19 to activate LBD16, LBD18, and LBD29. These genes drive asymmetric divisions. Overlying endodermal cells must accommodate the primordium, which depends on auxin-dependent changes involving SHY2/IAA3 and AUX1/LAX3 influx.
- **Adventitious roots and root hairs.** Auxin promotes both. IBA and NAA are widely used to stimulate rooting of cuttings.

#### Embryogenesis and Patterning

- After the first asymmetric division of the zygote, auxin biosynthesis and PIN-mediated transport establish an apical-basal gradient. PIN7 in the suspensor directs auxin toward the apical cell. Later, PIN1 polarity reverses and directs auxin toward the basal region.
- **MONOPTEROS (MP/ARF5)** is held inactive by the Aux/IAA protein **BODENLOS (IAA12)** until auxin degrades it. *mp* mutants lack the hypocotyl and root. Cotyledon initiation requires PIN1-dependent bifurcated auxin maxima.

#### Phyllotaxis and Organ Initiation

PIN1 polarity in the epidermis of the shoot apical meristem converges on sites where auxin accumulates. Auxin maxima trigger primordium initiation. Young primordia act as sinks that deplete auxin from neighboring regions, which creates inhibitory fields. This self-organizing system generates the regular spiral arrangements of leaves and flowers (divergence angles near 137.5° in many species). *pin1* mutants form a naked, pin-like inflorescence, and *pid* and *mp* mutants show similar defects.

#### Vascular Development

Polar auxin transport guides the formation of procambium and vascular strands (leaf venation, stem vasculature, wound-induced vascular regeneration). ARF5/MP and the HD-ZIP III factor ATHB8 are among the genes induced. In trees, a radial IAA gradient across the cambial zone, with a peak in the cambium, has been measured.

#### Flower, Fruit, and Abscission

- **Floral organogenesis** requires auxin maxima and ARF activity. ARF6 and ARF8 promote stamen filament elongation and anther maturation (partly by promoting jasmonate production), and ETTIN/ARF3 is important in gynoecium patterning.
- **Fruit set** is triggered by auxin from pollination and developing seeds. ARF8 acts as a brake on fruit initiation until fertilization, and its loss can give parthenocarpic fruit. In strawberry, seed (achene)-derived auxin drives receptacle growth (Nitsch, 1950). Removing the achenes stops growth and applying auxin restores it.
- **Abscission** is delayed by auxin from the leaf blade or fruit. As the auxin supply declines, tissues become more sensitive to ethylene and abscission proceeds.

#### Tissue Culture and Regeneration

Skoog and Miller (1957) showed that a high auxin to cytokinin ratio favors roots, a low ratio favors shoots, and intermediate ratios favor callus. Callus formation involves ARF7/ARF19 and LBD genes. The auxin 2,4-D is widely used to induce callus and somatic embryogenesis.

### Hormone Crosstalk

| Partner | Interaction |
| --- | --- |
| Cytokinin | Antagonistic in apical dominance and root meristem size (cytokinin, through ARR1 and SHY2/IAA3, limits auxin signaling and meristem size). Synergistic in cell division. Auxin represses cytokinin biosynthesis (IPT) in stems. |
| Ethylene | Auxin induces ACC synthase and therefore ethylene. Ethylene in turn induces auxin biosynthesis (TAA1 and ASA1) in root tips, and this contributes to ethylene-induced root growth inhibition. They interact in apical hook formation. |
| Gibberellin | Auxin promotes gibberellin biosynthesis in some tissues. DELLA proteins interact with ARF6 and ARF8. Synergistic in fruit set and stem elongation. |
| Brassinosteroid | Synergistic in cell elongation. The BZR1–ARF6–PIF4 module co-regulates growth genes. |
| Abscisic acid | Frequently antagonistic. ARF10 and ARF16 repress ABI3 in seed germination, and ABA suppresses lateral root development. Details are tissue- and condition-dependent. |
| Jasmonate | Jasmonate can induce auxin biosynthesis genes in roots. ARF6 and ARF8 promote jasmonate production in stamens. |
| Strigolactone | Strigolactones reduce PIN1 on the plasma membrane in stems and modulate branching. |
| Salicylic acid | Salicylic acid represses auxin signaling during some pathogen responses. |

### Environmental Regulation

- **Light quality and shade.** Under low red to far-red ratio, phytochrome B is inactivated. PIF transcription factors (including PIF4, PIF5, PIF7) increase transcription of YUC and TAA1 genes. Cotyledon-derived auxin promotes hypocotyl elongation (shade avoidance).
- **Temperature.** Warm temperature (for example 27–29 °C in Arabidopsis) increases PIF4 activity and YUC8 expression, raising auxin and causing elongation of hypocotyls and petioles (thermomorphogenesis).
- **Gravity and touch.** Redistribution of PIN proteins creates asymmetric auxin flux (see gravitropism).
- **Nutrients.** Nitrate status alters lateral root growth through NRT1.1/NPF6.3 (which transports both nitrate and auxin) and other pathways. Phosphate deficiency increases root sensitivity to auxin and changes root architecture. Details differ among species.
- **Water and salinity.** Stress alters PIN and AUX1 expression and trafficking and shifts root architecture. Auxin interacts with ABA signaling.
- **Microbes.** Plant-associated bacteria and fungi produce IAA and manipulate host auxin. The T-DNA of *Agrobacterium tumefaciens* encodes auxin synthesis genes (*iaaM*, *iaaH*) and a cytokinin synthesis gene (*ipt*), which cause crown gall. *Pseudomonas savastanoi* uses *iaaM* and *iaaH* to cause galls. Rhizobacteria such as *Azospirillum* can produce IAA that influences root architecture.

### Synthetic Auxins in Agriculture and Horticulture

| Use | Compounds | Basis |
| --- | --- | --- |
| Rooting of cuttings | IBA, NAA | Promotes adventitious root initiation |
| Fruit set (for example tomato) | 4-CPA and related compounds | Triggers parthenocarpic fruit growth |
| Fruit thinning, pre-harvest drop control | NAA (for example in apple) | Modulates abscission |
| Flowering induction (pineapple) | NAA | Promotes ethylene-associated flowering |
| Tissue culture | 2,4-D, NAA, IBA | Callus induction, rooting, somatic embryogenesis |
| Broadleaf weed control | 2,4-D, MCPA, dicamba, picloram, triclopyr, clopyralid | Herbicidal overdose of auxin signaling |

#### Herbicide Mode of Action and Resistance

- Synthetic auxin herbicides bind TIR1/AFB receptors (some compounds show preferences, for example picloram for AFB4/AFB5). They are less rapidly conjugated or degraded than IAA, so signaling persists.
- Sustained signaling induces ethylene and ABA biosynthesis (for example *NCED* genes), reactive oxygen species, epinasty, uncontrolled growth, and tissue damage. Susceptible plants die.
- **Selectivity.** Many monocot crops tolerate these herbicides, and the basis is multifactorial (metabolism, translocation, and anatomical or signaling differences).
- **Resistance mechanisms** include target-site changes in auxin signaling proteins (for example IAA16 alleles reported in dicamba-resistant kochia), enhanced metabolism, and altered transport. Resistance-trait crops carry genes such as dicamba monooxygenase or aryloxyalkanoate dioxygenases that detoxify specific herbicides.
- Volatility and drift of some formulations are a management and regulatory concern.

**Tools and inhibitors used in research**

| Compound | Effect |
| --- | --- |
| NPA, TIBA | Inhibit polar auxin efflux |
| 1-NOA | Inhibits influx |
| Auxinole, PEO-IAA | Block TIR1/AFB–Aux/IAA interaction |
| Yucasin, L-kynurenine | Inhibit YUCCA or TAA1 activity |
| BFA | Disrupts PIN recycling |

Inhibitors can have off-target effects, so genetic controls are recommended.

### Quantitative Foundations

#### Protonation and Ion Trapping

For a weak acid the Henderson–Hasselbalch relation gives the ratio of protonated to deprotonated forms:

$$\frac{[\mathrm{IAAH}]}{[\mathrm{IAA^-}]}=10^{\,pK_a-pH}$$

and the protonated fraction is:

$$f_H=\frac{1}{1+10^{\,pH-pK_a}}$$

If only the neutral form crosses the membrane, the equilibrium ratio of total IAA inside to outside is:

$$\frac{[\mathrm{IAA}]_{in}}{[\mathrm{IAA}]_{out}}=\frac{1+10^{\,pH_{in}-pK_a}}{1+10^{\,pH_{out}-pK_a}}$$

This is a passive upper bound for diffusion alone. Carrier-mediated uptake, efflux, metabolism, and the membrane potential modify the real distribution.

#### Dose–Response

A common description of a hormone response is the Hill function:

$$R=R_{max}\,\frac{c^{\,n}}{K^{\,n}+c^{\,n}}$$

where $c$ is concentration, $K$ is the half-saturation concentration, and $n$ is a cooperativity coefficient. Growth responses to auxin are often **bell-shaped** (promotion at moderate concentration and inhibition at higher concentration). Representative values: root elongation of Arabidopsis seedlings is inhibited by exogenous IAA at roughly tens of nanomolar, while hypocotyl or coleoptile elongation is promoted at roughly micromolar concentrations. Values vary with species, tissue, and conditions.

#### Aux/IAA Steady State [Inference: toy model]

Let $s$ be the Aux/IAA synthesis rate, $k_0$ the basal degradation rate, $k_1$ the maximum auxin-induced degradation rate, $a$ the auxin concentration, and $K$ the auxin concentration of half-maximal degradation:

$$A_{ss}=\frac{s}{k_0+k_1\dfrac{a}{K+a}}$$

The fraction of ARF not bound by repressor, assuming a simple binding constant $K_b$, is $1/(1+A_{ss}/K_b)$. This model is illustrative only. Real signaling involves many Aux/IAA and ARF paralogs, feedback through induced Aux/IAA genes, and tissue-specific expression.

#### Transport Versus Diffusion

Diffusion time over distance $L$ with diffusion coefficient $D$ is approximately:

$$t_{diff}\approx\frac{L^2}{2D}$$

Directed transport at velocity $v$ takes:

$$t_{polar}=\frac{L}{v}$$

**Example**

```python
import math

# 1. Chemiosmotic ion trapping of IAA
PKA = 4.75

def frac_protonated(pH):
    return 1.0 / (1.0 + 10 ** (pH - PKA))

for pH in (5.0, 5.5, 6.0, 7.2):
    print(f"pH {pH:.1f}: protonated IAAH = {100 * frac_protonated(pH):.2f} %")

pH_out, pH_in = 5.5, 7.2
ratio = (1 + 10 ** (pH_in - PKA)) / (1 + 10 ** (pH_out - PKA))
print(f"Equilibrium accumulation (cytosol:apoplast) = {ratio:.1f} : 1")

# 2. Toy model: Aux/IAA level and free ARF fraction (illustrative parameters)
s, k0, k1, K = 1.0, 0.02, 0.18, 50.0
Kb = 10.0
for a in (0, 10, 50, 200, 1000):          # auxin, nM
    A = s / (k0 + k1 * a / (K + a))
    free = 1.0 / (1.0 + A / Kb)
    print(f"auxin {a:4d} nM: Aux/IAA = {A:5.2f} a.u., free ARF fraction = {free:.3f}")

# 3. Polar transport versus free diffusion over 10 cm
v = 10e-3 / 3600.0      # 10 mm per hour, in m/s
L = 0.10                # m
D = 6e-10               # m^2/s, order of magnitude for IAA in water
t_polar = L / v
t_diff = L ** 2 / (2 * D)
print(f"Polar transport over 10 cm at 10 mm/h: {t_polar / 3600:.1f} h")
print(f"Free diffusion over 10 cm (D = 6e-10 m^2/s): {t_diff / 86400:.1f} days")
print(f"Diffusion is about {t_diff / t_polar:.0f} times slower")

# 4. Molar concentration to tissue mass concentration
MW = 175.18   # g/mol, IAA
for nM in (10, 100, 1000):
    print(f"{nM:5d} nM IAA = {nM * MW / 1000:.2f} ng per g FW (assuming 1 g FW = 1 mL)")
```

**Output**



```
pH 5.0: protonated IAAH = 35.99 %
pH 5.5: protonated IAAH = 15.10 %
pH 6.0: protonated IAAH = 5.32 %
pH 7.2: protonated IAAH = 0.35 %
Equilibrium accumulation (cytosol:apoplast) = 42.7 : 1
auxin    0 nM: Aux/IAA = 50.00 a.u., free ARF fraction = 0.167
auxin   10 nM: Aux/IAA = 20.00 a.u., free ARF fraction = 0.333
auxin   50 nM: Aux/IAA =  9.09 a.u., free ARF fraction = 0.524
auxin  200 nM: Aux/IAA =  6.10 a.u., free ARF fraction = 0.621
auxin 1000 nM: Aux/IAA =  5.22 a.u., free ARF fraction = 0.657
Polar transport over 10 cm at 10 mm/h: 10.0 h
Free diffusion over 10 cm (D = 6e-10 m^2/s): 96.5 days
Diffusion is about 231 times slower
   10 nM IAA = 1.75 ng per g FW (assuming 1 g FW = 1 mL)
  100 nM IAA = 17.52 ng per g FW (assuming 1 g FW = 1 mL)
 1000 nM IAA = 175.18 ng per g FW (assuming 1 g FW = 1 mL)
```

Interpretation:

- Lowering the wall pH from 7.2 to 5.5 raises the protonated fraction from about 0.35% to about 15%, which is why wall acidification, which is controlled by the H⁺-ATPase, changes how readily auxin enters cells.
- The toy model shows saturating de-repression. Increasing auxin lowers repressor abundance with diminishing returns, because the degradation term saturates.
- The diffusion calculation illustrates why long-distance auxin movement over tissue scales requires active transport. The parameters in items 2 and 3 are illustrative and are not measured values for a specific system.

### Experimental Methods

**Quantification**

- **Isotope-dilution LC–MS/MS or GC–MS** with a stable-isotope internal standard (for example ¹³C₆-IAA) after solid-phase extraction. This is the standard for free IAA and conjugates. Tissue size, harvest speed, and extraction conditions must be controlled to avoid artifactual conversion.
- **Immunoassays** are cheaper but require validation for cross-reactivity.
- **Salkowski colorimetric assay** is used for indole compounds in microbial cultures. It is not specific for IAA.

**Bioassays and genetics**

- Classical assays include the *Avena* coleoptile curvature test, pea stem straight growth, and root growth inhibition.
- Mutants used in research include *aux1* (agravitropic roots), *pin* mutants, *tir1* and *afb* mutants, *axr* gain-of-function Aux/IAA mutants (for example *axr2/iaa7*, *bdl/iaa12*, *shy2/iaa3*), and *yuc* and *taa1* biosynthesis mutants.
- The **auxin-inducible degron (AID)** system uses plant TIR1 and an Aux/IAA degron to deplete tagged proteins in yeast, animal cells, and other organisms. It is a technology derived from auxin signaling.

**Transport assays**

- Radiolabeled ([³H]IAA) uptake and transport measurements in tissue segments, with donor and receiver agar blocks.
- Heterologous expression of carriers in *Xenopus* oocytes, yeast, or cell lines to test substrate specificity.
- Pharmacological inhibition using NPA, TIBA, and BFA, interpreted with appropriate controls.

**Imaging**

- Confocal imaging of DR5, DII-VENUS, R2D2, and AuxSen reporters.
- Fluorescent protein fusions to PIN, AUX1, and ABCB proteins for polarity and trafficking.

**Experimental design considerations**

- IAA in culture media breaks down in light. Prepare stocks fresh and protect them from light.
- Consider the medium pH, because it changes uptake.
- Test a range of concentrations, because responses are bell-shaped and organ-dependent.
- Include genotypes or treatments that distinguish transcriptional readout (DR5) from concentration.
- Report developmental stage, tissue, and time of day.

### Common Pitfalls and Misconceptions

- **"Auxin is made only at the shoot tip."** Many tissues synthesize auxin, and local synthesis is important for patterning.
- **"Auxin moves only basipetally."** Polarity depends on the tissue. Roots show both acropetal and basipetal streams, and phloem transport is non-polar.
- **"More auxin always means more growth."** Responses are bell-shaped, and roots are inhibited at concentrations that promote shoot elongation.
- **"Auxin equals IAA."** Several natural auxins and many synthetic ones exist, with different transport and metabolic properties.
- **"Polar transport is directly ATP-driven."** The chemiosmotic mechanism is driven by the proton gradient (maintained by the H⁺-ATPase) and carrier polarity. ABCB proteins are ATP-driven but are largely non-polar.
- **"DR5 shows auxin concentration."** DR5 reports ARF-dependent transcription, which depends on signaling components as well as auxin.
- **"ABP1 is the main auxin receptor."** The TIR1/AFB pathway is the established nuclear receptor system, and the role of ABP1 is contested.
- **"Apical dominance is direct inhibition of buds by auxin."** The effect is largely indirect and involves strigolactones, cytokinin, sugars, and auxin transport competition.
- **"2,4-D and IAA behave the same."** They differ in carrier specificity and in how fast they are conjugated or degraded.
- **"Auxin acts alone."** Responses depend on crosstalk with other hormones and light and temperature signals.

**Conclusion**

Auxin shows how a small molecule can organize growth across a whole plant. Local biosynthesis, conjugation, and degradation set its concentration. Chemiosmotic transport with polarly localized PIN carriers shapes it into gradients and maxima. A nuclear co-receptor system (TIR1/AFB, Aux/IAA, ARF) converts these gradients into gene expression, and faster non-transcriptional pathways, such as acid growth, produce immediate changes in cell expansion. The same machinery explains tropisms, phyllotaxis, vascular patterning, root architecture, and fruit set, and it is the target of widely used synthetic herbicides and plant growth regulators.

**Related Topics**

- Cytokinin biosynthesis and signaling
- Ethylene biosynthesis and the ethylene response pathway
- Gibberellin signaling and DELLA proteins
- Brassinosteroids and cell elongation
- Strigolactones and shoot branching
- Abscisic acid and stress signaling
- Phytochromes, phototropins, and shade avoidance
- Plant tropisms: phototropism and gravitropism
- Cell wall loosening, expansins, and acid growth
- Root meristem maintenance and lateral root development
- Embryogenesis and body axis formation in plants
- Phyllotaxis and self-organizing models of auxin transport
- Vascular cambium and secondary growth
- Synthetic auxin herbicides and resistance management
- Plant tissue culture and regeneration
- Auxin-inducible degron technology