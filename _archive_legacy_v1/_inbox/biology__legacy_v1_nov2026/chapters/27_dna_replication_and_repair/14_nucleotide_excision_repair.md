## Nucleotide Excision Repair


### Overview

**Nucleotide excision repair (NER)** is the most versatile DNA repair pathway for removing **bulky, helix-distorting lesions**. It works by cutting out a short single-stranded oligonucleotide that contains the damage, then resynthesizing the gap using the intact complementary strand as a template. Unlike pathways that recognize one specific chemical structure, NER recognizes a **structural property** of the damaged duplex, namely local helix distortion and disrupted base pairing. This allows a single pathway to repair a chemically diverse set of lesions.

Refresher on the lesions involved: ultraviolet (UV) light produces **cyclobutane pyrimidine dimers (CPDs)** and **pyrimidine (6-4) pyrimidone photoproducts (6-4PPs)** between adjacent pyrimidines. Chemical carcinogens such as benzo[a]pyrene (through its diol epoxide, BPDE) and aromatic amines form **bulky adducts** on bases. Cisplatin forms **intrastrand crosslinks** (mainly 1,2-d(GpG)). These lesions bend or unwind the helix and block replicative polymerases and RNA polymerases, and they are poorly handled by base excision repair, which targets small non-distorting lesions.

**Key Points**

- NER removes a **24 to 32 nucleotide** oligomer in humans (about 25 to 30 nt is commonly cited), in contrast to about 12 to 13 nt in *E. coli*.
- NER has two sub-pathways that differ only in **damage recognition**: **global genome NER (GG-NER)** scans the whole genome, and **transcription-coupled NER (TC-NER)** is triggered by stalled RNA polymerase II on the transcribed strand.
- After recognition, both sub-pathways converge on a shared core: lesion verification, dual incision, excision, gap filling and ligation.
- The human pathway involves more than 30 polypeptides. The core factors are named **XP** proteins (XPA through XPG), after xeroderma pigmentosum, plus **CS** proteins (CSA, CSB) for TC-NER.
- Defects cause **xeroderma pigmentosum (XP)**, **Cockayne syndrome (CS)**, **trichothiodystrophy (TTD)** and related disorders with strikingly different clinical features, even though they affect the same pathway.

### Pathway Overview

```mermaid
flowchart TD
    A["Bulky lesion: CPD, 6-4PP, BPDE adduct, cisplatin crosslink"] --> B{"Where is the lesion detected?"}
    B -- "Anywhere in genome" --> C["GG-NER: XPC-RAD23B (and UV-DDB for CPDs) detect helix distortion"]
    B -- "Stalled RNA Pol II on transcribed strand" --> D["TC-NER: CSB, CSA and associated factors"]
    C --> E["TFIIH recruited: XPB and XPD helicases open the DNA around the lesion"]
    D --> E
    E --> F["XPA and RPA verify the lesion and position the incision nucleases"]
    F --> G["XPF-ERCC1 incises 5' to the lesion; XPG incises 3' to the lesion"]
    G --> H["Excision of 24-32 nt oligonucleotide containing the lesion"]
    H --> I["Pol delta/epsilon/kappa with PCNA, RFC and RPA fill the gap"]
    I --> J["DNA ligase I or XRCC1-ligase III seals the nick"]
```

### Global Genome NER (GG-NER)

#### Step 1: Damage Recognition

**XPC-RAD23B-CETN2 complex.** The XPC subunit is the primary sensor for helix-distorting damage. Rather than binding the lesion itself, XPC recognizes **destabilized base pairing** and binds the **undamaged strand** opposite the lesion. A beta-hairpin of XPC inserts into the duplex and engages the unpaired bases. This mechanism explains the wide substrate range. Lesions that strongly distort the helix, such as 6-4PPs and many bulky adducts, are bound efficiently by XPC.

**UV-DDB (DDB1-DDB2/XPE).** CPDs distort the helix only slightly and are poorly recognized by XPC alone. The **UV-DDB** complex, containing DDB2 (XPE), binds CPDs and 6-4PPs by flipping the damaged bases out of the helix into a pocket. It also forms part of the **CUL4A-RBX1 (CRL4^DDB2) E3 ubiquitin ligase**, which ubiquitylates DDB2, XPC and histones near the lesion. This promotes recruitment of XPC and chromatin remodeling. UV-DDB is therefore a "lesion finder" that hands the damage to XPC, which is why XPE mutants show a mild phenotype and CPD removal is more affected than 6-4PP removal.

