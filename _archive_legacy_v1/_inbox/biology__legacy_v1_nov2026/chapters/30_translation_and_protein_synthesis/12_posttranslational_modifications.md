## Posttranslational Modifications


Posttranslational modifications (PTMs) are covalent chemical changes made to a protein after, or sometimes during, its synthesis on the ribosome. They include proteolytic cleavage, the addition of small chemical groups (phosphate, acetyl, methyl), the attachment of lipids, sugars, or whole proteins (ubiquitin, SUMO), and the formation of cross-links such as disulfide bonds. PTMs expand the functional repertoire of the roughly 20,000 protein-coding genes in the human genome into a far larger set of proteoforms. They regulate enzyme activity, localization, stability, interactions, and signaling on timescales from seconds to hours. This reference covers major PTM classes, chemistry, enzymes, biological roles, quantitative treatment, detection methods, disease relevance, and common analytical pitfalls.

---

### Overview

**Key Points**

- A single gene can produce many **proteoforms**, which are distinct molecular forms of a protein arising from genetic variation, alternative splicing, and PTMs. Counting depends on the definition used, so published estimates of the number of possible proteoforms vary widely.
- More than 400 types of PTMs have been catalogued, but a small number (phosphorylation, ubiquitination, acetylation, glycosylation, methylation, SUMOylation, lipidation) account for most of those studied in detail.
- PTMs are installed by "writer" enzymes, removed by "eraser" enzymes, and recognized by "reader" domains. This writer-eraser-reader logic underlies signaling and chromatin regulation.
- Some PTMs are **reversible** (phosphorylation, acetylation, most methylation, ubiquitination), which allows dynamic control. Others are effectively **irreversible** (proteolytic cleavage, most lipid additions that involve amide linkages, some oxidative damage).
- PTMs can occur cotranslationally (for example, N-terminal processing and N-linked glycosylation initiation), within organelles (ER, Golgi, mitochondria), or in the cytosol and nucleus.
- Different PTMs on the same protein can influence one another, a phenomenon called **PTM crosstalk** (for example, phosphorylation-dependent ubiquitination or the "histone code").

---

### Classification of PTMs

| Category | Representative PTMs | Modified residues (common) | Reversible? |
| --- | --- | --- | --- |
| Small chemical group addition | Phosphorylation, acetylation, methylation, hydroxylation, carboxylation, amidation | Ser, Thr, Tyr, His, Lys, Arg, Pro, Glu, C-terminus | Often |
| Complex group and carbohydrate addition | N-linked and O-linked glycosylation, O-GlcNAcylation, GPI anchor addition | Asn, Ser, Thr, C-terminus | Varies |
| Lipidation | N-myristoylation, S-palmitoylation, prenylation (farnesyl, geranylgeranyl), cholesterol attachment | Gly (N-terminal), Cys, C-terminal Cys | Palmitoylation reversible, others generally not |
| Protein conjugation | Ubiquitination, SUMOylation, NEDDylation, ISGylation | Lys (and others) | Yes |
| Proteolytic processing | Signal peptide removal, propeptide cleavage, zymogen activation, inteins | Peptide bonds | No (except intein splicing, which is autocatalytic) |
| Redox and cross-linking | Disulfide formation, S-nitrosylation, S-glutathionylation, sulfenylation | Cys | Often |
| Nonenzymatic and damage-related | Glycation, carbonylation, deamidation, oxidation of Met | Lys, Arg, Asn, Gln, Met | Mostly no |
| Cofactor attachment | Biotinylation, lipoylation, phosphopantetheinylation, heme attachment | Lys, Ser, Cys | Varies |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-labelledby="ptmTitle">
<title id="ptmTitle">Common PTMs on Amino Acid Side Chains (svg_diagram)</title>
<rect x="0" y="0" width="780" height="420" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Common PTMs on Amino Acid Side Chains (svg_diagram)</text>
<rect x="30" y="60" width="130" height="40" rx="6" fill="#a6cee3" stroke="#1f78b4" stroke-width="2" />
<text x="95" y="85" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Ser / Thr / Tyr</text>
<rect x="260" y="60" width="150" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="335" y="85" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Phosphorylation (+80 Da)</text>
<rect x="470" y="60" width="150" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="545" y="85" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">O-GlcNAc / O-glycan</text>
<line x1="160" y1="80" x2="260" y2="80" stroke="#555555" stroke-width="2" />
<line x1="410" y1="80" x2="470" y2="80" stroke="#999999" stroke-width="1.5" stroke-dasharray="4,3" />
<rect x="30" y="130" width="130" height="40" rx="6" fill="#b2df8a" stroke="#33a02c" stroke-width="2" />
<text x="95" y="155" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Lys</text>
<rect x="260" y="130" width="130" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="325" y="155" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Acetylation (+42 Da)</text>
<rect x="400" y="130" width="130" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="465" y="155" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Methylation (+14 Da)</text>
<rect x="540" y="130" width="210" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="645" y="155" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Ubiquitin / SUMO (isopeptide)</text>
<line x1="160" y1="150" x2="260" y2="150" stroke="#555555" stroke-width="2" />
<rect x="30" y="200" width="130" height="40" rx="6" fill="#cab2d6" stroke="#6a3d9a" stroke-width="2" />
<text x="95" y="225" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Cys</text>
<rect x="260" y="200" width="150" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="335" y="225" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Disulfide bond (-2 H)</text>
<rect x="420" y="200" width="150" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="495" y="225" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">S-Palmitoylation</text>
<rect x="580" y="200" width="170" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="665" y="225" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Prenylation / S-nitrosylation</text>
<line x1="160" y1="220" x2="260" y2="220" stroke="#555555" stroke-width="2" />
<rect x="30" y="270" width="130" height="40" rx="6" fill="#fb9a99" stroke="#e31a1c" stroke-width="2" />
<text x="95" y="295" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Asn</text>
<rect x="260" y="270" width="170" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="345" y="295" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">N-linked glycosylation</text>
<rect x="440" y="270" width="170" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="525" y="295" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Deamidation (+1 Da)</text>
<line x1="160" y1="290" x2="260" y2="290" stroke="#555555" stroke-width="2" />
<rect x="30" y="340" width="130" height="40" rx="6" fill="#ffff99" stroke="#b15928" stroke-width="2" />
<text x="95" y="365" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Arg</text>
<rect x="260" y="340" width="190" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="355" y="365" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Methylation (mono/di; SDMA/ADMA)</text>
<rect x="460" y="340" width="190" height="40" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="555" y="365" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Citrullination (+1 Da)</text>
<line x1="160" y1="360" x2="260" y2="360" stroke="#555555" stroke-width="2" />
<text x="390" y="406" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-style="italic" fill="#555555">Mass shifts are approximate monoisotopic values; residues listed are common but not exclusive sites.</text>
</svg>

