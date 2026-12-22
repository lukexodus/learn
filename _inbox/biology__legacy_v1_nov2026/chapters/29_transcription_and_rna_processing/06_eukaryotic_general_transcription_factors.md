## Eukaryotic General Transcription Factors


### Overview

**General transcription factors (GTFs)** are the set of proteins and protein complexes that, together with an RNA polymerase, assemble on a core promoter to form a **preinitiation complex (PIC)** capable of accurate, basal transcription initiation. They are called "general" because they are required for transcription of essentially all genes transcribed by a given polymerase, in contrast to gene-specific activators and repressors, which regulate particular genes. Each eukaryotic nuclear RNA polymerase has its own dedicated GTF set: Pol II uses TFIIA, TFIIB, TFIID, TFIIE, TFIIF, and TFIIH; Pol I uses SL1, UBF, and Rrn3; Pol III uses TFIIIA, TFIIIB, and TFIIIC.

**Key Points**

- GTFs perform four broad tasks: **promoter recognition**, **recruitment of RNA polymerase**, **opening of promoter DNA** (formation of the open complex), and **transition into elongation** (promoter escape).
- The **TATA-box-binding protein (TBP)** is a shared component of the core promoter-recognition machinery for all three nuclear polymerases (as part of TFIID/SAGA for Pol II, SL1 for Pol I, and TFIIIB for Pol III).
- The Pol II PIC contains Pol II plus TFIID, TFIIA, TFIIB, TFIIF, TFIIE, and TFIIH, and is regulated by the coactivator **Mediator**.
- **TFIIH** is the only GTF with enzymatic activities required for initiation: an ATP-dependent translocase (XPB/Ssl2) that opens promoter DNA, and a CDK-activating kinase module (CDK7) that phosphorylates the Pol II CTD. It also functions in nucleotide excision repair.
- GTFs alone support only low "basal" transcription *in vitro*. In cells, activators, coactivators, and chromatin regulators determine the actual level of expression.
- Mutations in GTF subunits cause human diseases, including the repair-deficiency and transcription-linked syndromes xeroderma pigmentosum, Cockayne syndrome, and trichothiodystrophy (through TFIIH).

### Historical Development

| Period | Milestone |
| --- | --- |
| 1970s | Roeder and colleagues separate three nuclear RNA polymerases (Pol I, II, III) from eukaryotic cells. |
| Late 1970s–1980s | Fractionation of HeLa nuclear extracts defines chromatographic fractions (TFIIA, TFIIB, TFIID, TFIIE, TFIIF, TFIIH) required for accurate Pol II transcription *in vitro*. |
| 1988–1991 | TBP is purified and cloned from yeast and humans; TFIID is shown to be TBP plus TBP-associated factors (TAFs). |
| 1993 | Crystal structures of TBP and TBP–TATA DNA complexes reveal a saddle-shaped protein that sharply bends DNA. |
| 1990s | TFIIH is identified as a multisubunit factor with helicase and kinase activities and as a component of nucleotide excision repair. |
| 2000s | Crystal structures of Pol II and Pol II–TFIIB complexes reveal how GTFs position the polymerase. |
| 2010s–2020s | Cryo-EM structures of human and yeast PICs, TFIID–promoter complexes, and Mediator–PIC assemblies define the architecture of initiation. |

### The Pol II Preinitiation Complex

#### Summary of Pol II GTFs