**Chromatin and ubiquitin signaling.** Nucleosomes hinder access. UV-DDB, ATP-dependent remodelers (such as INO80 and SWI/SNF family members), and poly(ADP-ribose) polymerase 1 (PARP1) help open chromatin at damage sites. PARP1 also affects the stability of UV-DDB at lesions. The relative importance of each is context-dependent [Unverified in some cell types].

#### Step 2: TFIIH Recruitment and DNA Opening

XPC recruits **TFIIH**, a 10-subunit complex that also functions in transcription initiation. TFIIH contains two DNA helicases of opposite polarity:

| Subunit | Polarity | Role in NER |
| --- | --- | --- |
| **XPB (ERCC3)** | 3′→5′ | ATPase activity is needed to anchor TFIIH and open DNA; helicase activity is not strictly required for NER |
| **XPD (ERCC2)** | 5′→3′ | Helicase that unwinds DNA and, through its helicase function, **scans for the lesion** and stalls at bulky damage on the translocated strand |

TFIIH opens a bubble of roughly 20 to 30 nt around the lesion. XPD translocates along the strand, and its progress is blocked by the lesion. This serves as a **second verification step**, making NER highly specific. This is why NER does not excise undamaged DNA despite the broad recognition by XPC. The cyclin-dependent kinase-activating kinase (CAK) subcomplex of TFIIH (CDK7, cyclin H, MAT1) is released or not needed for NER.

#### Step 3: Lesion Verification and Pre-Incision Complex

- **XPA** binds the kinked DNA at the junction between single- and double-stranded regions, interacts with TFIIH and RPA, and acts as an organizer that positions the nucleases. XPA is essential for the core reaction.
- **RPA** (replication protein A) binds the **undamaged single strand** opposite the lesion. This protects it from nucleases and orients the incision enzymes.
- **XPG** (ERCC5) is recruited, and XPC leaves the complex once TFIIH is bound.

#### Step 4: Dual Incision

Two structure-specific endonucleases cut the damaged strand on either side of the bubble.

| Nuclease | Cleavage site | Polarity of cut relative to the lesion |
| --- | --- | --- |
| **XPF-ERCC1** | 5′ to the lesion (about 15 to 24 nt away) | Cuts at the 5′ ss/ds junction on the damaged strand |
| **XPG (ERCC5)** | 3′ to the lesion (about 2 to 8 nt away) | Cuts at the 3′ ss/ds junction on the damaged strand |

The order matters. XPG binding and positioning occur first, and the 5′ incision by XPF-ERCC1 occurs before the 3′ incision by XPG in the generally accepted model, because the 3′ cut is coupled to the arrival of the repair polymerase. XPG also has a structural role in stabilizing the repair complex, independent of its nuclease activity. The excised product is a 24 to 32 nt oligonucleotide, often released bound to TFIIH.

#### Step 5: Gap Filling and Ligation

- The gap is filled by **DNA polymerase δ, ε or κ**, together with PCNA, RFC and RPA. Pol δ and Pol ε are more prominent in proliferating cells, and Pol κ with XRCC1 and ligase III contributes in non-dividing cells.
- Nick sealing is performed by **DNA ligase I** (in dividing cells, coupled to replication machinery) or the **XRCC1-DNA ligase III** complex (in quiescent cells).

### Transcription-Coupled NER (TC-NER)

TC-NER rapidly removes lesions from the **transcribed strand** of active genes. Lesions that block RNA polymerase II are strongly toxic, since they halt transcription, so cells prioritize repair of actively transcribed DNA. This leads to **strand asymmetry**: the transcribed strand is repaired faster than the non-transcribed strand in many organisms and cell types.

#### Mechanism