---

### Writer-Eraser-Reader Logic

Reversible PTMs are controlled by three enzyme or domain classes:

| Role | Function | Examples |
| --- | --- | --- |
| Writer | Installs the modification | Protein kinases (phosphate), histone acetyltransferases (HATs), methyltransferases, E3 ubiquitin ligases, glycosyltransferases |
| Eraser | Removes the modification | Phosphatases, histone deacetylases (HDACs, sirtuins), demethylases (LSD1, JmjC family), deubiquitinases (DUBs), SUMO proteases |
| Reader | Binds the modified residue and transduces the signal | SH2 and PTB domains (phosphotyrosine), 14-3-3 (phosphoserine/threonine), bromodomains (acetyl-lysine), chromodomains and Tudor domains (methyl-lysine), UBA and UIM domains (ubiquitin) |

```mermaid
flowchart LR
    A["Unmodified protein"] -->|"Writer enzyme + donor (ATP, acetyl-CoA, SAM, UDP-sugar)"| B["Modified protein"]
    B -->|"Eraser enzyme"| A
    B --> C["Reader protein recognizes the mark"]
    C --> D["Downstream outcome: localization, interaction, activity, degradation"]
```

---

### Proteolytic Processing

Proteolytic cleavage is the most common irreversible PTM and is used for maturation and activation.

- **N-terminal methionine removal.** Methionine aminopeptidases (MetAPs) remove the initiator Met when the second residue is small and uncharged (Gly, Ala, Ser, Thr, Cys, Pro, Val). This often precedes N-terminal acetylation or myristoylation.
- **Signal peptide cleavage.** Secretory and membrane proteins carry an N-terminal signal sequence that is removed cotranslationally by signal peptidase in the endoplasmic reticulum (ER) lumen (bacterial counterpart: signal peptidase I at the plasma membrane).
- **Propeptide removal and zymogen activation.** Many enzymes are synthesized as inactive precursors. Examples include insulin (preproinsulin to proinsulin to insulin plus C-peptide), digestive proteases (trypsinogen cleaved by enteropeptidase to trypsin, then trypsin activates chymotrypsinogen and others), and coagulation factors.
- **Caspase cascades.** Initiator caspases cleave and activate executioner caspases during apoptosis.
- **Proprotein convertases.** Furin and related enzymes cleave after basic motifs (for example, R-X-K/R-R) in the secretory pathway. Viral envelope proteins are often activated this way.
- **Inteins.** Self-splicing protein segments excise themselves and ligate the flanking exteins with a peptide bond.
- **Regulated intramembrane proteolysis.** Cleavage within the membrane (for example, by $\gamma$-secretase on Notch or amyloid precursor protein, and site-2 protease on SREBP) releases signaling fragments.