| GTF | Subunits (human) | Approximate mass | Principal functions |
| --- | --- | --- | --- |
| **TFIID** | TBP + 13–14 TAFs (TAF1–TAF13) | ~1 MDa | Recognizes core promoter elements (TATA, Inr, DPE, and others); nucleates PIC assembly; histone-fold TAF pairs and bromodomains read chromatin |
| **TFIIA** | 3 polypeptides (α, β from one precursor; γ) | ~35 kDa total | Stabilizes the TBP–DNA complex; counteracts negative regulators of TBP (such as NC2, Mot1, and TAF1 N-terminus) |
| **TFIIB** | 1 polypeptide | ~33 kDa | Binds TBP and the BRE; bridges TBP and Pol II; positions the transcription start site; B-reader and B-linker elements influence start site selection and open complex stability |
| **TFIIF** | 2 subunits (RAP74/GTF2F1, RAP30/GTF2F2) | ~ 90 kDa combined (heterodimer) | Escorts Pol II to the promoter; stabilizes the PIC; suppresses nonspecific DNA binding; promotes early elongation |
| **TFIIE** | 2 subunits (α/GTF2E1, β/GTF2E2) | ~ 90 kDa combined | Recruits and activates TFIIH; stabilizes the open promoter; helps stabilize the upstream edge of the transcription bubble |
| **TFIIH** | 10 subunits (core: XPB, XPD, p62, p52, p44, p34, p8/TTDA; kinase module: CDK7, cyclin H, MAT1) | ~ 500 kDa | XPB translocase opens the promoter in an ATP-dependent step; CDK7 phosphorylates CTD Ser5 and Ser7; XPD has a structural role in transcription and a helicase role in repair |
| **Mediator** (coactivator) | 25–30 subunits in head, middle, tail, and kinase modules | ~ 1.2 MDa | Bridges activators and the PIC; stimulates TFIIH kinase and PIC assembly; not classically a GTF but required for regulated transcription |

[Subunit counts and masses are approximate and vary with species and nomenclature.]

#### Architecture of the PIC

