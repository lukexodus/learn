## mRNA Capping and Polyadenylation


### Overview

**mRNA capping** and **polyadenylation** are two co-transcriptional modifications that mark the two ends of a eukaryotic RNA polymerase II (Pol II) transcript destined to become a messenger RNA (mRNA). The **5′ cap** is a 7-methylguanosine linked to the first transcribed nucleotide through an unusual 5′–5′ triphosphate bridge. The **3′ poly(A) tail** is a stretch of adenosine residues added after endonucleolytic cleavage of the nascent transcript. Together with splicing, these modifications convert a primary transcript (pre-mRNA) into a mature mRNA that is protected from degradation, exported from the nucleus, and efficiently translated.

**Key Points**

- Capping occurs when the nascent RNA is only about 20–30 nucleotides long, soon after Pol II leaves the promoter, and is guided by the Ser5-phosphorylated C-terminal domain (CTD) of Pol II.
- The cap is built in three enzymatic steps: removal of the terminal phosphate (RNA triphosphatase), addition of GMP (guanylyltransferase), and methylation of guanine at N7 (guanine-N7 methyltransferase).
- Cap-binding proteins recognize the cap: **CBC** (nuclear cap-binding complex) during processing and export, and **eIF4E** in the cytoplasm during translation initiation.
- Polyadenylation is a two-step reaction: **endonucleolytic cleavage** at the poly(A) site (PAS), then addition of a poly(A) tail (about 200–250 adenosines in mammals, about 70–90 in budding yeast) [approximate; varies by organism and transcript].
- Core cleavage and polyadenylation signals include the **AAUAAA** hexamer (or a close variant), a U- or GU-rich downstream element (DSE), and the cleavage site (often a CA dinucleotide).
- **Alternative polyadenylation (APA)** allows a single gene to produce mRNAs with different 3′ untranslated regions (UTRs) or different coding sequences.
- Replication-dependent histone mRNAs and some other transcripts are exceptions: they are not polyadenylated and use a stem-loop-based 3′ end.
- Cap and poly(A) tail are connected through a "closed-loop" mRNP architecture (eIF4E–eIF4G–PABP) that enhances translation and protects the mRNA.

### Historical Development

| Year | Milestone |
| --- | --- |
| 1971–1972 | Poly(A) tails identified on eukaryotic mRNAs (Darnell, Perry, Lee, and colleagues) and on viral RNAs. |
| 1974–1975 | The 5′ cap structure is discovered on viral and cellular mRNAs (Furuichi, Shatkin, Rottman, Perry, and colleagues) and described as m7G(5′)ppp(5′)N. |
| 1980s | AAUAAA is established as the polyadenylation signal (Proudfoot and Brownlee, 1976, first noted the conservation). Cleavage and polyadenylation factors are fractionated from nuclear extracts. |
| 1990s | Capping enzyme is cloned and shown to bind the Pol II CTD (Shuman, McCracken, Bentley, and others). CPSF and CstF are purified and characterized. |
| 2000s | Mechanisms of cap-binding by eIF4E and CBC are determined structurally. Co-transcriptional coupling of capping, splicing, and 3′ end processing is established. |
| 2010s | Cap-proximal 2′-O-methylation (cap1) is linked to self versus non-self RNA discrimination in innate immunity (IFIT proteins, RIG-I, MDA5). Structure of the CPSF–PAS complex is solved, defining the roles of WDR33 and CPSF30 in AAUAAA recognition. |
| 2010s–2020s | Cryo-EM structures of mammalian CPSF, CstF, and cleavage complexes. Discovery of NAD⁺ and other non-canonical caps, and of widespread regulation by APA. mRNA vaccines highlight the importance of cap analogs and poly(A) tails in therapeutic RNA design. |