**Example: insulin maturation.** Preproinsulin (110 amino acids in humans) loses its signal peptide in the ER to form proinsulin. Disulfide bonds form in the ER, and proinsulin is cleaved in secretory granules by prohormone convertases and carboxypeptidase E, releasing mature insulin (A chain and B chain linked by two interchain disulfide bonds) and C-peptide.

```mermaid
flowchart TD
    A["Preproinsulin (signal peptide + B + C + A)"] -->|"Signal peptidase (ER)"| B["Proinsulin"]
    B -->|"Disulfide bond formation (ER)"| C["Folded proinsulin"]
    C -->|"Prohormone convertases + carboxypeptidase E (granules)"| D["Mature insulin (A + B chains) + C-peptide"]
```

---

### Phosphorylation

Phosphorylation is the reversible transfer of the $\gamma$-phosphate of ATP to a hydroxyl or other nucleophilic side chain.

$$\text{Protein-OH} + \text{ATP} \xrightarrow{\text{kinase, Mg}^{2+}} \text{Protein-O-PO}_3^{2-} + \text{ADP} + \text{H}^+$$



$$\text{Protein-O-PO}_3^{2-} + \text{H}_2\text{O} \xrightarrow{\text{phosphatase}} \text{Protein-OH} + \text{P}_i$$

| Feature | Detail |
| --- | --- |
| Common residues | Ser, Thr, Tyr (the dominant forms in eukaryotes). His, Asp, Cys, Arg, and Lys phosphorylation also occur. Histidine and aspartate phosphorylation are central to bacterial two-component systems |
| Mass shift | +79.966 Da (HPO$_3$) |
| Relative abundance in human phosphoproteome | Commonly cited as approximately 80-90% pSer, 10-15% pThr, and 1-2% pTyr. Values vary by cell type and method |
| Kinases | About 500 in the human kinome (roughly 518 protein kinases). Tyrosine kinases include receptor tyrosine kinases (RTKs) and non-receptor kinases (Src, Abl) |
| Phosphatases | Fewer genes than kinases (for example, PP1 and PP2A catalytic subunits for Ser/Thr, PTPs for Tyr), with specificity provided by regulatory subunits |
| Readers | SH2 and PTB domains (pTyr), FHA and 14-3-3 (pSer/pThr), BRCT domains |
| Effects | Charge addition (-2 at physiological pH), conformational change, creation or blocking of binding sites, allosteric activation or inhibition |

**Example: MAPK cascade.** A growth factor activates a receptor tyrosine kinase, which leads to Ras activation, then sequential phosphorylation of Raf (MAPKKK), MEK (MAPKK), and ERK (MAPK). MEK dually phosphorylates ERK on Thr and Tyr in the activation loop (the TEY motif). Active ERK phosphorylates transcription factors and other substrates. Phosphatases (DUSPs) reverse the signal.

#### Quantitative treatment: stoichiometry and switch-like behavior

For a protein that exists as unmodified ($S$) and phosphorylated ($S_P$) forms with kinase and phosphatase acting at rates $k_K$ and $k_P$ (first-order approximation, enzymes unsaturated), the fraction phosphorylated at steady state is:

$$f_P = \frac{k_K}{k_K + k_P}$$

**Example.** If $k_K = 0.3\ \text{min}^{-1}$ and $k_P = 0.1\ \text{min}^{-1}$, then $f_P = 0.3 / 0.4 = 0.75$. The approach to steady state follows a relaxation time $\tau = 1/(k_K + k_P) = 2.5$ min.

When the kinase and phosphatase are saturated (zero-order regime), the Goldbeter-Koshland function predicts ultrasensitive, switch-like responses. A small change in the kinase-to-phosphatase activity ratio produces a large change in $f_P$. Multisite phosphorylation can further sharpen responses. These are idealized models, and real cellular behavior depends on enzyme localization, scaffolds, and feedback.

---

### Acetylation

Two chemically distinct processes are called acetylation:

- **N$^\alpha$-terminal acetylation.** N-terminal acetyltransferases (NatA through NatF) transfer an acetyl group from acetyl-CoA to the $\alpha$-amino group of the N-terminus, typically cotranslationally. It is common, with roughly 80% of human proteins reported to be N-terminally acetylated. It is not generally considered reversible. Functional roles include stability, localization, and complex formation.
- **N$^\varepsilon$-lysine acetylation.** Acetyltransferases (for example, p300/CBP, GCN5/PCAF, and MYST family members) transfer acetyl groups to the $\varepsilon$-amino group of lysine, neutralizing its positive charge. Removal is by zinc-dependent HDACs (classes I, II, IV) and NAD$^+$-dependent sirtuins (class III).

| Feature | Detail |
| --- | --- |
| Mass shift | +42.011 Da |
| Donor | Acetyl-CoA |
| Readers | Bromodomains (for example, BRD4), YEATS domains |
| Substrates | Histones (chromatin accessibility), metabolic enzymes, transcription factors (p53), tubulin (K40 by $\alpha$TAT1, removed by HDAC6) |
| Metabolic link | Acetyl-CoA and NAD$^+$ levels connect cellular metabolism to acetylation state. Acetylation of mitochondrial proteins can also occur nonenzymatically |