1. **Stalling.** RNA polymerase II (Pol II) arrests at a bulky lesion that it cannot bypass, typically a CPD in the template strand.
2. **CSB (ERCC6)** recognizes the stalled Pol II. CSB is an ATP-dependent chromatin remodeler of the SWI2/SNF2 family. It wraps DNA and promotes forward translocation of Pol II or its remodeling.
3. **CSA (ERCC8)** is a substrate receptor of a **CRL4 E3 ubiquitin ligase (CRL4^CSA)**. It is recruited by CSB and ubiquitylates CSB and the stalled Pol II (the largest subunit, RPB1), among others. Ubiquitylation can lead to Pol II displacement or degradation if the lesion cannot be cleared.
4. **UVSSA and USP7** are recruited, with UVSSA binding the TFIIH p62 subunit and recruiting TFIIH. USP7 deubiquitylates and stabilizes CSB, and UVSSA, preventing premature degradation.
5. **TFIIH** is loaded, and the pathway merges with the shared core steps (XPA, RPA, XPF-ERCC1, XPG, polymerases, ligases).
6. **Transcription recovery.** After repair, transcription restarts. This requires the elongation factors and the removal of Pol II from the lesion. If the lesion cannot be cleared, Pol II is ubiquitylated and degraded (the "last resort" pathway).

Key differences from GG-NER are summarized below.

| Feature | GG-NER | TC-NER |
| --- | --- | --- |
| Genome region | Whole genome, including non-transcribed DNA | Transcribed strand of active genes |
| Trigger | Helix distortion detected by XPC (with UV-DDB) | Stalled RNA Pol II detected by CSB/CSA |
| Key early factors | XPC-RAD23B, UV-DDB, CRL4^DDB2 | CSB, CSA, UVSSA, USP7 |
| Shared core | TFIIH, XPA, RPA, XPF-ERCC1, XPG, polymerases, ligase | Same |
| Defect causes | Xeroderma pigmentosum (XPC, XPE) | Cockayne syndrome, UV-sensitive syndrome |

There is evidence that TC-NER can also act on non-UV lesions, such as oxidative lesions, through partially distinct mechanisms, but the extent of this is debated [Unverified].

### Structural Illustration

(svg_diagram) appears in the label of the following illustration of the core GG-NER steps.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" font-family="sans-serif" font-size="13">
<text x="380" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Core Steps of Nucleotide Excision Repair (svg_diagram)</text>

<text x="60" y="50" font-weight="bold" fill="currentColor">1. Recognition of helix distortion</text>

<line x1="60" y1="85" x2="700" y2="85" stroke="currentColor" stroke-width="3" />

<line x1="60" y1="105" x2="700" y2="105" stroke="currentColor" stroke-width="3" />

<polygon points="372,85 408,85 390,66" fill="`#ef4444`" />

<ellipse cx="390" cy="118" rx="44" ry="18" fill="`#f59e0b`" fill-opacity="0.35" stroke="`#f59e0b`" />

<text x="450" y="122" font-size="11" fill="currentColor">XPC-RAD23B binds opposite the lesion (red)</text>

<text x="380" y="150" text-anchor="middle" fill="currentColor">▼</text>

<text x="60" y="172" font-weight="bold" fill="currentColor">2. TFIIH opens a bubble; XPA, RPA verify the lesion</text>

<line x1="60" y1="207" x2="300" y2="207" stroke="currentColor" stroke-width="3" />

<path d="M300,207 C330,190 450,190 480,207" fill="none" stroke="currentColor" stroke-width="3" />

<line x1="480" y1="207" x2="700" y2="207" stroke="currentColor" stroke-width="3" />

<line x1="60" y1="227" x2="300" y2="227" stroke="currentColor" stroke-width="3" />

<path d="M300,227 C330,244 450,244 480,227" fill="none" stroke="`#3b82f6`" stroke-width="3" />

<line x1="480" y1="227" x2="700" y2="227" stroke="currentColor" stroke-width="3" />

<polygon points="372,196 408,196 390,180" fill="`#ef4444`" />

<text x="390" y="266" text-anchor="middle" font-size="11" fill="currentColor">TFIIH (XPB, XPD), XPA and RPA (blue, on undamaged strand)</text>

<text x="380" y="284" text-anchor="middle" fill="currentColor">▼</text>

<text x="60" y="306" font-weight="bold" fill="currentColor">3. Dual incision and release of 24-32 nt oligonucleotide</text>

<line x1="60" y1="341" x2="700" y2="341" stroke="currentColor" stroke-width="3" />

<line x1="60" y1="361" x2="230" y2="361" stroke="currentColor" stroke-width="3" />