The assembled PIC positions each GTF relative to the DNA and to Pol II.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Pol II preinitiation complex architecture (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Pol II preinitiation complex architecture (svg_diagram)</text>
<line x1="30" y1="280" x2="750" y2="280" stroke="#1f2937" stroke-width="4" />
<text x="30" y="305" font-family="sans-serif" font-size="12" fill="#111111">upstream</text>
<text x="705" y="305" font-family="sans-serif" font-size="12" fill="#111111">downstream</text>
<rect x="130" y="268" width="60" height="24" rx="4" fill="#fef7e0" stroke="#1f2937" />
<text x="160" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">BRE/TATA</text>
<rect x="330" y="268" width="50" height="24" rx="4" fill="#fce8e6" stroke="#1f2937" />
<text x="355" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Inr +1</text>
<rect x="470" y="268" width="50" height="24" rx="4" fill="#f3e8fd" stroke="#1f2937" />
<text x="495" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">DPE</text>
<rect x="115" y="215" width="90" height="42" rx="8" fill="#e6f4ea" stroke="#1f2937" />
<text x="160" y="241" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TFIID (TBP, TAFs)</text>
<rect x="125" y="170" width="70" height="36" rx="8" fill="#e0f7fa" stroke="#1f2937" />
<text x="160" y="193" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TFIIA / TFIIB</text>
<ellipse cx="300" cy="150" rx="110" ry="85" fill="#e8f0fe" stroke="#1f2937" stroke-width="2" />
<text x="300" y="145" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Pol II</text>
<text x="300" y="165" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(with TFIIF)</text>
<rect x="215" y="60" width="90" height="34" rx="8" fill="#fef7e0" stroke="#1f2937" />
<text x="260" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TFIIE</text>
<rect x="470" y="140" width="110" height="46" rx="8" fill="#fce8e6" stroke="#1f2937" />
<text x="525" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TFIIH (XPB, CDK7)</text>
<rect x="250" y="35" width="0" height="0" fill="none" />
<line x1="525" y1="186" x2="500" y2="266" stroke="#1f2937" stroke-width="2" marker-end="url(#pa)" />
<text x="590" y="215" font-family="sans-serif" font-size="11" fill="#111111">XPB pushes on downstream DNA</text>
<line x1="355" y1="266" x2="330" y2="232" stroke="#1f2937" stroke-width="2" marker-end="url(#pa)" />
<text x="330" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">active site near +1</text>
<rect x="150" y="60" width="0" height="0" fill="none" />
<text x="420" y="60" font-family="sans-serif" font-size="11" fill="#111111">Mediator bridges activators and the PIC (not shown)</text>
</svg>

### TFIID and TBP

#### TBP

- A conserved ~ 38 kDa protein (the conserved C-terminal core is about 180 residues in humans and yeast) with a **saddle-shaped** fold built from two similar repeats.
- Binds the **minor groove** of the TATA box, inducing a bend of roughly 80° and unwinding of the DNA locally [approximate].
- Binds DNA in a defined orientation, which gives the PIC directionality: TFIIB binds the TBP–DNA complex with polarity, and orients Pol II to transcribe downstream.
- Shared by all three nuclear Pol systems and by archaea.

| TBP-related factor | Organism and role |
| --- | --- |
| TRF2 (TLP/TBPL1) | Metazoans; used at some TATA-less promoters, including histone gene regulation and developmental genes |
| TRF3 (TBPL2) | Vertebrates; required for oocyte-specific transcription |
| Yeast TBP | Essential; used by all three polymerases |

#### TAFs and TFIID Architecture

TFIID has a trilobed (or "horseshoe") architecture formed from TAFs arranged in lobes A, B, and C.

| TAF type | Examples | Function |
| --- | --- | --- |
| Core-promoter recognition | TAF1, TAF2 (Inr); TAF6, TAF9 (DPE and downstream elements) | Contact initiator and downstream promoter elements |
| Histone-fold TAFs | TAF4/TAF12, TAF6/TAF9, TAF8/TAF10, TAF3/TAF10 pairs | Histone-like heterodimers that mediate assembly of TFIID and contact DNA |
| Chromatin readers | TAF1 (bromodomains), TAF3 (PHD finger binds H3K4me3) | Read histone acetylation and methylation at promoters |
| Enzymatic activities (proposed) | TAF1 (histone acetyltransferase and kinase activities reported) | Reported activities; functional relevance debated |
| Coactivator contacts | TAF4, TAF9, and others | Bind transcriptional activation domains |

TFIID recognizes **multiple core promoter elements** (TATA, Inr, MTE, DPE), which allows it to function on both TATA-containing and TATA-less promoters. The **SAGA** coactivator complex contains its own TBP-delivery module (Spt3/Spt8) and uses TBP primarily at stress-inducible and highly regulated genes in yeast; the two complexes deliver TBP in different regulatory contexts [the division is not absolute].

#### Regulation of TBP Binding

| Factor | Effect on TBP |
| --- | --- |
| TFIIA | Stabilizes TBP–DNA and counteracts inhibitors |
| TFIIB | Stabilizes TBP–DNA through the BRE and the TBP–TFIIB interface |
| NC2 (Dr1/DRAP1) | Binds TBP–DNA complexes and blocks TFIIB and TFIIA entry, which represses TATA-driven transcription |
| Mot1 | ATP-dependent factor that removes TBP from DNA |
| TAF1 N-terminal domain | Mimics DNA and occupies the TBP DNA-binding surface, inhibiting TATA binding until displaced |

### TFIIA

- Binds TBP and the DNA upstream of the TATA box, stabilizing the TBP–DNA complex.
- Interacts with TAFs and activators, and counteracts repression by NC2 and the TAF1 N-terminus.
- In yeast, TFIIA is essential; in metazoans the α and β subunits are produced by proteolytic cleavage of a precursor (TFIIAαβ).
- TFIIA is sometimes grouped with "optional" factors since basal transcription can occur in its absence *in vitro* on some templates, whereas it is required in cells and on chromatin-templated reactions.

### TFIIB

TFIIB is a single polypeptide with several functional elements:

| Region | Function |
| --- | --- |
| N-terminal zinc ribbon | Contacts the Pol II dock domain; recruits Pol II to the TBP–DNA complex |
| B-reader | Extends toward the Pol II active site; influences transcription start site selection and stabilizes initiating nucleotides |
| B-linker | Connects the zinc ribbon to the cyclin-fold domains; lies along the DNA in the promoter-opening region and helps open DNA |
| C-terminal core (two cyclin-fold repeats) | Binds TBP and contacts DNA (BREu upstream and BREd downstream of the TATA box) |

TFIIB provides a **molecular bridge** between TBP and Pol II. It defines the directionality of transcription by binding TBP–DNA asymmetrically, and determines how far the start site lies from the TATA box in yeast (where scanning occurs) and in metazoans (shorter distance). During initial RNA synthesis, the B-reader and B-linker clash with RNA longer than about 12–13 nt, which contributes to abortive cycling and to TFIIB ejection at promoter escape.

### TFIIF

- Heterodimer (RAP74 and RAP30 in humans; Tfg1, Tfg2, and Tfg3 in yeast).
- Binds Pol II tightly and travels with it to the promoter.
- Stabilizes the PIC and positions the downstream DNA and template in the polymerase cleft.
- Suppresses nonspecific DNA binding by Pol II.
- Stimulates elongation by reducing pausing, and associates with the elongation complex during early transcription.
- RAP74 contains a region that interacts with TFIIB and with the CTD phosphatase FCP1.

### TFIIE

- Heterotetramer in some descriptions (two α and two β), commonly written as α/β heterodimer units.
- Binds Pol II near the clamp and the upstream edge of the open bubble, and interacts with the TFIIH XPB and CAK modules, which recruits TFIIH to the PIC.
- Stimulates the ATPase and kinase activities of TFIIH.
- Stabilizes the single-stranded DNA of the open complex.
- TFIIE is related to the archaeal factor TFE, which supports the evolutionary link between archaeal and eukaryotic initiation.

### TFIIH

#### Architecture

TFIIH comprises a **core** (XPB, XPD, p62, p52, p44, p34, p8) and a dissociable **CAK (CDK-activating kinase) module** (CDK7, cyclin H, MAT1), linked in the complex through XPD. The XPA protein is not part of TFIIH, but repair-specific factors engage the complex during nucleotide excision repair.

| Subunit | Activity |
| --- | --- |
| **XPB (ERCC3; Ssl2 in yeast)** | ATP-dependent 3′→5′ DNA translocase, which acts on the downstream DNA and pushes it toward Pol II to open the promoter; the ATPase activity but not the helicase unwinding function is critical for promoter opening |
| **XPD (ERCC2; Rad3)** | 5′→3′ helicase; in transcription it plays a structural role bridging the core and CAK; in repair it unwinds DNA around lesions |
| **p62, p52, p44, p34, p8 (TTDA)** | Structural and regulatory subunits; p44 stimulates XPD helicase; p52 modulates XPB ATPase; p8/TTDA stabilizes the complex |
| **CDK7, cyclin H, MAT1** | CAK; phosphorylates CTD at Ser5 and Ser7, and activates other CDKs (CDK1, CDK2, CDK4, and CDK6) by T-loop phosphorylation |

#### Mechanism of Promoter Opening

Promoter opening is **ATP-dependent** for Pol II, unlike the largely spontaneous opening by bacterial RNAP at σ⁷⁰ promoters. In current models:

1. TFIIH, positioned downstream of the promoter, engages the DNA with XPB.
2. XPB uses ATP hydrolysis to translocate along the DNA, pushing downstream DNA into the Pol II cleft.
3. Because Pol II and upstream DNA are held in place by TFIID, TFIIB, and TFIIE, the torsional and mechanical strain unwinds the promoter around the start site and generates the open complex of about 11–15 base pairs.

The XPB inhibitor **triptolide** blocks the ATPase and inhibits transcription globally. In the yeast system, the Ssl2 translocase similarly drives opening, and the **start-site scanning** of the PIC downstream relies on its action.

#### CTD Phosphorylation

CDK7 phosphorylates the Pol II CTD heptad repeats (**YSPTSPS**) at Ser5 (and Ser7). Ser5-P:

- Contributes to **promoter escape** and release from Mediator and other PIC components.
- Recruits the **capping enzyme**, which caps the nascent RNA 5′ end shortly after initiation.
- Serves as a mark in early elongation, later replaced by Ser2-P (by CDK9 and CDK12/CDK13).

#### Role in DNA Repair and Disease

| Condition | Gene | Features |
| --- | --- | --- |
| Xeroderma pigmentosum (XP-B, XP-D) | XPB, XPD | UV sensitivity and elevated skin cancer risk |
| Cockayne syndrome (combined XP/CS) | XPB, XPD (some alleles) | Developmental and neurological abnormalities, and photosensitivity |
| Trichothiodystrophy (TTD) | XPB, XPD, TTDA/GTF2H5 | Brittle hair, ichthyosis, developmental delay; often attributed to instability of TFIIH and reduced transcription of specific genes |

[Disease phenotypes depend on specific alleles, and not all XPB or XPD alleles cause all conditions.]

### Mediator

Mediator is a large coactivator complex with head, middle, and tail modules, and a dissociable kinase module (CDK8 or CDK19, cyclin C, MED12, MED13).

- Acts as a **bridge** between gene-specific activators (binding mostly the tail module) and the Pol II PIC (binding the head and middle modules near the CTD and TFIIB).
- Stabilizes PIC assembly and stimulates **TFIIH-mediated CTD Ser5 phosphorylation**.
- The kinase module can sterically block Mediator–Pol II interaction and, through CDK8/19, has both positive and negative regulatory roles.
- Mediator is required for transcription of almost all Pol II genes *in vivo*, even though it is not required for basal transcription *in vitro*, so it is usually classified as a coactivator.

### PIC Assembly

#### Assembly Pathways

```mermaid
flowchart TD
    A["Chromatin opened by activators, remodelers, HATs"] --> B["TFIID (or SAGA) binds core promoter: TBP bends TATA DNA"]
    B --> C["TFIIA binds and stabilizes TBP-DNA"]
    C --> D["TFIIB binds TBP-DNA and the BRE"]
    D --> E["Pol II-TFIIF recruited via TFIIB"]
    E --> F["TFIIE joins Pol II"]
    F --> G["TFIIH recruited via TFIIE: closed PIC"]
    G --> H["Mediator bridges activators to the PIC"]
    H --> I["XPB translocase opens DNA with ATP: open complex"]
    I --> J["Initial RNA synthesis and abortive cycles"]
    J --> K["CDK7 phosphorylates CTD Ser5; TFIIB, TFIIE and Mediator released"]
    K --> L["Promoter escape: elongation or promoter-proximal pausing"]
```

- **Stepwise (sequential) assembly** is the classical model established *in vitro* with purified factors: TFIID/TFIIA → TFIIB → Pol II/TFIIF → TFIIE → TFIIH.
- **Preassembled holoenzyme** models proposed that Pol II, Mediator, and some GTFs enter as a single unit. Evidence supports the existence of subcomplexes *in vivo*, such as Pol II–Mediator.
- **Cryo-EM structures** of the human PIC show TFIID, TFIIA, TFIIB, Pol II–TFIIF, TFIIE, and TFIIH in a defined arrangement, with the path of promoter DNA through TFIID and TFIIH [the order *in vivo* may vary by promoter and regulatory context].

#### Closed to Open Complex Transition and Escape

| Stage | Key events | Main factors |
| --- | --- | --- |
| Closed PIC | Promoter DNA double-stranded; Pol II positioned over the core promoter | TFIID, TFIIA, TFIIB, TFIIF, TFIIE, TFIIH |
| Open complex | ~ 11–15 bp melted; template strand loaded into the active site | XPB ATPase, TFIIE, TFIIB (B-linker), TFIIF |
| Initial transcription | Short RNAs synthesized; abortive initiation | TFIIB B-reader; TFIIF |
| Promoter escape | RNA ~ 12–13 nt; B-reader clash; CTD phosphorylation; loss of TFIIB, TFIID contacts, Mediator, and TFIIE | CDK7, Mediator, TFIIH |
| Early elongation | Pol II paused or released | DSIF, NELF, P-TEFb |

**Start-site selection.** In *S. cerevisiae*, Pol II scans downstream from the PIC (often 40–120 bp) to find the start site, a process involving TFIIB, TFIIF, Pol II active-site residues, and Ssl2. In metazoans, the start site generally lies close to the TATA box (about 25–30 bp downstream) or to the Inr in TATA-less promoters, and extensive scanning is not typical.

**Example (estimating the distance between TATA box and start site)**

```python
def predicted_tss_window(tata_center, organism):
    """Return an approximate window of TSS positions (bp relative to TATA center)."""
    if organism == "metazoan":
        return (tata_center + 25, tata_center + 31)
    if organism == "yeast":
        return (tata_center + 40, tata_center + 120)
    raise ValueError("unknown organism")

print(predicted_tss_window(-30, "metazoan"))
print(predicted_tss_window(-100, "yeast"))
```

**Output**



```
(-5, 1)
(-60, 20)
```

These are approximate heuristics for illustration. Actual transcription start sites are mapped experimentally by methods such as CAGE.

### GTFs for RNA Polymerase I and III

#### Pol I

| Factor | Composition | Function |
| --- | --- | --- |
| **UBF (UBTF)** | HMG-box protein, dimer | Binds the rDNA promoter core element and upstream control element (UCE), loops DNA, and helps recruit SL1 |
| **SL1 / TIF-IB (Core Factor in yeast)** | TBP + 3–4 TAF<sub>I</sub>s (TAF1A–TAF1D in humans) | Promoter selectivity factor; recruits Pol I |
| **Rrn3 / TIF-IA** | Single polypeptide | Binds Pol I and enables its recruitment to SL1; phosphorylation couples activity to growth signals |
| **TTF1 (Reb1 in yeast)** | DNA-binding protein | Terminator-binding factor and roadblock |

#### Pol III

| Factor | Composition | Function |
| --- | --- | --- |
| **TFIIIA** | Zinc-finger protein (nine C₂H₂ fingers in *Xenopus*) | Binds the internal control region of 5S rRNA genes (Type 1); also binds 5S RNA |
| **TFIIIC** | Six subunits (τ-factors; large complex) | Binds A and B boxes (Type 2, such as tRNA genes); recruits TFIIIB |
| **TFIIIB** | TBP, Brf1 (or Brf2 for Type 3), Bdp1 | Positions Pol III; stably bound on DNA; sufficient with Pol III for multiple rounds of transcription |
| **SNAPc and Oct-1** | snRNA-activating protein complex (SNAPc contains TBP-binding subunits) | Type 3 promoters (U6 snRNA) with an upstream PSE and a TATA box |

### Comparison of GTF Systems

| Feature | Pol I | Pol II | Pol III | Bacterial RNAP | Archaeal RNAP |
| --- | --- | --- | --- | --- | --- |
| TBP involvement | Yes (in SL1) | Yes (in TFIID or SAGA; TBP-independent variants exist) | Yes (in TFIIIB, SNAPc) | No | Yes (TBP) |
| Promoter recognition | UBF and SL1 | TFIID at TATA, Inr, DPE, and others | TFIIIC and TFIIIB (internal or upstream elements) | σ factor | TBP and TFB |
| TFIIB-like factor | Rrn7 (yeast), TAF1B (human) | TFIIB | Brf1 or Brf2 | σ region 3 and linker elements (functional analogy) | TFB |
| TFIIE-like factor | Possibly Rrn3-associated elements | TFIIE | C82/C34/C31 subcomplex of Pol III | None | TFE |
| TFIIF-like factor | A49/A34.5 subcomplex | TFIIF | C37/C53/C11 subcomplex | None | Not clearly identified |
| ATP-dependent opening | Not clearly required [limited evidence] | Yes (TFIIH XPB) | Not required | Not required (σ⁷⁰) | Not required in most cases |

Pol I and Pol III incorporate TFIIF-like and TFIIE-like activities as subunits of the polymerases themselves, which accounts for the larger size of those enzymes.

### Core Promoter Elements and GTF Recognition

| Element | Consensus | Recognized by |
| --- | --- | --- |
| BREu | SSRCGCC | TFIIB (C-terminal core) |
| TATA box | TATAWAAR | TBP |
| BREd | RTDKKKK | TFIIB |
| Inr | YYANWYY | TAF1/TAF2 within TFIID |
| MTE | CSARCSSAAC | TFIID |
| DPE | RGWYVT | TAF6/TAF9 within TFIID |

(IUPAC codes: R = A/G, Y = C/T, S = G/C, W = A/T, K = G/T, D = A/G/T, V = A/C/G, N = any.)

Roughly 10–25% of metazoan promoters contain a recognizable TATA box [approximate; varies by species and definition]. Many vertebrate promoters lie in CpG islands and use dispersed initiation without a TATA box, but still require the same set of GTFs.

### Regulation and Coactivators

GTFs set the basal machinery, and gene-specific regulation acts on their recruitment and activity.

| Regulatory input | Mechanism |
| --- | --- |
| Activators binding enhancers | Contact Mediator, TAFs, TFIIB, or SAGA to increase PIC recruitment |
| Chromatin remodelers (SWI/SNF, ISWI, CHD) | Reposition or evict nucleosomes to expose the core promoter |
| Histone acetyltransferases (p300/CBP, SAGA, NuA4) | Acetylate histones, loosening chromatin and recruiting bromodomain proteins such as TAF1 |
| Histone methylation (H3K4me3) | Recognized by TAF3 and other readers to promote TFIID binding at active promoters |
| Repressors and corepressors (NC2, Mot1, HDACs) | Compete with GTFs, remove TBP, or compact chromatin |
| Post-translational modification of GTFs | Phosphorylation, acetylation, and ubiquitination alter assembly and activity |

**Example (simple model of how activators increase PIC formation)**

If a promoter is occupied by a PIC with probability set by an equilibrium constant $K_{PIC}$ and an activator increases this by a cooperativity factor $\omega$ when bound (probability $\theta_A$), the fraction of promoters with a PIC is:

$$f_{PIC} = \frac{K_{eff}}{1 + K_{eff}}, \qquad K_{eff} = K_{PIC}\,\bigl(1 - \theta_A + \omega\,\theta_A\bigr)$$

```python
def f_pic(K_pic, omega, theta_a):
    K_eff = K_pic * (1 - theta_a + omega * theta_a)
    return K_eff / (1 + K_eff)

K_pic = 0.05
omega = 40
for theta in (0.0, 0.25, 0.5, 1.0):
    print(f"theta_A={theta:<4} f_PIC={f_pic(K_pic, omega, theta):.3f}")
```

**Output**



```
theta_A=0.0  f_PIC=0.048
theta_A=0.25 f_PIC=0.328
theta_A=0.5  f_PIC=0.506
theta_A=1.0  f_PIC=0.667
```

The parameter values are illustrative. This equilibrium model ignores nucleosomes, the multiple steps of assembly, and non-equilibrium kinetics, so it is a first approximation only.

### TBP-Independent and Specialized Initiation

- Some promoters use **TBP-related factors** (TRF2, TRF3) instead of TBP.
- **TAF variants** (for example, tissue-specific TAF4b, TAF7L, and TAF9b) are expressed in specific cell types such as germ cells and contribute to specialized transcription programs.
- **TFIID-independent** initiation has been reported for certain Pol II promoters that rely on SAGA or other coactivators [mechanisms remain under study].
- Some **TATA-less, DPE-containing** promoters in *Drosophila* depend strongly on TAF6/TAF9 contacts, and others on Inr and MTE.
- Although the core GTF set is conserved, the relative contribution of TFIID versus SAGA differs between yeast, flies, and mammals.

### Experimental Methods

| Method | Application |
| --- | --- |
| Reconstituted *in vitro* transcription with purified GTFs | Defines minimal factor requirements and roles of individual factors |
| Immobilized-template assays | Dissect PIC assembly order and stoichiometry |
| EMSA and DNase I footprinting | Map factor binding on promoter DNA |
| KMnO₄ footprinting | Detect unpaired thymines in the open complex |
| Cryo-EM and X-ray crystallography | Structures of TBP–DNA, TFIIB–Pol II, TFIID, TFIIH, and full PICs |
| Single-molecule fluorescence (colocalization and FRET) | Real-time assembly pathways and residence times of factors |
| ChIP-seq, ChIP-exo, and CUT&RUN | Genome-wide GTF and Pol II occupancy at promoters |
| CAGE, PRO-cap, and RAMPAGE | Mapping transcription start sites with nucleotide resolution |
| Rapid depletion (auxin-inducible degron, anchor-away) | Test acute requirements for individual GTFs *in vivo* |
| Chemical inhibitors (triptolide, THZ1, α-amanitin) | Acute inhibition of XPB, CDK7, and Pol II respectively |
| Genetic analysis in yeast (*spt15*, *sua7*, and others) | Functional dissection of TBP and TFIIB |

### Inhibitors and Disease Links

| Agent | Target | Effect |
| --- | --- | --- |
| **Triptolide** | XPB ATPase | Blocks promoter opening and global Pol II transcription |
| **THZ1 and related covalent inhibitors** | CDK7 | Reduce CTD phosphorylation and affect cancer cells with high transcriptional dependency |
| **α-Amanitin** | Pol II | Slows translocation; classic Pol II inhibitor |
| **Spironolactone** (reported) | XPB degradation | Induces XPB degradation by the proteasome under some conditions [mechanism still being studied] |

| Disease or pathology | GTF involvement |
| --- | --- |
| Xeroderma pigmentosum, Cockayne syndrome, trichothiodystrophy | TFIIH subunits (XPB, XPD, TTDA) |
| Cancer | Overexpression or mutation of TBP-associated components and dependency on CDK7 and Mediator in specific tumors |
| Polyglutamine diseases | Expanded CAG repeats in TBP (SCA17) cause neurodegeneration [mechanism involves altered TBP function and aggregation] |
| Neurodevelopmental disorders | Mutations in TAF1 (X-linked intellectual disability) and Mediator subunits (MED12, MED13L, MED17, MED25) |

### Common Misconceptions

1. **"GTFs determine which genes are on or off."** GTFs provide the basal machinery. Gene-specific expression is dictated mainly by activators, repressors, coactivators, and chromatin.
2. **"TBP binds only TATA boxes."** TBP is recruited to many TATA-less promoters through TFIID contacts with other elements and through protein–protein interactions.
3. **"TFIID is the same as TBP."** TFIID comprises TBP plus about 13 TAFs. TBP alone is sufficient for basal transcription *in vitro* on some templates only when other factors are present, and lacks core-promoter recognition beyond the TATA box.
4. **"Promoter opening is spontaneous in all systems."** Pol II opening requires ATP via XPB, in contrast to bacterial σ⁷⁰ promoters.
5. **"TFIIH is only a transcription factor."** TFIIH is also central to nucleotide excision repair.
6. **"All GTFs remain on the promoter throughout transcription."** Several (TFIIB, TFIIE, TFIIH, TFIID in some models) are released during or after promoter escape, whereas TFIIF remains with the early elongation complex and TFIID and TFIIA can remain at the promoter to support re-initiation (a "scaffold" model) [the extent of retention is debated].
7. **"The GTFs of Pol II are used by Pol I and Pol III."** Only TBP is shared, and Pol I and Pol III use their own dedicated factors.

### Summary Workflow

1. Activators, chromatin remodelers, and histone-modifying enzymes expose the promoter and mark it for assembly.
2. TFIID (or SAGA) delivers TBP to the core promoter, and TFIIA and TFIIB stabilize and extend the complex.
3. Pol II, accompanied by TFIIF, is recruited through TFIIB.
4. TFIIE and TFIIH join, and Mediator bridges activators to the complex.
5. TFIIH's XPB uses ATP to open the promoter, forming the open complex.
6. Short RNAs are synthesized, and TFIIH's CDK7 phosphorylates the CTD.
7. Pol II escapes the promoter, shedding initiation factors, and proceeds to promoter-proximal pausing or productive elongation.

**Conclusion**

Eukaryotic general transcription factors form a layered system that recognizes core promoter DNA, recruits RNA polymerase, opens the DNA, and licenses the transition to elongation. For Pol II, TFIID and TBP provide promoter recognition, TFIIA and TFIIB stabilize and position the complex, TFIIF and TFIIE load and stabilize the polymerase, and TFIIH uses ATP-dependent translocase and kinase activities to open the promoter and phosphorylate the CTD. Pol I and Pol III have their own GTF sets built around a TBP-containing selectivity factor. Together with Mediator, activators, and chromatin regulators, these factors translate the genome's regulatory information into precise patterns of gene expression, and their defects underlie several human diseases.

**Related Topics**

- RNA polymerase II structure and the CTD code
- Core promoter architecture and TSS selection
- Mediator complex structure and function
- SAGA and other coactivator complexes
- TFIIH in nucleotide excision repair and transcription-coupled repair
- Promoter-proximal pausing and P-TEFb release
- Chromatin remodeling and pioneer factors at promoters
- Pol I and Pol III transcription machinery
- Enhancer–promoter communication and 3D genome organization
- Archaeal transcription initiation (TBP, TFB, TFE)
- Cryo-EM structures of the preinitiation complex
- Transcriptional inhibitors and cancer therapeutics (CDK7, BET, and others)