HDAC inhibitors (for example, vorinostat) are used clinically in certain lymphomas, and BET bromodomain inhibitors are under investigation in cancer.

---

### Methylation

Methylation uses S-adenosylmethionine (SAM) as the methyl donor.

| Target | Enzymes | Products | Notes |
| --- | --- | --- | --- |
| Lysine | Lysine methyltransferases (KMTs, most with SET domains; DOT1L is a non-SET exception) | Mono-, di-, trimethyl-lysine (Kme1, Kme2, Kme3) | Charge is retained, and the effect depends on the readers (chromodomain, PHD, Tudor) |
| Arginine | Protein arginine methyltransferases (PRMT1-9) | Monomethyl, asymmetric dimethyl (ADMA, type I), symmetric dimethyl (SDMA, type II) | Common in RNA-binding proteins and splicing factors |
| Others | Glutamate carboxyl methylation, N-terminal methylation, His methylation | Varied | Specialized roles |

**Histone code examples.** The effect of a histone mark depends on the residue and methylation state. H3K4me3 is generally associated with active promoters. H3K9me3 and H3K27me3 are associated with transcriptional repression and heterochromatin. These associations are general trends, and exceptions exist.

Demethylases include the FAD-dependent LSD1 (KDM1A) and the Fe(II)/$\alpha$-ketoglutarate-dependent JmjC domain family. Arginine demethylation is less well characterized.

---

### Ubiquitination and Ubiquitin-like Modifiers

Ubiquitin is a 76-amino-acid protein attached to targets through an enzymatic cascade.

1. **E1 (activating enzyme)** adenylates the ubiquitin C-terminus using ATP and forms a thioester with a catalytic Cys.
2. **E2 (conjugating enzyme)** receives ubiquitin through transthiolation.
3. **E3 (ligase)** provides substrate specificity. RING-type E3s bring the E2~Ub and substrate together, whereas HECT and RBR E3s form a thioester intermediate with ubiquitin.

The human genome encodes about 2 E1s for ubiquitin, around 40 E2s, and more than 600 putative E3s. Deubiquitinases (about 100) reverse the modification.

```mermaid
flowchart TD
    U["Ubiquitin + ATP"] --> E1["E1: Ub-AMP, then E1~Ub thioester"]
    E1 --> E2["E2~Ub (transthiolation)"]
    E2 --> E3["E3 ligase binds substrate"]
    E3 --> S["Substrate-Ub (isopeptide bond to Lys)"]
    S --> M["Mono-ubiquitination, multi-mono, or polyubiquitin chain"]
    M --> K48["K48 chains: proteasomal degradation"]
    M --> K63["K63 chains: signaling, DNA repair, endocytosis"]
    M --> OTHER["Other linkages: M1 linear (NF-kB), K11 (cell cycle), K6, K27, K29, K33"]
    S --> DUB["DUBs remove Ub"]
```

| Ubiquitin signal | Typical function (generalization) |
| --- | --- |
| K48-linked polyubiquitin (at least four units) | Targets substrates to the 26S proteasome |
| K63-linked chains | Nonproteolytic signaling, DNA damage response, endocytic trafficking |
| M1 (linear) chains | NF-$\kappa$B and immune signaling |
| K11-linked chains | Cell cycle regulation and ER-associated degradation, often mixed with K48 |
| Monoubiquitination | Histone regulation (for example, H2B K120 in humans), endocytosis, DNA repair |

**Ubiquitin-like modifiers.** SUMO (SUMOylation) regulates nuclear transport, transcription, and genome stability, and uses its own E1 (SAE1/SAE2), E2 (UBC9), and E3 enzymes, often at the consensus motif $\psi$KxE. NEDD8 (neddylation) activates cullin-RING ligases. ISG15 is induced by interferon. UFM1, ATG8/ATG12 (autophagy), and others form further families.

**Example: degradation timing via a degron.** A short-lived regulator such as a cyclin carries a destruction box recognized by an E3 (for example, the anaphase-promoting complex/cyclosome, APC/C). If a protein is degraded with first-order kinetics at rate constant $k_{\text{deg}}$, its half-life is:

$$t_{1/2} = \frac{\ln 2}{k_{\text{deg}}}$$

For $k_{\text{deg}} = 0.05\ \text{min}^{-1}$, $t_{1/2} \approx 13.9$ min. Adding a ubiquitination-dependent degradation signal that increases $k_{\text{deg}}$ tenfold would shorten the half-life to about 1.4 min. These are illustrative numbers, and real kinetics depend on the substrate and cellular conditions.

PROTACs and molecular glues are therapeutic strategies that recruit E3 ligases to a target protein to induce its ubiquitination and degradation.

---