<line x1="530" y1="361" x2="700" y2="361" stroke="currentColor" stroke-width="3" />

<line x1="230" y1="350" x2="230" y2="372" stroke="`#ef4444`" stroke-width="2" />

<line x1="530" y1="350" x2="530" y2="372" stroke="`#ef4444`" stroke-width="2" />

<text x="230" y="390" text-anchor="middle" font-size="11" fill="currentColor">XPF-ERCC1 (5' cut)</text>

<text x="530" y="390" text-anchor="middle" font-size="11" fill="currentColor">XPG (3' cut)</text>

<polygon points="372,330 408,330 390,314" fill="`#ef4444`" />

<text x="380" y="410" text-anchor="middle" fill="currentColor">▼</text>

<text x="60" y="432" font-weight="bold" fill="currentColor">4. Gap filling by Pol delta/epsilon/kappa and ligation</text>

<line x1="60" y1="467" x2="700" y2="467" stroke="currentColor" stroke-width="3" />

<line x1="60" y1="487" x2="230" y2="487" stroke="currentColor" stroke-width="3" />

<line x1="230" y1="487" x2="530" y2="487" stroke="`#22c55e`" stroke-width="3" />

<line x1="530" y1="487" x2="700" y2="487" stroke="currentColor" stroke-width="3" />

<text x="380" y="510" text-anchor="middle" font-size="11" fill="currentColor">Green = newly synthesized repair patch; DNA ligase I or XRCC1-ligase III seals the nick</text>

</svg>

### Comparison with Prokaryotic NER

In *E. coli*, NER is mediated by the **UvrABC excinuclease**, plus UvrD (helicase II), DNA polymerase I and DNA ligase.

| Step | *E. coli* | Humans |
| --- | --- | --- |
| Recognition | UvrA₂B scans for distortion, then UvrA dissociates leaving UvrB bound to the lesion | XPC-RAD23B (and UV-DDB) |
| Helicase / verification | UvrB (limited helicase activity) | TFIIH (XPB, XPD) |
| Incision | UvrC cuts both sides: the 8th phosphodiester bond 5′ and the 4th or 5th bond 3′ to the lesion | XPF-ERCC1 (5′) and XPG (3′) |
| Excised oligomer | About 12 to 13 nt | About 24 to 32 nt |
| Release and resynthesis | UvrD removes the oligomer; Pol I fills the gap | Polymerases δ/ε/κ with PCNA, RFC and RPA |
| Ligation | DNA ligase | Ligase I or XRCC1-ligase III |
| Transcription-coupling | Mfd (transcription-repair coupling factor) | CSB and CSA |

The number of proteins in the prokaryotic system is far smaller (three core Uvr proteins), but the logical sequence of steps is preserved.

### Related Mechanisms: Alternative Repair of UV Lesions

- **Photoreactivation.** Photolyase enzymes use visible or near-UV light energy to directly reverse CPDs or 6-4PPs. They are present in many bacteria, archaea, plants and some animals, but **placental mammals, including humans, lack photolyase**, and depend on NER for removal of UV photoproducts.
- **UV damage endonuclease (UVDE)** and **base excision-based** pathways exist in some organisms as alternative routes [taxonomic distribution is patchy].
- **Translesion synthesis (TLS)** by **DNA polymerase η** (defective in **XP variant**, XP-V) bypasses unrepaired CPDs with high accuracy for TT dimers, preventing replication fork collapse. TLS is a damage tolerance mechanism, not repair.

### Cell-Cycle Regulation and Signaling

- NER operates throughout the cell cycle, though efficiency varies with chromatin state and cell cycle phase.
- **p53** upregulates *XPC*, *DDB2* and other NER genes after DNA damage, increasing capacity for GG-NER. This is one reason that loss of p53 function impairs global repair of CPDs.
- NER intermediates (single-stranded gaps coated with RPA) can activate **ATR-Chk1** checkpoint signaling. In non-dividing cells, repair-associated gaps can generate checkpoint responses and contribute to cytotoxicity.

### Quantitative Aspects of Repair

Repair kinetics are often approximated by first-order decay of the lesion level $L(t)$ with rate constant $k$:

$$L(t) = L_0 e^{-kt}$$

The time for half of the lesions to be removed is:

$$t_{1/2} = \frac{\ln 2}{k}$$

In UV-irradiated human fibroblasts, **6-4PPs are removed within hours** (rapid), while **CPDs are removed more slowly**, over many hours to a day or more, with large variation by cell type and dose [approximate, experiment-dependent]. This difference stems from the stronger helix distortion of 6-4PPs, which are recognized efficiently by XPC without UV-DDB.

**Example**

The script below simulates removal of 6-4PPs and CPDs using illustrative (not measured) half-times.

```python
import math

# Illustrative half-times (hours); not experimental values
half_times = {"6-4PP": 1.5, "CPD": 12.0}
initial = 100.0  # percent of lesions at t = 0

print(f"{'time (h)':>8} | " + " | ".join(f"{name:>8}" for name in half_times))
for t in (0, 1, 2, 4, 8, 12, 24):
    row = []
    for name, th in half_times.items():
        k = math.log(2) / th
        row.append(f"{initial * math.exp(-k * t):8.1f}")
    print(f"{t:>8} | " + " | ".join(row))
```

**Output**

```text
time (h) |    6-4PP |      CPD
       0 |    100.0 |    100.0
       1 |     63.0 |     94.4
       2 |     39.7 |     89.1
       4 |     15.7 |     79.4
       8 |      2.5 |     63.0
      12 |      0.4 |     50.0
      24 |      0.0 |     25.0
```

Actual removal is rarely a single exponential. It is usually biphasic and depends on the cell type, chromatin context, whether the lesion is in transcribed DNA, and UV dose.

### Human Disorders of NER

| Disorder | Genes | Pathway affected | Principal features |
| --- | --- | --- | --- |
| **Xeroderma pigmentosum (XP)** | *XPA*, *XPB* (*ERCC3*), *XPC*, *XPD* (*ERCC2*), *XPE* (*DDB2*), *XPF* (*ERCC4*), *XPG* (*ERCC5*) | GG-NER (and TC-NER for some groups) | Extreme sun sensitivity, freckling, very high skin cancer risk (roughly 1,000-fold in sun-exposed areas, an approximate figure); some groups develop progressive neurological degeneration |
| **XP variant (XP-V)** | *POLH* (Pol η) | Translesion synthesis, not NER | Skin cancer predisposition; normal NER |
| **Cockayne syndrome (CS)** | *CSA* (*ERCC8*), *CSB* (*ERCC6*); some *XPB*, *XPD*, *XPG* alleles | TC-NER and transcription recovery | Growth failure, microcephaly, neurodevelopmental defects, photosensitivity, premature-aging features; no strong skin cancer predisposition |
| **Trichothiodystrophy (TTD)** | *XPD*, *XPB*, *TTDA* (*GTF2H5*) | TFIIH stability and function | Brittle, sulfur-deficient hair, ichthyosis, intellectual impairment, photosensitivity in many cases |
| **UV-sensitive syndrome (UVSS)** | *CSA*, *CSB*, *UVSSA* | TC-NER (transcription recovery) | Photosensitivity without major developmental or neurological features |
| **Cerebro-oculo-facio-skeletal syndrome (COFS)** | *CSB*, *XPD*, *XPG*, *ERCC1* | Severe NER and TC-NER defect | Very severe early-onset neurodevelopmental disease |
| **XFE progeroid syndrome** | *XPF (ERCC4)* | Mild reduction in multiple repair functions | Progeroid features |

The clinical diversity is partly explained by the **dual roles** of some NER proteins. For example, XPD and XPB are TFIIH subunits that also function in transcription, so some mutations impair transcription (producing CS or TTD features) rather than only repair (producing XP). XPF-ERCC1 also functions in interstrand crosslink repair and homologous recombination subpathways, while XPG participates in other transactions. The relative contribution of transcription defects versus accumulation of unrepaired damage to the neurological and aging phenotypes is debated [mechanisms not fully resolved].

### Cancer Genomics and Therapeutic Relevance

- **UV mutational signature.** Skin cancers show C→T transitions at dipyrimidine sites (COSMIC SBS7 family), reflecting unrepaired CPDs and 6-4PPs. Mutation rates are elevated at sites of poor GG-NER access, such as transcription factor binding sites and nucleosome-bound regions.
- **Replication-transcription strand asymmetry.** Transcriptional strand bias of mutations in genes reflects TC-NER removing lesions from the template strand more efficiently.
- **Cisplatin resistance.** NER removes cisplatin intrastrand adducts. High expression of *ERCC1* and other NER genes has been proposed as a marker of resistance in some tumors, though clinical validation has been inconsistent [Unverified]. Conversely, NER deficiency (for example in testicular cancers with low XPA or ERCC1) is thought to contribute to their high cisplatin sensitivity.
- **Mutations in *ERCC2*.** Somatic mutations in *ERCC2* in bladder cancer are associated with increased sensitivity to cisplatin-based chemotherapy in some studies.
- **Natural products.** The anticancer drug **trabectedin** and **illudin S** produce lesions whose cytotoxicity depends on TC-NER, so TC-NER-deficient cells can be hypersensitive. Reports about such mechanism-based vulnerabilities continue to develop.

### Experimental Methods

| Method | Measurement |
| --- | --- |
| **Unscheduled DNA synthesis (UDS)** | Incorporation of radiolabeled thymidine in non-S-phase cells after UV, a classical measure of GG-NER |
| **Host cell reactivation (HCR)** | Repair capacity from the expression of a UV-damaged reporter plasmid |
| **Immunodetection of CPDs and 6-4PPs** | Slot-blot, ELISA or immunofluorescence with lesion-specific antibodies |
| **Recovery of RNA synthesis (RRS)** | Resumption of transcription after UV as a TC-NER measure, using ³H-uridine or EU labeling |
| **Comet assay with repair incubation** | Incision-dependent breaks during NER |
| **Excision-repair sequencing (XR-seq)** | Maps the excised ~26 nt oligomers genome-wide to show repair rates by genomic region and strand |
| **CPD-seq / Damage-seq** | Maps where lesions form and persist |
| **In vitro reconstituted NER** | Purified proteins on a damaged plasmid, measuring incision or repair synthesis |
| **Live-cell imaging of fluorescently tagged repair factors** | Recruitment kinetics at local UV damage |

### Common Misconceptions

- **"NER removes a single damaged base."** NER excises an oligonucleotide of about 24 to 32 nt that contains the lesion, not an individual base, and then resynthesizes it.
- **"NER recognizes specific chemical structures."** It recognizes helix distortion and disrupted base pairing, which is why it handles many unrelated lesions. Specificity comes from the verification step by TFIIH-XPD.
- **"XP and Cockayne syndrome are the same disease."** They affect partly overlapping genes but cause different phenotypes. XP greatly raises skin cancer risk, while CS features developmental and neurodegenerative disease without strong cancer predisposition.
- **"Humans repair UV damage by photoreactivation."** Placental mammals lack photolyase and rely on NER.
- **"TC-NER is a separate pathway from NER."** It is a sub-pathway that uses the same core excision machinery and differs in how damage is detected.
- **"NER only matters for UV."** It also handles bulky chemical adducts, platinum crosslinks and some oxidative lesions.

**Conclusion**

Nucleotide excision repair removes bulky, helix-distorting lesions by recognizing structural distortion, verifying the damage with the TFIIH helicases, making dual incisions with XPF-ERCC1 and XPG, and resynthesizing a 24 to 32 nt patch using the undamaged strand as template. The two sub-pathways, GG-NER and TC-NER, differ in their detection mechanism (XPC with UV-DDB versus stalled RNA polymerase II with CSB and CSA) but share the same downstream machinery. Because NER protects the genome from UV and chemical carcinogens and supports transcription, its defects produce a spectrum of severe human diseases, including xeroderma pigmentosum, Cockayne syndrome and trichothiodystrophy, and its activity influences responses to platinum-based chemotherapy.

**Related Topics**

- Ultraviolet damage and photoproduct chemistry
- Base excision repair
- Mismatch repair
- Interstrand crosslink repair and the Fanconi anemia pathway
- Translesion synthesis and DNA polymerase η
- TFIIH structure and its dual roles in transcription and repair
- RNA polymerase II stalling, ubiquitylation and transcription recovery
- Chromatin remodeling and the DNA damage response
- p53 regulation of DNA repair genes
- Xeroderma pigmentosum, Cockayne syndrome and trichothiodystrophy genetics
- Mutational signatures of UV exposure and cisplatin
- XR-seq and genome-wide repair mapping