### Overview Diagram of mRNA Maturation Ends

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img">
<title>Co-transcriptional capping and 3′ end processing (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Co-transcriptional capping and 3′ end processing (svg_diagram)</text>
<line x1="30" y1="150" x2="770" y2="150" stroke="#1f2937" stroke-width="4" />
<text x="30" y="175" font-family="sans-serif" font-size="12" fill="#111111">promoter</text>
<text x="700" y="175" font-family="sans-serif" font-size="12" fill="#111111">poly(A) site</text>
<ellipse cx="170" cy="120" rx="55" ry="38" fill="#e8f0fe" stroke="#1f2937" stroke-width="2" />
<text x="170" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Pol II</text>
<text x="170" y="134" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">CTD Ser5-P</text>
<ellipse cx="620" cy="120" rx="55" ry="38" fill="#e8f0fe" stroke="#1f2937" stroke-width="2" />
<text x="620" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Pol II</text>
<text x="620" y="134" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">CTD Ser2-P</text>
<path d="M150,95 C120,60 90,70 70,60" fill="none" stroke="#9a3412" stroke-width="3" marker-end="url(#m1)" />
<rect x="30" y="40" width="110" height="30" rx="6" fill="#fef7e0" stroke="#1f2937" />
<text x="85" y="60" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">m7G cap (5′ end)</text>
<rect x="215" y="215" width="180" height="40" rx="6" fill="#e6f4ea" stroke="#1f2937" />
<text x="305" y="239" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Splicing (spliceosome)</text>
<rect x="560" y="205" width="200" height="50" rx="6" fill="#fce8e6" stroke="#1f2937" />
<text x="660" y="226" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">CPSF, CstF: cleavage</text>
<text x="660" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">+ poly(A) polymerase</text>
<line x1="305" y1="215" x2="305" y2="154" stroke="#1f2937" stroke-width="2" marker-end="url(#m1)" />
<line x1="660" y1="205" x2="660" y2="154" stroke="#1f2937" stroke-width="2" marker-end="url(#m1)" />
<text x="400" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">CTD phosphorylation pattern shifts from Ser5-P to Ser2-P</text>
</svg>

### The 5′ Cap

#### Structure

The canonical cap, called **cap 0**, is **m⁷G(5′)ppp(5′)N**, where the 7-methylguanosine is joined to the 5′ carbon of the first nucleotide of the transcript by a triphosphate bridge, and the linkage is 5′–5′, in contrast to the usual 5′–3′ phosphodiester bond in RNA. The positive charge on N7-methylated guanine (the cap is cationic at physiological pH) underlies much of its recognition by cap-binding proteins.

| Cap type | Structure | Occurrence |
| --- | --- | --- |
| **Cap 0** | m⁷GpppN₁ | All eukaryotes (yeast mRNAs are typically cap 0) |
| **Cap 1** | m⁷GpppN₁m (2′-O-methyl on the first nucleotide) | Most metazoan mRNAs |
| **Cap 2** | m⁷GpppN₁mN₂m (2′-O-methyl on first and second nucleotides) | A subset of mammalian mRNAs |
| **m⁶Am cap variant** | m⁷GpppA<sub>m</sub> with N⁶-methyl when N₁ is 2′-O-methyladenosine | Many mammalian mRNAs; modification by PCIF1 [functional consequences under investigation] |
| **TMG (trimethylguanosine) cap** | m²,²,⁷G | snRNAs and snoRNAs (not mRNAs) |
| **γ-monomethyl phosphate cap** | Methylated 5′ phosphate | U6 snRNA (Pol III), 7SK |
| **Non-canonical caps** | NAD⁺, FAD, CoA, and other metabolites | Found on subsets of bacterial and eukaryotic RNAs [biological role under study] |

#### Capping Pathway

Capping is catalyzed by three activities, which are on separate proteins in yeast and on two proteins in mammals.

| Step | Reaction | Yeast enzyme | Mammalian enzyme |
| --- | --- | --- | --- |
| 1. RNA triphosphatase (RTase) | pppN-RNA → ppN-RNA + Pi | Cet1 | RNGTT (RNA guanylyltransferase and 5′-phosphatase), N-terminal domain |
| 2. RNA guanylyltransferase (GTase) | ppN-RNA + GTP → GpppN-RNA + PPi | Ceg1 | RNGTT, C-terminal domain |
| 3. Guanine-N7 methyltransferase (N7-MTase) | GpppN-RNA + AdoMet → m⁷GpppN-RNA + AdoHcy | Abd1 | RNMT (with the activating subunit RAM) |
| 4. Cap-proximal 2′-O-methyltransferase (cap 1 formation) | m⁷GpppN-RNA + AdoMet → m⁷GpppN<sub>m</sub>-RNA | Not present | CMTR1 (cap 1), CMTR2 (cap 2 on some RNAs) |

The guanylyltransferase reaction proceeds through a covalent **enzyme–GMP intermediate** (a lysine–phosphoramidate bond):

$$\text{E} + \text{GTP} \rightleftharpoons \text{E-pG} + \text{PP}_i$$



$$\text{E-pG} + \text{ppN-RNA} \rightarrow \text{GpppN-RNA} + \text{E}$$

AdoMet is S-adenosylmethionine, the methyl donor, and AdoHcy is S-adenosylhomocysteine.

```mermaid
flowchart TD
    A["Nascent RNA with 5' triphosphate: pppN-RNA"] --> B["RNA triphosphatase removes gamma phosphate"]
    B --> C["5' diphosphate: ppN-RNA"]
    C --> D["Guanylyltransferase: GTP gives GMP via enzyme-GMP intermediate"]
    D --> E["GpppN-RNA"]
    E --> F["Guanine-N7 methyltransferase (RNMT/RAM): m7GpppN-RNA, cap 0"]
    F --> G["CMTR1 adds 2'-O-methyl to first nucleotide: cap 1"]
    G --> H["CBC binds the cap: processing, export, quality control"]
```

#### Coupling of Capping to Transcription

- The capping enzyme (RNGTT) binds the **Ser5-phosphorylated CTD** of Pol II, which is deposited by the TFIIH kinase CDK7 during initiation and early elongation.
- The enzyme is also stimulated by the elongation factor **DSIF (Spt4/Spt5)**, and the **NELF** complex can contribute to a checkpoint: promoter-proximal pausing is partly sensitive to capping status, so Pol II can pause at about 20–60 nucleotides until the nascent RNA is capped.
- Capping occurs when the nascent transcript is about 20–30 nt long, which is when its 5′ end emerges from the exit channel of Pol II.
- The methyltransferase RNMT is regulated by its activating partner **RAM** and by growth-related signals (for example, MYC upregulates cap methylation and capping enzymes).

#### Quality Control of the Cap

- **Pol II checkpoint:** Uncapped transcripts are targeted for degradation by 5′→3′ exonucleases. In yeast, **Rat1–Rai1** (Xrn2 and Dxo1 in humans) degrade transcripts with unmethylated or incompletely capped 5′ ends and can terminate transcription of defectively capped RNAs.
- **DXO/Dxo1** has decapping and pyrophosphohydrolase activity and can remove incomplete caps and some non-canonical caps (such as NAD⁺).
- **Innate immune surveillance:** Cytoplasmic sensors (RIG-I, IFIT1, and IFIT5) bind uncapped (5′-triphosphate) or cap 0 RNA, while cap 1 and cap 2 act as markers of "self" RNA. Many viruses encode their own capping and 2′-O-methyltransferase enzymes to avoid detection.

#### Functions of the Cap

| Function | Mechanism |
| --- | --- |
| **Protection** | Blocks 5′→3′ exonucleases (Xrn1 in the cytoplasm), which require a 5′ monophosphate; the cap must first be removed by decapping enzymes |
| **Pre-mRNA processing** | CBC promotes recruitment of the U1 snRNP at the first intron, enhancing splicing of the cap-proximal intron |
| **3′ end processing** | CBC interacts with factors that influence cleavage and polyadenylation of the first transcribed region (including through NELF-associated and ARS2-related paths) |
| **Nuclear export** | CBC (CBP80/CBP20) and ARS2, together with export adapters such as ALYREF and TREX, support mRNA loading onto the export receptor NXF1–NXT1 |
| **Translation initiation** | In the cytoplasm, eIF4E replaces CBC and binds the cap (**pioneer round** versus **steady-state** translation); eIF4E–eIF4G–eIF4A (eIF4F) recruits the 43S pre-initiation complex |
| **Immune self-recognition** | 2′-O-methylation at cap 1 blocks recognition by IFIT1 and by RIG-I and MDA5 |
| **snRNA biogenesis** | CBC and the m⁷G cap guide snRNA export; the cap is later hypermethylated to TMG by TGS1 |

#### Decapping

Decapping removes the cap to expose a 5′ monophosphate and is a committed step in mRNA decay.

| Enzyme or complex | Role |
| --- | --- |
| **DCP2** (with DCP1 and enhancers EDC3, EDC4, Pat1, and the Lsm1–7 complex) | Main cytoplasmic decapping enzyme (Nudix hydrolase), cleaving between the α and β phosphates to release m⁷GDP and a 5′-monophosphate RNA |
| **DcpS** | Scavenger decapping enzyme that hydrolyzes the remaining cap structure (m⁷GpppN) after exosomal 3′→5′ decay |
| **Nudt16** and other Nudix enzymes | Decap subsets of RNAs including snoRNAs |
| **DXO** | Pyrophosphohydrolase and decapping enzyme for aberrant caps |

Decapping is regulated by deadenylation (see below), translation efficiency, RNA-binding proteins, and microRNA pathways. Decapping factors concentrate in cytoplasmic **P-bodies**, although P-body formation is not required for decay.

#### Cap-Binding Proteins

| Protein | Location | Function |
| --- | --- | --- |
| **CBC (CBP80/NCBP1 and CBP20/NCBP2)** | Nucleus (and pioneer round of translation) | Binds cap; promotes splicing, 3′ end processing, export; ARS2 (SRRT) helps coordinate with RNA decay and processing (PAXT, NEXT complexes) |
| **eIF4E** | Cytoplasm | Binds cap via two conserved tryptophans; recruited to eIF4G; its availability is controlled by **4E-BPs** (hypophosphorylated 4E-BPs bind eIF4E and block translation; mTORC1 phosphorylates 4E-BP to release eIF4E) |
| **4EHP (eIF4E2)** | Cytoplasm | Cap-binding protein that, with GIGYF2, can repress translation of specific mRNAs |
| **IFIT1** | Cytoplasm (interferon-induced) | Binds cap 0 RNA and sequesters it from the translation machinery |
| **DcpS and others** | Cytoplasm | Cap hydrolysis |

### Cap Analogs and Therapeutic RNA

| Reagent | Description |
| --- | --- |
| m⁷GpppG (standard cap analog) | Can be incorporated in either orientation by T7 RNA polymerase, so only about half of the capped RNA is functional |
| **ARCA** (anti-reverse cap analog; 3′-O-methyl-m⁷GpppG) | Incorporated only in the forward orientation |
| **CleanCap** (trinucleotide cap 1 analogs, such as m⁷GpppAmG) | Co-transcriptional capping with high efficiency and direct formation of cap 1 |
| **Vaccinia capping enzyme (D1/D12) with 2′-O-methyltransferase** | Post-transcriptional enzymatic capping of IVT RNA to cap 0 or cap 1 |

mRNA vaccines and therapeutics use IVT RNA with a cap 1 structure, modified nucleosides (such as N1-methylpseudouridine), and a defined poly(A) tail to maximize translation and reduce innate immune activation.

### Cleavage and Polyadenylation

#### The Polyadenylation Signal

| Element | Position and sequence | Function |
| --- | --- | --- |
| **Upstream sequence elements (USE)** | Variable; U-rich, upstream of the hexamer | Enhance processing at some sites |
| **Polyadenylation signal (AAUAAA)** | About 10–30 nt upstream of the cleavage site | Recognized by CPSF (WDR33 and CPSF30); variants such as AUUAAA are the second most common |
| **Cleavage site** | Typically a CA dinucleotide (preference for CA, then UA or GA) | Position of endonucleolytic cleavage by CPSF73 |
| **Downstream sequence element (DSE)** | U- or GU-rich, about 20–40 nt downstream of the cleavage site | Bound by CstF64; enhances cleavage |
| **UGUA motifs** | Upstream, bound by CFIm | Enhance and shape selection of the poly(A) site |

[Roughly half of human PAS use AAUAAA, with other single-nucleotide variants contributing smaller fractions, and about a few percent lack a recognizable hexamer; exact proportions depend on the annotation.]



```
5'-...UGUA...[AAUAAA]-(10-30 nt)-CA-(GU-rich DSE, 20-40 nt)...-3'
              hexamer          cleavage       downstream element
```

#### The Mammalian 3′ End Processing Machinery

| Complex | Subunits | Function |
| --- | --- | --- |
| **CPSF** (cleavage and polyadenylation specificity factor) | CPSF160 (CPSF1), CPSF100 (CPSF2), **CPSF73 (CPSF3, endonuclease)**, CPSF30 (CPSF4), WDR33, hFip1 (FIP1L1); with symplekin as a scaffold | Recognizes AAUAAA (WDR33 and CPSF30); cleaves the RNA (CPSF73, a metallo-β-lactamase fold nuclease); hFip1 tethers poly(A) polymerase |
| **CstF** (cleavage stimulation factor) | CstF77 (CSTF3), CstF64 (CSTF2; CSTF2T in some tissues), CstF50 (CSTF1) | CstF64 binds the GU-rich DSE; CstF77 is a dimerization scaffold; promotes cleavage |
| **CFIm** (cleavage factor I) | CFIm25 (NUDT21) with CFIm59 or CFIm68 | Binds UGUA upstream elements; a major regulator of APA site choice |
| **CFIIm** (cleavage factor II) | Clp1 (CLP1) and PCF11 | PCF11 binds the Pol II CTD and is implicated in both cleavage and transcription termination; Clp1 has RNA 5′-kinase activity |
| **Symplekin** | Scaffold | Binds CPSF, CstF, and other factors; also participates in histone mRNA 3′ processing |
| **Poly(A) polymerase (PAP)** | PAPOLA, PAPOLG, PAPOLB (testis) | Adds the poly(A) tail to the cleaved 3′ OH |
| **PABPN1** (nuclear poly(A)-binding protein) | RNA-binding protein with RRM and arginine-rich regions | Binds the growing tail, stimulates PAP processivity, and controls tail length |
| **PP1 and PP2A** (in some descriptions) | Phosphatases | Regulate CTD and processing-factor phosphorylation [some roles remain under study] |

The yeast equivalent is organized into **CPF (cleavage and polyadenylation factor)**, **CF IA**, and **CF IB (Hrp1)** complexes, with Ysh1 as the endonuclease (homolog of CPSF73) and Pap1 as the poly(A) polymerase.

#### Two-Step Reaction

1. **Cleavage.** After recognition of the PAS, CPSF73 cleaves the pre-mRNA phosphodiester bond at the cleavage site. This leaves a 5′ product with a 3′-hydroxyl (the upstream RNA) and a downstream fragment with a 5′ monophosphate.
2. **Polyadenylation.** PAP uses ATP to add AMP residues to the 3′-OH:

$$\text{RNA-OH} + n\,\text{ATP} \rightarrow \text{RNA-(A)}_n\text{-OH} + n\,\text{PP}_i$$

Poly(A) tail synthesis is slow and distributive at first (dependent on CPSF), then becomes fast and processive once PABPN1 binds about 11–14 adenosines, until the tail reaches roughly 250 nt in mammals, when PABPN1 and CPSF together act as a **molecular ruler** [the ruler model is a working description, and details are still being investigated].

```mermaid
flowchart TD
    A["Pol II transcribes through the poly(A) signal"] --> B["CPSF (WDR33, CPSF30) binds AAUAAA; CstF binds GU-rich DSE"]
    B --> C["CFIm and CFIIm assemble; Pol II CTD Ser2-P helps recruitment"]
    C --> D["CPSF73 cleaves pre-mRNA: upstream 3'-OH, downstream 5'-P"]
    D --> E["Poly(A) polymerase adds A residues (slow, CPSF-dependent)"]
    E --> F["PABPN1 binds about 11-14 A: rapid processive extension"]
    F --> G["Tail reaches about 200-250 nt: extension stops"]
    G --> H["Mature mRNA with cap and poly(A) tail, exported by NXF1"]
    D --> I["Downstream RNA degraded by Xrn2: contributes to Pol II termination"]
```

#### Coupling to Transcription Termination

The downstream fragment generated by cleavage has a 5′ monophosphate, a substrate for the 5′→3′ exonuclease **Xrn2** (Rat1 in yeast). In the **torpedo model**, Xrn2 degrades the RNA until it reaches Pol II and helps dislodge it. In the **allosteric model**, transcription through the PAS leads to loss of elongation factors and changes in CTD phosphorylation, making Pol II termination-competent. Both mechanisms likely contribute. Termination typically occurs several hundred to a few thousand nucleotides downstream of the PAS [varies by gene].

#### CTD Code at the 3′ End

During elongation, Ser2 phosphorylation of the Pol II CTD (CDK9 and CDK12/13) increases toward the 3′ end of genes, while Ser5-P declines. Ser2-P recruits 3′ end processing factors (for example, through the CTD-interacting domain of PCF11), whereas Thr4-P and Tyr1 modifications also contribute to recruitment and termination in some contexts [details vary between species].

### Alternative Polyadenylation (APA)

Most mammalian genes (often cited as about 70%) have more than one poly(A) site [approximate; estimates depend on the dataset].

| APA type | Description | Consequence |
| --- | --- | --- |
| **Tandem 3′ UTR APA** | Multiple PAS within the same terminal exon | Same protein, but different 3′ UTR length and regulatory content (miRNA sites, RNA-binding protein motifs, AU-rich elements) |
| **Intronic APA** | PAS located within an upstream intron or internal exon | Truncated protein isoforms (including secreted versus membrane-bound forms) |
| **Alternative terminal exon** | Competition between alternative last exons | Different C-terminal protein sequence and 3′ UTR |

**Regulatory principles**

- **Proximal versus distal choice:** Proximal sites (shorter 3′ UTRs) are favored by high levels of core processing factors, rapid cell proliferation, or reduced CFIm25 activity. Distal sites are favored in differentiated cells, neurons, and during embryonic development in many systems [general trend; many exceptions].
- **Regulators:** CFIm (NUDT21) promotes distal site usage when abundant. Other regulators include PABPN1 (suppresses proximal sites in some cases), FIP1L1, hnRNP proteins, and tissue-specific factors such as nuclear ELAVL proteins and NOVA.
- **Interplay with splicing:** U1 snRNP binding to 5′ splice-site-like sequences suppresses premature cleavage and polyadenylation in introns (**telescripting**). U1 inhibition can lead to widespread premature termination.
- **Kinetic coupling:** Slow Pol II elongation favors use of proximal sites, while faster elongation shifts usage distally.
- **Chromatin and epigenetics:** Histone marks and DNA methylation affect PAS choice [correlative, with some mechanistic support].

**Functional consequences**

| Effect | Mechanism |
| --- | --- |
| mRNA stability | Longer 3′ UTRs contain more destabilizing elements (AREs, miRNA sites, m⁶A sites), but exceptions are frequent |
| Translation | 3′ UTR isoforms can differ in translational efficiency |
| Localization | Long 3′ UTR isoforms contain zip codes that localize mRNAs (for example, in neurons) |
| Protein localization | 3′ UTR-dependent protein localization (for example, through assembly of cotranslational complexes) has been reported [mechanism proposed for specific cases] |
| Disease | 3′ UTR shortening in many cancers can increase oncogene expression by escaping miRNA regulation; mutations in PAS (for example, AATAAA to AATAAG in *HBA2* in α-thalassemia, or in *FOXP3* in IPEX syndrome) cause disease |

**Example (scoring candidate polyadenylation signals)**

```python
import re

PAS_VARIANTS = {
    "AATAAA": 1.00,
    "ATTAAA": 0.60,
    "AGTAAA": 0.25,
    "TATAAA": 0.20,
    "CATAAA": 0.15,
    "GATAAA": 0.15,
    "AATATA": 0.15,
    "AATACA": 0.15,
    "AATAGA": 0.10,
    "ACTAAA": 0.10,
}

def find_pas(seq):
    seq = seq.upper().replace("U", "T")
    hits = []
    for variant, weight in PAS_VARIANTS.items():
        for m in re.finditer(variant, seq):
            hits.append((m.start(), variant, weight))
    return sorted(hits)

# Illustrative sequence with a canonical signal followed by a CA cleavage site and a GU-rich element
seq = "GGCTTAATAAAGCTCCAGACATTTTTGTGTTGTTGCTAG"
for pos, variant, weight in find_pas(seq):
    print(f"position {pos:>2}: {variant} (relative weight {weight})")
```

**Output**



```
position  4: AATAAA (relative weight 1.0)
```

The relative weights are illustrative and not experimentally calibrated values. Real PAS prediction uses the surrounding sequence context, upstream and downstream elements, and trained models.

### The Poly(A) Tail in the Cytoplasm

#### Poly(A)-Binding Protein

| Protein | Location | Function |
| --- | --- | --- |
| **PABPN1** | Nucleus | Tail length control during synthesis; nuclear export and quality control; in oculopharyngeal muscular dystrophy (OPMD), an expanded polyalanine tract causes aggregation |
| **PABPC1 (PABP)** | Cytoplasm | Binds the tail along its length (each PABP covers about 25–30 adenosines); interacts with eIF4G (closed-loop), with eRF3, and with PAN2–PAN3 and CCR4–NOT deadenylases |

#### Closed-Loop Model

The 5′ cap, eIF4E, eIF4G, PABPC1, and the poly(A) tail form a circular messenger ribonucleoprotein (mRNP). This arrangement:

- Stimulates translation initiation (synergy between cap and tail).
- Promotes ribosome recycling by bringing terminating ribosomes near the 5′ end.
- Protects both ends of the mRNA from decay.

The closed-loop is supported by *in vitro* reconstitution, biochemical data, and atomic force microscopy studies. Its prevalence and dynamics in cells remain under study.

#### Cytoplasmic Polyadenylation

In some contexts the poly(A) tail is lengthened in the cytoplasm to activate translation. Examples:

- **Oocyte maturation and early embryogenesis** (*Xenopus*, mouse, *Drosophila*): mRNAs with a **cytoplasmic polyadenylation element (CPE)**, UUUUAU, are bound by **CPEB**, which recruits the cytoplasmic poly(A) polymerase **GLD2 (TENT2)** and the deadenylase PARN. Phosphorylation of CPEB (for example, by Aurora A) displaces PARN, which allows net elongation.
- **Neuronal activity-dependent translation** at synapses, involving CPEB isoforms.

#### Deadenylation and mRNA Decay

Bulk mRNA decay in eukaryotes begins with **deadenylation**, followed by decapping and exonucleolytic degradation.

| Step | Enzyme | Role |
| --- | --- | --- |
| Initial trimming | **PAN2–PAN3** | Trims the tail to about 110 nt in mammals (a poly(A) tail of about 60–80 in yeast), and regulated by PABPC1 |
| Major deadenylation | **CCR4–NOT** (catalytic subunits CNOT6/6L and CNOT7/8) | Removes the bulk of the tail; recruited by miRNA-induced silencing complexes (through TNRC6), by Roquin, TTP, and others |
| Specialized deadenylation | **PARN** | Used in specific contexts (for example, in oocytes, and in snoRNA and miRNA processing) |
| Decapping | DCP1–DCP2 and activators | Triggered when the tail is short (often below about 10–15 nt) |
| 5′→3′ decay | **XRN1** | Degrades the decapped RNA |
| 3′→5′ decay | **Exosome with SKI complex** | Degrades deadenylated RNA from the 3′ end, followed by DcpS removal of the cap |

Poly(A) tail length is a dynamic feature, and recent global measurements (TAIL-seq, PAL-seq, nanopore sequencing) show that tail length of a given mRNA can be dissociated from its translational efficiency in somatic cells (for example, tail length correlates positively with translation efficiency in early embryos but not in most steady-state somatic cells) [observation is based on specific systems and methods].

**Example (modeling mRNA decay driven by deadenylation)**

A simplified model has the poly(A) tail shortening at a constant rate $r$ (nt per minute) from an initial length $L_0$. Decapping and decay begin when the tail reaches a threshold length $L_{th}$. The lag before decay is:

$$t_{lag} = \frac{L_0 - L_{th}}{r}$$

```python
def lag_before_decay(L0, L_th, rate_nt_per_min):
    return (L0 - L_th) / rate_nt_per_min

# Illustrative: 200-nt tail, decay triggers at 15 nt
for rate in (2, 5, 10):
    print(f"deadenylation rate {rate:>2} nt/min -> lag = {lag_before_decay(200, 15, rate):.1f} min")
```

**Output**



```
deadenylation rate  2 nt/min -> lag = 92.5 min
deadenylation rate  5 nt/min -> lag = 37.0 min
deadenylation rate 10 nt/min -> lag = 18.5 min
```

The values are illustrative. Real tail shortening is not constant, is biphasic (PAN2–PAN3 followed by CCR4–NOT), and is regulated by transcript-specific factors.

#### Non-Templated 3′ Modifications

- **Uridylation** by TUT4/TUT7 (and TUT1 on U6 snRNA) of short-tailed mRNAs promotes decapping and decay through Lsm1–7 and DIS3L2.
- **Guanylation or mixed tails** can protect poly(A) tails from CCR4–NOT in some conditions, lengthening mRNA half-life [recent finding; generality being studied].
- **Oligo(A) on histone mRNAs and non-coding RNAs** is associated with turnover.

### Non-Polyadenylated mRNAs and Alternative 3′ End Formation

| Class | 3′ end formation | Features |
| --- | --- | --- |
| **Replication-dependent histone mRNAs (metazoans)** | Cleavage downstream of a conserved stem-loop, directed by **SLBP** (stem-loop binding protein) and **U7 snRNP** (U7 snRNA base-pairs with the histone downstream element, HDE); cleavage by CPSF73 with symplekin | No poly(A) tail; stem-loop and SLBP regulate stability, export, and translation. Levels are coupled to DNA replication, so histone mRNAs are degraded when S phase ends |
| **Replication-independent histone variants** | Usually polyadenylated | Expressed throughout the cell cycle |
| **snRNAs (Pol II)** | **Integrator complex** (INTS11 is a CPSF73 paralog) cleaves a 3′ box | No poly(A) tail |
| **Bacterial mRNAs** | Typically not polyadenylated; short poly(A) tails added by PAP I promote decay | Poly(A) functions in degradation rather than stabilization |
| **Mitochondrial mRNAs (mammals)** | Poly(A) added by mtPAP; short tails (about 45 nt) | Tails complete stop codons (UAA) in several transcripts |
| **Poly(A)-independent 3′ ends** | Some viral and cellular RNAs use ribozyme cleavage, tRNA-like structures, or triple-helix structures | Examples: MALAT1 and MENβ lncRNAs, whose 3′ ends are generated by RNase P cleavage and stabilized by a triple helix |

### Polyadenylation in Other Domains and Systems

| System | Features |
| --- | --- |
| **Yeast (*S. cerevisiae*)** | CPF–CF IA–CF IB machinery; poly(A) signal is more degenerate (efficiency element, positioning element, and cleavage site); tail about 70–90 nt |
| **Plants** | Larger, more degenerate poly(A) signals (far upstream elements, near upstream elements, cleavage site); widespread APA and FCA/FY-mediated regulation (for example, of *FCA* itself) |
| **Archaea** | Some archaeal RNAs have poly(A)-rich tails added by polynucleotide phosphorylase or related enzymes, which promote degradation in the archaeal exosome rather than stability [limited data] |
| **Viruses** | Many positive-strand RNA viruses and DNA viruses use host or viral polyadenylation. Poxviruses encode a poly(A) polymerase; vaccinia capping enzyme (D1/D12) is widely used in the laboratory |
| **Trypanosomes** | Use *trans*-splicing of a spliced leader (with a hypermethylated cap 4) to a polycistronic precursor, coupled to polyadenylation of the upstream gene |

### Regulation and Signaling

| Level | Mechanism |
| --- | --- |
| **Transcriptional coupling** | CTD phosphorylation state, elongation rate, and Pol II pausing influence capping and PAS choice |
| **Growth signals** | MYC, mTOR, and ERK signaling regulate capping enzyme activity and cap methylation; mTORC1 regulates eIF4E availability through 4E-BP |
| **Cell differentiation and proliferation** | Global shifts in APA (short 3′ UTRs in proliferating cells, long in differentiated tissues, and the reverse in some systems) |
| **Stress and cell cycle** | Stress and DNA damage change 3′ end processing (for example, inhibition of cleavage by BARD1–CstF50 in some conditions) |
| **RNA modifications** | m⁶A in 3′ UTRs and near stop codons influences APA and stability through YTHDF readers; m⁶Am at the cap affects stability [functional effects are context-dependent] |
| **Alternative cap-binding proteins** | eIF4E family members and 4EHP direct translation of specific mRNA subsets |
| **Disease-related changes** | Mutation or misregulation of 3′ end factors (CFIm25, FIP1L1–PDGFRA fusion in hypereosinophilic syndrome) |

### Inhibitors and Chemical Tools

| Agent | Target and effect |
| --- | --- |
| **Cordycepin (3′-deoxyadenosine)** | Chain terminator for poly(A) synthesis; blocks poly(A) addition and, at higher concentrations, other RNA synthesis |
| **Sinefungin and S-adenosylhomocysteine analogs** | Inhibit AdoMet-dependent cap methyltransferases |
| **Ribavirin (a GTP analog)** | Can be incorporated into cap structures and inhibit viral capping and polymerases; multiple mechanisms of antiviral action [mechanism depends on virus] |
| **4EGI-1, ribavirin (eIF4E binding), and 4E-BP mimetics** | Interfere with eIF4E–eIF4G interaction or cap binding |
| **JTE-607** | Inhibitor of CPSF73 (a prodrug converted by cellular esterases) that blocks 3′ end cleavage |
| **Rapamycin and mTOR kinase inhibitors** | Reduce 4E-BP phosphorylation and cap-dependent translation |
| **Triptolide, THZ1, and flavopiridol** | Inhibit TFIIH XPB, CDK7, or CDK9, reducing CTD phosphorylation that guides capping and 3′ processing |
| **Morpholino or antisense oligonucleotides to PAS** | Block PAS selection, used as research tools and for experimental therapeutics |

### Experimental Methods

| Method | Application |
| --- | --- |
| **Cap analysis of gene expression (CAGE) and variants (nanoCAGE, PRO-cap, STRIPE-seq)** | Genome-wide mapping of capped 5′ ends and transcription start sites |
| **Oligo-capping and 5′ RACE** | Identify the 5′ ends of capped transcripts |
| **TAP/TEX/Terminator 5′-phosphate-dependent exonuclease treatments** | Distinguish capped from uncapped RNA |
| **Mass spectrometry of cap structures; thin-layer chromatography after nuclease P1 digestion** | Quantify cap types (cap 0, cap 1, cap 2, m⁶Am) |
| **m⁷G-specific antibodies and eIF4E pulldown** | Enrich capped RNAs |
| **3′ end sequencing (3′-seq, 3′READS, PAS-seq, QuantSeq, A-seq2, PolyA-seq)** | Genome-wide mapping of cleavage and polyadenylation sites and quantification of APA |
| **Direct RNA nanopore sequencing** | Full-length reads with poly(A) tail length and some base modifications on the same molecule |
| **TAIL-seq, PAL-seq, and FLAM-seq** | Poly(A) tail length profiling |
| **RNase H cleavage with oligo(dT) (northern blot)** | Poly(A) tail length analysis for single transcripts |
| **Reporter assays and minigenes** | Test poly(A) signal strength and APA |
| **In vitro cleavage and polyadenylation assays with nuclear extract** | Biochemical dissection of factor requirements |
| **CLIP-seq (CLIP, iCLIP, eCLIP) of CPSF, CstF, CFIm, and PABP** | Map factor binding sites on RNA |
| **Cryo-EM** | Structures of CPSF–PAS complexes, capping enzyme–Pol II complexes, and translation initiation complexes bound to cap |
| **CRISPR editing of PAS and rapid degron depletion of 3′ end factors** | Functional perturbation of APA in cells |

**Example (estimating poly(A) tail length from sequencing reads)**

```python
def poly_a_length(read_3prime_end, min_run=8):
    """Count the terminal A run at the 3' end of a read (illustrative)."""
    n = 0
    for base in reversed(read_3prime_end.upper()):
        if base == "A":
            n += 1
        else:
            break
    return n if n >= min_run else 0

reads = [
    "GCCTTAGCTAAAAAAAAAAAAAAAAAAAA",  # 20 terminal A
    "GCCTTAGCTAAAA",                  # too short to call
    "GCCTTAGCTAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",  # 30 terminal A
]
for r in reads:
    print(poly_a_length(r))
```

**Output**



```
20
0
30
```

This simple approach treats the 3′ terminal run of A as the tail, whereas real pipelines handle sequencing errors, non-A bases in the tail, and platform-specific signals (for example, nanopore current signals or fluorescent-signal-based length estimation in PAL-seq).

### Diseases and Therapeutic Relevance

| Condition | Link to capping or polyadenylation |
| --- | --- |
| **α-thalassemia** | Mutations in the *HBA2* polyadenylation signal (AATAAA → AATAAG) reduce 3′ end processing |
| **IPEX syndrome** | Mutation of the *FOXP3* PAS (AAUAAA → AAUGAA) impairs mRNA production |
| **Oculopharyngeal muscular dystrophy** | Polyalanine expansion in PABPN1 leads to aggregation |
| **Cancers** | Global 3′ UTR shortening, oncogene activation through APA, altered capping enzyme and eIF4E expression, and MYC-driven increase in capping |
| **Neurological and developmental disorders** | Mutations in RNMT, CMTR1 pathway components, and 3′ end factors are reported [clinical associations still emerging] |
| **Spinal muscular atrophy and other splicing-linked diseases** | Interaction between splicing and 3′ end processing influences phenotypes |
| **Viral infections** | Viral capping enzymes, host shutoff proteins that cleave mRNA or inhibit PABP, and CPSF30 targeting by influenza NS1 protein |
| **mRNA therapeutics and vaccines** | Efficacy depends on the cap (typically cap 1), poly(A) tail length (commonly about 100–120 nt in clinical designs), and nucleoside modifications [specific designs vary by product] |

### Comparison of 5′ Cap and 3′ Poly(A) Features

| Feature | 5′ cap | 3′ poly(A) tail |
| --- | --- | --- |
| Chemical nature | m⁷G linked by 5′–5′ triphosphate | Chain of AMP residues with 3′-OH |
| Timing | Very early, co-transcriptional (nascent RNA about 20–30 nt) | Late, after transcription through the PAS and cleavage |
| Machinery | RNGTT, RNMT–RAM, CMTR1 | CPSF, CstF, CFIm, CFIIm, PAP, PABPN1 |
| Recruitment signal | Ser5-P CTD and DSIF | Ser2-P CTD and PAS recognition |
| Main binding proteins | CBC (nucleus), eIF4E (cytoplasm) | PABPN1 (nucleus), PABPC1 (cytoplasm) |
| Role in stability | Protects against Xrn1; decapping commits to decay | Protects against exosomal and other 3′→5′ decay; deadenylation initiates decay |
| Role in translation | Recruits eIF4F, which recruits the 43S complex | PABPC1 binds eIF4G and enhances initiation (closed loop) |
| Role in export | CBC–ARS2 and TREX | Contributes through PABPN1 and 3′ end processing coupled to export factors |
| Removal | DCP2 (decapping) | PAN2–PAN3, CCR4–NOT, PARN (deadenylation) |
| Regulation by signaling | mTOR–4E-BP, MYC | APA, CPEB-mediated cytoplasmic polyadenylation |

### Common Misconceptions

1. **"The cap is attached by a normal 5′–3′ phosphodiester bond."** The cap is linked 5′–5′ through three phosphates, which makes it resistant to standard 5′ exonucleases.
2. **"Capping happens after transcription is finished."** Capping occurs co-transcriptionally, when the nascent RNA is still very short.
3. **"The poly(A) tail is encoded in the DNA."** In most cases, the tail is added post-transcriptionally by poly(A) polymerase and is not templated (a few genes and viruses encode poly(A) or poly(T) stretches, but this is not the usual mechanism).
4. **"Pol II stops at the poly(A) site."** The RNA is cleaved at the PAS, but Pol II transcribes onward before termination.
5. **"All mRNAs have a poly(A) tail."** Replication-dependent histone mRNAs in metazoans and several other RNAs are not polyadenylated, and bacterial poly(A) tails promote decay.
6. **"Longer poly(A) tails always mean more translation."** In somatic cells, tail length correlates weakly with translation efficiency, whereas in oocytes and early embryos it is strongly coupled.
7. **"A single gene makes one mRNA 3′ end."** Most genes use APA to generate multiple isoforms.
8. **"CBC and eIF4E bind different structures."** Both recognize the m⁷G cap, but use different structural solutions (CBC through CBP20 with CBP80; eIF4E through a stacking arrangement between two tryptophans), and they act in different compartments and stages.
9. **"Cap 0 and cap 1 are equivalent."** Cap 1 (2′-O-methyl) distinguishes self from non-self RNA in innate immunity and increases translational efficiency in mammalian systems.

### Summary Workflow

1. Pol II initiates, the nascent RNA is extruded, and CDK7 phosphorylates CTD Ser5.
2. RNGTT binds Ser5-P CTD, removes the terminal phosphate, and adds GMP; RNMT–RAM methylates N7, and CMTR1 adds the cap-proximal 2′-O-methyl; CBC binds the cap.
3. During elongation, CTD Ser2-P increases; splicing proceeds co-transcriptionally, and CBC and splicing factors promote efficient intron removal.
4. When Pol II transcribes the PAS, CPSF recognizes AAUAAA, CstF binds the GU-rich element, CFIm and CFIIm assemble, and CPSF73 cleaves the RNA.
5. PAP adds the poly(A) tail with PABPN1 controlling processivity and length; the downstream RNA is degraded by Xrn2, contributing to termination.
6. The mature mRNP, with CBC at the 5′ end and PABPN1 and export factors (TREX, NXF1) bound, is exported through the nuclear pore.
7. In the cytoplasm, eIF4E replaces CBC and PABPC1 replaces PABPN1, forming the closed-loop for translation.
8. Over time, deadenylation (PAN2–PAN3, CCR4–NOT), decapping (DCP2), and exonucleolytic decay (XRN1 and the exosome) degrade the mRNA.

**Conclusion**

The 5′ cap and 3′ poly(A) tail are complementary end modifications that govern the life cycle of eukaryotic mRNAs. Capping is a rapid, three-step co-transcriptional process guided by the Pol II CTD that creates a protective, recognition-ready 5′ end and a self marker for innate immunity. Cleavage and polyadenylation, executed by the CPSF–CstF–CFIm–CFIIm machinery and poly(A) polymerase, define the 3′ end of the mRNA, couple to transcription termination, and, through alternative polyadenylation, provide a major layer of post-transcriptional regulation by shaping 3′ UTR content. Cap-binding proteins and poly(A)-binding proteins together form the closed-loop architecture that supports translation and stability, and their removal initiates mRNA decay. Defects in these modifications underlie diseases from thalassemia to cancer, and their optimization is central to mRNA vaccines and therapeutics.

**Related Topics**

- Pol II CTD code and co-transcriptional RNA processing
- Pre-mRNA splicing and the spliceosome
- Transcription termination mechanisms (torpedo and allosteric models)
- Alternative polyadenylation and 3′ UTR biology
- Nuclear mRNA export (TREX, NXF1–NXT1)
- Translation initiation and eIF4F-mediated cap recognition
- mRNA decay pathways (deadenylation, decapping, XRN1, exosome)
- Nonsense-mediated decay and mRNA surveillance
- RNA modifications (m⁶A, m⁶Am, pseudouridine) and the epitranscriptome
- Innate immune sensing of RNA (RIG-I, IFIT, MDA5)
- Histone mRNA processing and U7 snRNP
- mRNA vaccine and therapeutic design (cap analogs, poly(A) tails, nucleoside modification)