### Glycosylation

Glycosylation attaches carbohydrates to proteins. It is the most structurally diverse class of PTM.

| Type | Linkage | Site / motif | Location of synthesis |
| --- | --- | --- | --- |
| N-linked | GlcNAc to Asn side chain nitrogen | N-X-S/T (X is not Pro), less commonly N-X-C | Starts in the ER on dolichol-linked Glc$_3$Man$_9$GlcNAc$_2$, transferred by oligosaccharyltransferase (OST) cotranslationally, then trimmed and elaborated in the Golgi |
| O-linked (mucin-type) | GalNAc to Ser/Thr | No strict consensus | Golgi (polypeptide GalNAc-transferases) |
| O-GlcNAc | Single GlcNAc to Ser/Thr | No strict consensus | Cytosol and nucleus. Added by OGT, removed by OGA |
| O-mannosylation | Man to Ser/Thr | Varies | ER. Important for $\alpha$-dystroglycan |
| C-mannosylation | Man to Trp indole | W-X-X-W | ER |
| Glypiation | GPI anchor to C-terminus | C-terminal signal replaced by GPI | ER |
| Proteoglycan attachment | Glycosaminoglycan chains on Ser | Ser-Gly motifs | Golgi |

**Key functions.** N-glycans assist protein folding and quality control in the ER (calnexin and calreticulin cycle with UGGT reglucosylation), modulate stability and solubility, and mediate cell-cell recognition. O-GlcNAc acts like a nutrient-sensitive, phosphorylation-like switch and often competes with phosphorylation at the same or nearby sites.

**Example: ER quality control cycle.** A newly synthesized glycoprotein carrying Glc$_3$Man$_9$GlcNAc$_2$ is trimmed by glucosidases I and II to a monoglucosylated form that binds calnexin/calreticulin. Release is followed by removal of the last glucose. If the protein is not properly folded, UGGT reglucosylates it for another cycle. Persistently misfolded proteins are targeted by mannose trimming and ER-associated degradation (ERAD).

Blood group antigens (ABO) are determined by glycosyltransferases that add specific terminal sugars to glycoproteins and glycolipids. Congenital disorders of glycosylation (CDGs) are a family of genetic diseases caused by defects in these pathways.

---

### Lipidation

| Modification | Chemistry | Enzyme | Target features | Function |
| --- | --- | --- | --- | --- |
| N-myristoylation | Myristate (C14) to N-terminal Gly via amide bond, after Met removal | N-myristoyltransferase (NMT) | N-terminal Gly | Membrane association (for example, Src family kinases, G$\alpha$ subunits). Often cotranslational |
| S-palmitoylation | Palmitate (C16) to Cys via thioester bond | DHHC palmitoyltransferases | Cys | Reversible. Regulates trafficking, membrane partitioning (for example, Ras, PSD-95). Depalmitoylases (APTs, ABHD17) reverse it |
| Prenylation | Farnesyl (C15) or geranylgeranyl (C20) thioether to C-terminal Cys | Farnesyltransferase, GGTase I, GGTase II (Rab proteins) | C-terminal CaaX box (Cys-aliphatic-aliphatic-X) | Membrane anchoring (Ras, Rho, Rab). After prenylation, Rce1 cleaves the -aaX and ICMT methylates the new C-terminus |
| GPI anchoring | Glycolipid attached to C-terminus | GPI transamidase | C-terminal GPI signal | Extracellular surface display |
| Cholesterol attachment | Cholesterol ester at C-terminus | Autoprocessing | Hedgehog proteins | Morphogen gradient and signaling |

Farnesyltransferase inhibitors were investigated as anticancer agents targeting Ras, but alternative prenylation by geranylgeranyltransferase limited the effectiveness for K-Ras and N-Ras.

---

### Redox and Disulfide Modifications

- **Disulfide bond formation.** In the ER of eukaryotes, protein disulfide isomerase (PDI) and ERO1 catalyze oxidative folding. In bacteria, the DsbA/DsbB system in the periplasm performs this role. The cytosol is generally reducing (thioredoxin and glutathione systems), so stable structural disulfides are uncommon there. Mass shift per disulfide: about -2.016 Da.
- **Reversible Cys oxidation.** Reactive oxygen and nitrogen species convert Cys thiolates to sulfenic acid (-SOH), S-nitrosothiols (-SNO), and S-glutathionylated forms. These modifications regulate phosphatases (for example, PTP1B), transcription factors (the KEAP1-NRF2 stress response), and metabolic enzymes. Higher oxidation states (sulfinic and sulfonic acids) are largely irreversible, although sulfiredoxin can reduce some sulfinic acids in peroxiredoxins.
- **Methionine oxidation.** Met sulfoxide is reversed by methionine sulfoxide reductases (MsrA, MsrB).

---

### Other Notable PTMs

| PTM | Description | Example |
| --- | --- | --- |
| Hydroxylation | Prolyl and lysyl hydroxylation (Fe(II), O$_2$, $\alpha$-ketoglutarate, ascorbate-dependent) | Collagen stability (4-hydroxyproline). HIF-1$\alpha$ prolyl hydroxylation targets it for VHL-mediated degradation under normoxia |
| $\gamma$-Carboxylation | Glu to $\gamma$-carboxyglutamate (vitamin K-dependent carboxylase) | Coagulation factors (II, VII, IX, X). Required for calcium binding. Warfarin inhibits vitamin K recycling |
| Citrullination | Arg to citrulline by peptidylarginine deiminases (PADs), a calcium-dependent deimination | Histones, and autoantigens in rheumatoid arthritis |
| Deamidation | Asn to Asp/isoAsp (nonenzymatic, or enzymatic for Gln by transglutaminase or Asn by PNGase) | Protein aging, and gluten peptide modification in celiac disease |
| ADP-ribosylation | Transfer of ADP-ribose from NAD$^+$ (mono or poly) | PARP1 in DNA repair. Bacterial toxins modify host proteins (diphtheria toxin on eEF2, cholera toxin on G$\alpha$s) |
| Biotinylation and lipoylation | Covalent cofactor attachment to Lys | Carboxylases, and the E2 subunit of pyruvate dehydrogenase |
| Amidation | C-terminal Gly converted to a C-terminal amide | Many neuropeptide hormones (peptidylglycine $\alpha$-amidating monooxygenase, PAM) |
| Sulfation | Tyr sulfation by tyrosylprotein sulfotransferases in the Golgi | Chemokine receptors, coagulation factors |
| AMPylation (adenylylation) | Transfer of AMP to Tyr/Thr/Ser | FICD (Fic domain proteins) regulating BiP |
| Hypusination | Lys to hypusine on eIF5A (two enzymes, DHS and DOHH) | Essential for eIF5A function in translation |
| Diphthamide formation | Modified His on eEF2 | Target of diphtheria toxin |
| Glycation (nonenzymatic) | Reducing sugars react with Lys/Arg | Advanced glycation end products (AGEs), HbA1c as a diabetes marker |
| Carbonylation | Oxidative damage to Pro, Arg, Lys, Thr | Marker of oxidative stress |

---

### PTM Crosstalk

PTMs on one protein often influence each other.

- **Phosphodegron.** Phosphorylation creates a recognition motif for an E3 ligase. For example, phosphorylation of $\beta$-catenin by GSK3 (after priming by CK1) creates a phosphodegron recognized by the F-box protein $\beta$-TrCP, which leads to ubiquitination and proteasomal degradation.
- **Competition at the same residue.** Lysine can be acetylated, methylated, ubiquitinated, or SUMOylated. Ser/Thr can carry phosphate or O-GlcNAc.
- **Sequential priming.** Phosphorylation at one site can prime phosphorylation at another (for example, GSK3 requires a primed substrate at n+4).
- **Histone code combinations.** Phosphorylation of H3S10 adjacent to H3K9 methylation can alter reader binding (the "methyl-phospho switch").
- **Histone phosphorylation and acetylation.** Combinations of marks can recruit specific reader complexes. Whether combinatorial marks function as a strict "code" remains debated.

---

### Bacterial and Archaeal PTMs

Prokaryotes also carry out PTMs, although the repertoire differs.

- **Two-component systems.** A histidine kinase autophosphorylates on His, and the phosphate is transferred to an Asp on a response regulator.
- **Ser/Thr/Tyr phosphorylation.** Present in many bacteria (for example, PknB in *Mycobacterium tuberculosis*).
- **N-formylmethionine removal and N-terminal processing.** Deformylase and methionine aminopeptidase.
- **Lipoprotein maturation.** Lgt, Lsp, and Lnt enzymes add diacylglycerol and an N-acyl group to a Cys at the N-terminus of lipoproteins.
- **Pup-ylation.** In actinobacteria such as *M. tuberculosis*, the prokaryotic ubiquitin-like protein Pup is attached to Lys of targets for proteasomal degradation.
- **Protein glycosylation.** Bacterial N- and O-glycosylation pathways exist (for example, in *Campylobacter jejuni*).
- **Lysine acetylation.** Occurs both enzymatically and through acetyl-phosphate in *E. coli*.

---

### Detection and Analysis

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Mass spectrometry (bottom-up proteomics) | Digest proteins to peptides, enrich modified peptides, fragment, and match spectra | Site-level, proteome-wide discovery | Labile PTMs (phosphate, glycans) may be lost during fragmentation. Localization scoring needed |
| Top-down proteomics | Intact protein analysis | Preserves combinatorial PTM information (proteoforms) | Lower throughput, size limitations |
| Enrichment (IMAC, TiO$_2$ for phosphopeptides; anti-K-$\varepsilon$-GG for ubiquitin remnants; lectins and HILIC for glycopeptides; anti-acetyl-lysine) | Selective capture | Increases sensitivity for low-abundance PTMs | Bias toward certain forms |
| Western blot with PTM-specific antibodies | Antibody recognition | Accessible, quantitative with controls | Cross-reactivity, context dependence. Validation is critical |
| Phos-tag gels | Mobility shift | Separates phosphoforms without antibodies | Limited to certain targets |
| Site-directed mutagenesis (for example, Ser to Ala as a non-phosphorylatable mimic, Ser to Asp/Glu as a phosphomimic) | Functional test | Tests residue importance | Phosphomimics do not perfectly reproduce phosphate |
| Genetically encoded biosensors (FRET) | Live-cell dynamics | Spatiotemporal data | Limited to engineered targets |
| Chemical reporters and click chemistry (azido or alkynyl sugars, fatty acids) | Metabolic labeling and detection | Tracks glycosylation, lipidation | Altered metabolism can introduce bias |
| Edman degradation and enzymatic assays | N-terminal sequencing, activity assays | Targeted validation | Low throughput |

**Mass shifts commonly used in database searches (monoisotopic, approximate)**

| Modification | $\Delta m$ (Da) |
| --- | --- |
| Phosphorylation | +79.966 |
| Acetylation | +42.011 |
| Methylation (mono) | +14.016 |
| Dimethylation | +28.031 |
| Trimethylation | +42.047 |
| Ubiquitin remnant (GG on Lys after trypsin) | +114.043 |
| Oxidation (Met) | +15.995 |
| Deamidation | +0.984 |
| Carbamidomethylation (Cys alkylation, an artifact of sample preparation) | +57.021 |

Acetylation (+42.011) and trimethylation (+42.047) differ by only about 0.036 Da. Distinguishing them requires high mass accuracy or complementary evidence such as diagnostic fragments or retention time.

**Example: calculating a modified peptide mass.** The unmodified peptide has a monoisotopic mass of 1,000.500 Da and carries one phosphate and one acetyl group:

$$m_{\text{mod}} = m_{\text{unmod}} + \sum_i n_i \Delta m_i = 1000.500 + 79.966 + 42.011 = 1122.477\ \text{Da}$$

For an ion with charge $z$ (protonated, $m_p \approx 1.00728$ Da), the observed mass-to-charge ratio is:

$$\frac{m}{z} = \frac{m_{\text{mod}} + z \cdot m_p}{z}$$

At $z = 2$, $m/z = (1122.477 + 2.01456)/2 = 562.246$.

```python
# Compute m/z of a modified peptide for several charge states
PROTON = 1.007276

mods = {"phospho": 79.966331, "acetyl": 42.010565}

def mz(neutral_mass, charge):
    return (neutral_mass + charge * PROTON) / charge

base_mass = 1000.500
total = base_mass + mods["phospho"] + mods["acetyl"]

for z in (1, 2, 3):
    print(f"z={z}: m/z = {mz(total, z):.4f}")
```

**Output**



```
z=1: m/z = 1123.4838
z=2: m/z = 562.2469
z=3: m/z = 375.8337
```

The peptide mass here is illustrative. Real analyses require specifying enzyme specificity, fixed modifications, variable modifications, and a false discovery rate threshold.

#### Site localization and stoichiometry

- **Localization.** When several Ser/Thr/Tyr residues exist in one peptide, scoring algorithms (for example, Ascore and PTM-RS-type approaches) estimate the probability that each residue carries the modification. High-confidence localization typically requires site-determining fragment ions.
- **Stoichiometry.** Many reported sites have low occupancy (often a few percent or less), and the functional relevance of low-stoichiometry sites is unclear. Occupancy can be estimated by comparing modified and unmodified peptide abundances, with quantification caveats (differences in ionization efficiency).

---

### Biological and Medical Relevance

| Area | PTM involvement | Notes |
| --- | --- | --- |
| Cancer | Oncogenic kinases (BCR-ABL, EGFR, BRAF V600E), altered ubiquitin ligases, histone modifier mutations (EZH2, IDH-driven demethylase inhibition) | Kinase inhibitors (imatinib, erlotinib, vemurafenib), proteasome inhibitors (bortezomib), HDAC and EZH2 inhibitors are in clinical use |
| Neurodegeneration | Hyperphosphorylated tau, ubiquitinated inclusions, O-GlcNAc changes, $\alpha$-synuclein phosphorylation (S129) | Causality of specific PTMs is still under study |
| Diabetes | Glycation (HbA1c), O-GlcNAc, insulin processing defects | HbA1c reflects average glycemia over roughly 2-3 months |
| Immunity and infection | Glycosylation of viral spikes, ubiquitin signaling in innate sensing (NF-$\kappa$B, cGAS-STING), ISGylation, viral protease processing | Viral polyproteins (HIV, SARS-CoV-2) are cleaved by viral proteases, which are drug targets |
| Cardiovascular and coagulation | $\gamma$-carboxylation, glycosylation of coagulation factors | Warfarin therapy |
| Autoimmunity | Citrullinated peptides (rheumatoid arthritis), deamidated gluten peptides (celiac disease) | Anti-CCP antibodies as diagnostic markers |
| Aging | Accumulated glycation, carbonylation, deamidation, racemization | Contribute to long-lived protein damage, such as in the lens |
| Rare genetic disease | Congenital disorders of glycosylation, lysosomal enzyme targeting defects (mannose 6-phosphate pathway, as in I-cell disease) | Genotype-phenotype relationships vary |

**Example: lysosomal enzyme targeting.** Lysosomal hydrolases acquire a mannose 6-phosphate (M6P) tag in the Golgi, added by GlcNAc-1-phosphotransferase followed by uncovering enzyme. The M6P receptor recognizes the tag and delivers the enzyme to lysosomes. Defects in GlcNAc-1-phosphotransferase cause mucolipidosis II (I-cell disease), in which lysosomal enzymes are secreted instead of delivered.

---

### Cellular Location of PTM Machinery

```mermaid
flowchart TD
    R["Ribosome (cytosol)"] --> N["Cotranslational: Met removal, N-acetylation, myristoylation"]
    R --> ER["ER: signal peptide cleavage, N-glycosylation, disulfide bonds, GPI anchors"]
    ER --> G["Golgi: glycan elaboration, O-glycosylation, sulfation, proprotein convertases"]
    G --> L["Lysosome: M6P-dependent enzyme delivery"]
    G --> S["Secretory granule: peptide hormone processing, amidation"]
    R --> C["Cytosol and nucleus: phosphorylation, ubiquitination, SUMOylation, O-GlcNAc, acetylation, methylation"]
    R --> M["Mitochondria: lipoylation, acetylation, presequence cleavage"]
```

---

### Common Pitfalls

- Treating a PTM identified by mass spectrometry as functionally important without validation. Many sites are low-stoichiometry and may not be functional.
- Assuming a phosphomimetic mutation (Ser to Asp/Glu) fully reproduces phosphorylation. The charge and geometry differ, so conclusions should be supported by additional evidence.
- Ignoring residue-level competition. The same Lys can carry acetyl, methyl, ubiquitin, or SUMO, and each outcome differs.
- Assuming all ubiquitination leads to degradation. Chain linkage and context determine the outcome (for example, K63 chains and monoubiquitination typically do not signal proteasomal degradation).
- Using the Western blot signal from a PTM-specific antibody without validation by controls (phosphatase treatment, mutant protein, knockdown).
- Confusing sample-preparation artifacts with biological PTMs (for example, carbamidomethylation after iodoacetamide treatment, artificial oxidation, deamidation during digestion).
- Confusing acetylation (+42.011 Da) with trimethylation (+42.047 Da) in mass spectrometry.
- Assuming that all PTMs are enzymatically catalyzed. Glycation, carbonylation, and some acylations can occur nonenzymatically.
- Generalizing histone-mark effects. Associations such as H3K4me3 with active promoters are tendencies, and effects depend on genomic context and co-occurring marks.
- Assuming human PTM patterns apply to bacterial, yeast, or plant proteins. Pathways and consensus motifs differ, and this affects recombinant protein production, where *E. coli* cannot perform most eukaryotic glycosylation.

---

### Conclusion

Posttranslational modifications convert a relatively fixed set of gene products into a dynamic, regulated, and diverse population of proteoforms. Small chemical changes (phosphorylation, acetylation, methylation), conjugation of proteins (ubiquitin, SUMO), glycosylation, lipidation, redox chemistry, and proteolytic processing together control enzyme activity, localization, stability, and interaction networks. Writer-eraser-reader systems give reversible PTMs rapid and tunable signaling properties, while crosstalk between modifications integrates multiple inputs. Studying PTMs requires specific enrichment, high-resolution mass spectrometry, validated reagents, and functional tests, and defects in PTM pathways contribute to cancer, neurodegeneration, metabolic disease, and rare genetic disorders. Many PTMs are also the targets of established and emerging therapies.

**Related Topics**

- Protein kinases, phosphatases, and phosphoproteomics
- Ubiquitin-proteasome system and targeted protein degradation (PROTACs)
- Histone modifications and the epigenetic code
- N-linked and O-linked glycosylation pathways and ER quality control
- Protein lipidation and membrane targeting
- Signal peptides, protein translocation, and secretory pathway processing
- Protein folding, chaperones, and disulfide bond formation
- Redox signaling and cysteine modification
- Mass spectrometry-based proteomics and top-down proteoform analysis
- PTM crosstalk and network biology
- Prokaryotic PTMs and two-component signaling
- Congenital disorders of glycosylation
- Proteolytic cascades: caspases, coagulation, and complement