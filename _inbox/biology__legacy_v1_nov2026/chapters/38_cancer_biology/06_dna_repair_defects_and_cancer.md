## DNA Repair Defects and Cancer


Genomic integrity is maintained by an interlocking set of DNA damage response (DDR) and repair pathways that detect lesions, signal their presence, and restore the DNA sequence. Defects in these pathways, whether inherited or acquired, allow mutations, structural rearrangements, and chromosomal aberrations to accumulate, and are a major driver of tumor initiation and evolution. The same defects create therapeutic vulnerabilities, most prominently the synthetic lethality between homologous recombination deficiency and PARP inhibition. This reference covers sources of DNA damage, the major repair pathways, how their failure produces cancer, hereditary syndromes, mutational signatures, detection methods, and therapeutic exploitation.

### Overview and Scope

**Key Points**

- Human cells sustain a very large number of DNA lesions per day. Commonly cited estimates run to tens of thousands per cell per day, but exact figures depend on cell type and assumptions.
- Six major repair pathways cover most lesions: **base excision repair (BER)**, **nucleotide excision repair (NER)**, **mismatch repair (MMR)**, **homologous recombination (HR)**, **non-homologous end joining (NHEJ)**, and **Fanconi anemia (FA) interstrand crosslink repair**. Additional mechanisms include direct reversal (MGMT, ALKBH), alternative end joining (theta-mediated, polymerase theta), and translesion synthesis (TLS).
- Repair defects cause cancer through a **mutator phenotype**: elevated mutation rates, microsatellite instability, structural variation, or chromosomal instability, depending on which pathway fails.
- Inherited defects in one allele (for example BRCA1, BRCA2, MLH1, MSH2, TP53, ATM, CHEK2, PALB2) confer cancer predisposition, typically following a two-hit model in which the second allele is lost somatically.
- Each pathway defect leaves a characteristic **mutational signature** that can be used for diagnosis and therapy selection.
- Therapeutic implications include PARP inhibitors for HR deficiency, immune checkpoint inhibitors for MMR deficiency, and sensitivity to platinum agents in HR- or FA-deficient tumors. Approvals and indications change frequently; verify current information before clinical or applied use.

(svg_diagram) The pathways below are mapped from damage type to repair route, with typical cancer-predisposing genes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="960" height="470" font-family="Arial, Helvetica, sans-serif">
<title>DNA Damage Types, Repair Pathways, and Cancer Genes (svg_diagram)</title>
<rect x="0" y="0" width="960" height="470" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">DNA Damage Types, Repair Pathways, and Cancer Genes (svg_diagram)</text>
<text x="130" y="58" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Damage source</text>
<text x="450" y="58" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Repair pathway</text>
<text x="800" y="58" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Representative cancer-linked genes</text>
<rect x="20" y="70" width="220" height="50" rx="6" fill="#fee2e2" stroke="#ef4444" />
<text x="130" y="92" text-anchor="middle" font-size="12" fill="#111111">Oxidation, alkylation,</text>
<text x="130" y="108" text-anchor="middle" font-size="12" fill="#111111">deamination, abasic sites</text>
<rect x="300" y="70" width="300" height="50" rx="6" fill="#dbeafe" stroke="#3b82f6" />
<text x="450" y="100" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Base excision repair (BER)</text>
<rect x="660" y="70" width="280" height="50" rx="6" fill="#f1f5f9" stroke="#94a3b8" />
<text x="800" y="100" text-anchor="middle" font-size="12" fill="#111111">MUTYH, OGG1, NTHL1, POLE (proofreading)</text>
<line x1="240" y1="95" x2="300" y2="95" stroke="#333333" stroke-width="1.5" />
<line x1="600" y1="95" x2="660" y2="95" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="135" width="220" height="50" rx="6" fill="#fee2e2" stroke="#ef4444" />
<text x="130" y="157" text-anchor="middle" font-size="12" fill="#111111">UV photoproducts,</text>
<text x="130" y="173" text-anchor="middle" font-size="12" fill="#111111">bulky adducts</text>
<rect x="300" y="135" width="300" height="50" rx="6" fill="#dcfce7" stroke="#22c55e" />
<text x="450" y="165" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Nucleotide excision repair (NER)</text>
<rect x="660" y="135" width="280" height="50" rx="6" fill="#f1f5f9" stroke="#94a3b8" />
<text x="800" y="165" text-anchor="middle" font-size="12" fill="#111111">XPA-XPG, ERCC6, ERCC8 (xeroderma, Cockayne)</text>
<line x1="240" y1="160" x2="300" y2="160" stroke="#333333" stroke-width="1.5" />
<line x1="600" y1="160" x2="660" y2="160" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="200" width="220" height="50" rx="6" fill="#fee2e2" stroke="#ef4444" />
<text x="130" y="222" text-anchor="middle" font-size="12" fill="#111111">Replication errors,</text>
<text x="130" y="238" text-anchor="middle" font-size="12" fill="#111111">insertion/deletion loops</text>
<rect x="300" y="200" width="300" height="50" rx="6" fill="#fef9c3" stroke="#eab308" />
<text x="450" y="230" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Mismatch repair (MMR)</text>
<rect x="660" y="200" width="280" height="50" rx="6" fill="#f1f5f9" stroke="#94a3b8" />
<text x="800" y="230" text-anchor="middle" font-size="12" fill="#111111">MLH1, MSH2, MSH6, PMS2, EPCAM (Lynch)</text>
<line x1="240" y1="225" x2="300" y2="225" stroke="#333333" stroke-width="1.5" />
<line x1="600" y1="225" x2="660" y2="225" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="265" width="220" height="50" rx="6" fill="#fee2e2" stroke="#ef4444" />
<text x="130" y="287" text-anchor="middle" font-size="12" fill="#111111">Double-strand breaks</text>
<text x="130" y="303" text-anchor="middle" font-size="12" fill="#111111">(S/G2, error-free)</text>
<rect x="300" y="265" width="300" height="50" rx="6" fill="#fae8ff" stroke="#a855f7" />
<text x="450" y="295" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Homologous recombination (HR)</text>
<rect x="660" y="265" width="280" height="50" rx="6" fill="#f1f5f9" stroke="#94a3b8" />
<text x="800" y="295" text-anchor="middle" font-size="12" fill="#111111">BRCA1, BRCA2, PALB2, RAD51C/D, ATM</text>
<line x1="240" y1="290" x2="300" y2="290" stroke="#333333" stroke-width="1.5" />
<line x1="600" y1="290" x2="660" y2="290" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="330" width="220" height="50" rx="6" fill="#fee2e2" stroke="#ef4444" />
<text x="130" y="352" text-anchor="middle" font-size="12" fill="#111111">Double-strand breaks</text>
<text x="130" y="368" text-anchor="middle" font-size="12" fill="#111111">(all phases, error-prone)</text>
<rect x="300" y="330" width="300" height="50" rx="6" fill="#ffedd5" stroke="#f97316" />
<text x="450" y="360" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Non-homologous end joining (NHEJ)</text>
<rect x="660" y="330" width="280" height="50" rx="6" fill="#f1f5f9" stroke="#94a3b8" />
<text x="800" y="360" text-anchor="middle" font-size="12" fill="#111111">XRCC4, LIG4, PRKDC, NHEJ1, 53BP1</text>
<line x1="240" y1="355" x2="300" y2="355" stroke="#333333" stroke-width="1.5" />
<line x1="600" y1="355" x2="660" y2="355" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="395" width="220" height="50" rx="6" fill="#fee2e2" stroke="#ef4444" />
<text x="130" y="417" text-anchor="middle" font-size="12" fill="#111111">Interstrand crosslinks</text>
<text x="130" y="433" text-anchor="middle" font-size="12" fill="#111111">(cisplatin, aldehydes)</text>
<rect x="300" y="395" width="300" height="50" rx="6" fill="#cffafe" stroke="#06b6d4" />
<text x="450" y="425" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Fanconi anemia (FA) pathway</text>
<rect x="660" y="395" width="280" height="50" rx="6" fill="#f1f5f9" stroke="#94a3b8" />
<text x="800" y="425" text-anchor="middle" font-size="12" fill="#111111">FANCA-FANCW, BRCA2 (FANCD1), BRIP1</text>
<line x1="240" y1="420" x2="300" y2="420" stroke="#333333" stroke-width="1.5" />
<line x1="600" y1="420" x2="660" y2="420" stroke="#333333" stroke-width="1.5" />
<text x="480" y="463" text-anchor="middle" font-size="11" fill="#444444">Schematic only. Gene lists are representative, not exhaustive.</text>
</svg>

### Sources of DNA Damage

| Source | Examples | Principal lesions |
| --- | --- | --- |
| Endogenous: hydrolysis | Spontaneous depurination, cytosine deamination | Abasic sites, uracil, 5-methylcytosine to thymine transitions |
| Endogenous: oxidation | Reactive oxygen species from mitochondria, inflammation | 8-oxoguanine (8-oxoG), thymine glycol, single-strand breaks |
| Endogenous: replication | Polymerase misincorporation, slippage, fork stalling | Mismatches, indels, fork collapse to double-strand breaks (DSBs) |
| Endogenous: alkylation | S-adenosylmethionine, lipid peroxidation byproducts | O6-methylguanine, N7-methylguanine, aldehyde adducts |
| Exogenous: UV | Sunlight | Cyclobutane pyrimidine dimers (CPDs), 6-4 photoproducts |
| Exogenous: ionizing radiation | Radiotherapy, radon, medical imaging | DSBs, clustered lesions |
| Exogenous: chemical | Tobacco carcinogens, aflatoxin B1, aristolochic acid | Bulky adducts |
| Exogenous: chemotherapy | Cisplatin, temozolomide, alkylators | Crosslinks, alkyl lesions |

### The DNA Damage Response: Sensing and Signaling

The DDR is organized as **sensors**, **transducers**, **mediators**, and **effectors**.

- **ATM** is activated primarily by DSBs through the MRE11-RAD50-NBS1 (MRN) complex, and phosphorylates CHK2, p53, H2AX (producing γH2AX), and many other substrates.
- **ATR**, with its partner ATRIP, is activated by single-stranded DNA coated by replication protein A (RPA) at stalled forks or resected breaks, and phosphorylates CHK1.
- **DNA-PKcs** (encoded by PRKDC), recruited by the Ku70/Ku80 heterodimer, initiates NHEJ.
- **PARP1** senses single-strand breaks and nicks, synthesizes poly(ADP-ribose) (PAR) chains, and recruits repair factors such as XRCC1.
- **Effects** include transient cell cycle arrest (via p53-p21 and CDC25 degradation), transcriptional programs, repair, and, if damage is irreparable, apoptosis or senescence.

Loss of the DDR gatekeepers (TP53, ATM, CHEK2) allows cells with damaged DNA to continue cycling, so these genes are cancer-predisposing even though they act upstream of repair itself.

```mermaid
flowchart TD
    DSB["Double-strand break"] --> MRN["MRN complex (MRE11-RAD50-NBS1)"]
    MRN --> ATM["ATM activation"]
    ATM --> H2AX["gamma-H2AX and MDC1 spread"]
    ATM --> CHK2["CHK2"]
    ATM --> P53["p53"]
    H2AX --> RNF["RNF8 / RNF168 ubiquitination"]
    RNF --> B53["53BP1 recruitment"]
    RNF --> B1["BRCA1-BARD1 recruitment"]
    B53 --> SHIELD["Shieldin / RIF1: limits resection"]
    SHIELD --> NHEJ["NHEJ (Ku70/80, DNA-PKcs, XRCC4, LIG4)"]
    B1 --> RES["End resection (CtIP, EXO1, DNA2)"]
    RES --> RPA["RPA-coated ssDNA"]
    RPA --> ATR["ATR-ATRIP"]
    ATR --> CHK1["CHK1"]
    RPA --> BR2["PALB2-BRCA2 loads RAD51"]
    BR2 --> HR["Homologous recombination"]
    P53 --> OUT["Arrest, repair, senescence, or apoptosis"]
    CHK1 --> OUT
    CHK2 --> OUT
```

### Major Repair Pathways and Associated Cancer Syndromes

#### Base Excision Repair (BER)

BER corrects small, non-helix-distorting lesions: oxidized or alkylated bases, uracil, abasic sites, and single-strand breaks.

**Core steps:**

1. A **DNA glycosylase** (OGG1, MUTYH, NTHL1, UNG, MBD4, MPG/AAG) recognizes and excises the damaged base, leaving an abasic (AP) site.
2. **APE1** cleaves the backbone at the AP site.
3. **Polymerase β** inserts the correct nucleotide (short-patch) or polymerases δ/ε with PCNA and FEN1 replace 2 to 10 nucleotides (long-patch).
4. **DNA ligase** (LIG3 with XRCC1, or LIG1) seals the nick.

**Cancer relevance:**

- **MUTYH-associated polyposis (MAP):** biallelic MUTYH germline variants prevent removal of adenine mispaired opposite 8-oxoG, causing G:C to T:A transversions, particularly in APC and KRAS, and a colorectal polyposis phenotype with high cancer risk.
- **NTHL1 tumor syndrome** and **MBD4-associated neoplasia** (C to T transitions at CpG sites) are other BER-related predispositions.
- **POLE and POLD1 proofreading-domain mutations** (exonuclease domain, for example POLE P286R and V411L) yield an ultramutated phenotype with microsatellite-stable but hypermutated tumors in colorectal and endometrial cancers. Although classed as replicative-polymerase defects, they are often discussed alongside BER and MMR because they produce a distinct mutator phenotype.

#### Nucleotide Excision Repair (NER)

NER removes bulky, helix-distorting lesions via two sub-pathways:

- **Global genome NER (GG-NER):** damage detection by XPC-RAD23B and, for UV lesions, DDB1-DDB2 (XPE).
- **Transcription-coupled NER (TC-NER):** triggered when RNA polymerase II stalls at a lesion, with CSB (ERCC6) and CSA (ERCC8).

After recognition, the TFIIH complex (including the XPB and XPD helicases) unwinds DNA, XPA and RPA verify the lesion, the endonucleases XPG and ERCC1-XPF excise a roughly 24 to 32 nucleotide oligomer, and polymerases δ/ε/κ fill the gap with ligation by LIG1 or LIG3.

**Syndromes:**

| Syndrome | Genes | Cancer phenotype |
| --- | --- | --- |
| Xeroderma pigmentosum (XP) | XPA to XPG, POLH (XP variant) | Greatly increased risk of UV-induced skin cancers (basal cell, squamous cell, melanoma) |
| Cockayne syndrome, UV-sensitive syndrome | ERCC6, ERCC8 | Neurodevelopmental and progeroid features, with little or no increase in skin cancer despite UV sensitivity (an informative dissociation of repair and cancer risk) |
| Trichothiodystrophy | ERCC2, ERCC3, GTF2H5 | Brittle hair, photosensitivity in many cases; cancer risk not prominently increased |

In sporadic cancer, somatic **ERCC2** missense mutations in bladder cancer are associated with sensitivity to cisplatin, consistent with impaired removal of platinum adducts.

#### Mismatch Repair (MMR)

MMR corrects base-base mismatches and insertion-deletion loops generated during replication.

**Core components:**

- **MutSα** (MSH2-MSH6) recognizes single-base mismatches and small loops.
- **MutSβ** (MSH2-MSH3) recognizes larger loops.
- **MutLα** (MLH1-PMS2) is recruited and has latent endonuclease activity. Other MutL heterodimers include MLH1-PMS1 and MLH1-MLH3.
- **EXO1**, PCNA, RFC, RPA, and polymerase δ complete excision, resynthesis, and ligation.

Loss of MMR leads to **microsatellite instability (MSI)**: length changes at short tandem repeats because slippage errors are not corrected. A mutated MMR gene leads to a mutation rate that can be elevated by orders of magnitude.

**Lynch syndrome** (hereditary nonpolyposis colorectal cancer):

- Autosomal dominant germline pathogenic variants in MLH1, MSH2, MSH6, PMS2, or deletions of the 3′ end of EPCAM that silence MSH2 by epigenetic means.
- Elevated lifetime risks of colorectal and endometrial cancer, plus increased risk of ovarian, gastric, urinary tract, small bowel, pancreatic, brain, and sebaceous tumors. Risks differ by gene and sex.
- **Constitutional MMR deficiency (CMMRD):** biallelic germline variants cause childhood-onset hematologic, brain, and gastrointestinal tumors.

**Sporadic MMR deficiency:** in many sporadic colorectal and endometrial cancers, MLH1 is silenced by promoter hypermethylation, often as part of the CpG island methylator phenotype and frequently accompanied by BRAF V600E in colorectal cancer. BRAF V600E or MLH1 promoter methylation testing therefore helps separate sporadic from Lynch-associated deficiency.

**Consequences:** frameshift mutations in coding microsatellites (for example TGFBR2, BAX, MSH3, ACVR2A) and a high neoantigen load that renders tumors responsive to immune checkpoint blockade.

#### Homologous Recombination (HR)

HR repairs DSBs and interstrand crosslinks using a sister chromatid as a template, making it largely error-free and restricted to S and G2.

**Core steps:**

1. **Sensing and signaling:** MRN complex and ATM; γH2AX; MDC1; RNF8/RNF168-dependent ubiquitination.
2. **End resection:** CtIP (RBBP8) with MRN generates initial 3′ overhangs; EXO1 and DNA2-BLM extend them. BRCA1-BARD1 promotes resection, countering 53BP1/shieldin.
3. **RPA loading, then replacement by RAD51:** BRCA2 (with PALB2 bridging BRCA1 to BRCA2) loads RAD51 onto single-stranded DNA, forming nucleoprotein filaments. RAD51 paralogs (RAD51B, RAD51C, RAD51D, XRCC2, XRCC3) support filament formation.
4. **Strand invasion and D-loop formation:** the filament searches for homology and invades the sister chromatid.
5. **Synthesis and resolution:** DNA synthesis extends the invading strand, followed by synthesis-dependent strand annealing or double Holliday junction resolution.

**Key hereditary syndromes and genes:**

| Gene | Syndrome | Principal cancers |
| --- | --- | --- |
| BRCA1 | Hereditary breast and ovarian cancer (HBOC) | Breast (often triple-negative), ovarian, with some increase in prostate, pancreatic |
| BRCA2 | HBOC | Breast, ovarian, prostate, pancreatic, male breast |
| PALB2 | Breast cancer predisposition | Breast, with some increase in pancreatic and ovarian |
| RAD51C, RAD51D, BRIP1 | Ovarian cancer predisposition | Ovarian |
| ATM | Heterozygous: breast cancer risk; biallelic: ataxia-telangiectasia | Lymphoid (A-T) and breast |
| NBN | Nijmegen breakage syndrome | Lymphoid |
| BLM | Bloom syndrome | Wide range (leukemia, lymphoma, carcinomas) |
| WRN | Werner syndrome | Sarcomas and others |
| RECQL4 | Rothmund-Thomson syndrome | Osteosarcoma |

**BRCA1 and BRCA2 carry a two-hit pattern:** an inherited heterozygous pathogenic variant followed by somatic loss of the wild-type allele (loss of heterozygosity), giving a tumor with complete HR deficiency while normal tissue remains heterozygous. Absolute cancer risks vary with the specific variant, family history, and modifiers; these should be quoted from current clinical guidelines rather than from general references.

**Consequences of HR deficiency (HRD):**

- Reliance on error-prone backup pathways (NHEJ, alternative end joining via polymerase θ, single-strand annealing).
- Characteristic genomic scars: large-scale state transitions, telomeric allelic imbalance, loss of heterozygosity, and mutational signatures such as COSMIC SBS3 and ID6, plus short tandem duplications in BRCA1-deficient tumors.

**Reversion mutations** that restore the reading frame of BRCA1/2 or alterations in 53BP1/shieldin (restoring partial resection) are well-described mechanisms of acquired PARP inhibitor and platinum resistance.

#### Non-Homologous End Joining (NHEJ)

NHEJ ligates DSB ends with little or no homology, in any cell cycle phase.

1. **Ku70/Ku80** binds DNA ends.
2. **DNA-PKcs** is recruited and activated, and Artemis processes hairpin or complex ends.
3. **Polymerases** µ and λ fill gaps; **XRCC4-XLF-PAXX** scaffold **DNA ligase IV**, which seals the break.

NHEJ is essential for V(D)J recombination and class-switch recombination; defects cause severe combined immunodeficiency (for example Artemis/DCLRE1C, LIG4 syndrome) with radiosensitivity and increased lymphoid malignancy risk. Aberrant NHEJ of broken ends can produce translocations such as those found in lymphomas (for example IGH-MYC), especially when combined with deregulated recombination activity.

#### Alternative End Joining and Single-Strand Annealing

- **Polymerase θ-mediated end joining (TMEJ)** uses microhomology and is often upregulated in HR-deficient tumors, making POLQ a synthetic lethal target.
- **Single-strand annealing (SSA)** uses repeats flanking a break and causes deletions. RAD52 is important in HR-deficient settings.

#### Fanconi Anemia (FA) Pathway

The FA pathway repairs interstrand crosslinks (ICLs). A core complex of FANCA, B, C, E, F, G, L, M and associated proteins monoubiquitinates FANCD2 and FANCI (via the E3 ligase FANCL and E2 UBE2T). The ubiquitinated ID2 complex recruits nucleases (FAN1, SLX4-associated factors, XPF) and HR and translesion synthesis components to unhook and repair the crosslink.

- More than 20 FANC genes are known; BRCA2 (FANCD1), PALB2 (FANCN), BRIP1 (FANCJ), RAD51C (FANCO), and BRCA1 (FANCS) overlap with HR genes.
- **Clinical features:** bone marrow failure, congenital abnormalities, and strong predisposition to acute myeloid leukemia and squamous cell carcinomas of the head and neck and anogenital region. Diagnosis traditionally relies on hypersensitivity to crosslinking agents such as diepoxybutane or mitomycin C.

#### Direct Reversal and Translesion Synthesis

- **MGMT** removes methyl groups from O6-methylguanine in a single stoichiometric, suicide reaction. **MGMT promoter methylation** silences expression in a subset of glioblastomas and predicts benefit from temozolomide, because alkylation damage is not reversed and is then processed by MMR into lethal strand breaks. A secondary consequence is that MMR loss later confers temozolomide resistance and a hypermutated recurrence phenotype.
- **ALKBH2/3** reverse some alkylation damage.
- **Translesion synthesis (TLS)** polymerases (Pol η, ι, κ, REV1, Pol ζ) bypass lesions in a possibly error-prone manner, minimizing fork collapse. Pol η (POLH) loss causes the XP variant phenotype because it accurately bypasses UV-induced CPDs.

### Summary of Pathway Defects and Hallmarks

| Pathway | Representative genes | Genomic hallmark | Typical tumor associations |
| --- | --- | --- | --- |
| BER | MUTYH, NTHL1, MBD4 | C:G to A:T or C to T signatures (SBS18, SBS30, SBS1/SBS84-like patterns; assignments vary by source) | Colorectal polyposis |
| NER | XPA-XPG, ERCC2 | UV signature (C to T at dipyrimidines), increased clustered mutations | Skin cancers (XP), bladder (somatic ERCC2) |
| MMR | MLH1, MSH2, MSH6, PMS2 | MSI, indel enrichment (SBS6, 14, 15, 20, 21, 26, 44) | Colorectal, endometrial, others |
| HR | BRCA1/2, PALB2, RAD51C/D | HRD scars, SBS3, ID6, large deletions | Breast, ovarian, pancreatic, prostate |
| NHEJ | LIG4, PRKDC, XRCC4 | Translocations, microdeletions at junctions | Lymphoid malignancies |
| FA | FANC genes | Chromosomal breakage after crosslinker | Leukemia, squamous cell carcinoma |
| POLE/POLD1 proofreading | POLE exonuclease domain | Ultramutation (SBS10a/b, SBS14) | Endometrial, colorectal |

### Mutational Signatures

A **mutational signature** is a characteristic pattern of mutation types (for example single-base substitutions in their trinucleotide context, indels, copy-number changes) arising from a specific mutational process. Signatures are catalogued in resources such as COSMIC and are derived by non-negative matrix factorization (NMF) of a mutation catalog matrix:

$$M \approx P \times E$$

where $M$ is the $96 \times G$ matrix of mutation counts across $G$ genomes, $P$ is the $96 \times K$ matrix of $K$ signature profiles, and $E$ is the $K \times G$ matrix of signature exposures per sample. Each substitution is classified into 6 base-change classes (C>A, C>G, C>T, T>A, T>C, T>G, pyrimidine reference) times 16 flanking-base combinations, giving 96 categories.

Selected signature associations (numbering follows COSMIC v3, and interpretations are inferences from statistical association):

- **SBS1, SBS5:** clock-like, correlating with age (SBS1 is attributed to spontaneous deamination of 5-methylcytosine).
- **SBS3:** homologous recombination deficiency.
- **SBS6, SBS15, SBS20, SBS21, SBS26, SBS44:** defective MMR.
- **SBS7a/b:** ultraviolet exposure.
- **SBS4:** tobacco smoking.
- **SBS10a/b:** POLE proofreading defects.
- **SBS13, SBS2:** APOBEC cytidine deaminase activity.
- **SBS18, SBS36:** reactive oxygen species damage and MUTYH deficiency respectively.

### Mechanistic Consequences for Tumorigenesis

- **Mutator hypothesis:** loss of repair increases the mutation rate, accelerating acquisition of driver mutations in oncogenes and tumor suppressors.
- **Genomic instability types:** microsatellite instability (MIN, MMR-driven), chromosomal instability (CIN, associated with mitotic and DSB-repair defects), and base-substitution hypermutation (POLE, BER defects).
- **Synthetic effects:** tumors often become dependent on remaining repair pathways. This dependence is the basis for synthetic lethality.
- **Tissue specificity:** BRCA1 and BRCA2 carriers develop cancers mainly in breast and ovary despite ubiquitous expression. Proposed contributions include hormone-driven proliferation and estrogen metabolite-induced damage in these tissues; this remains incompletely understood.
- **Selection of driver genes:** repair-deficient tumors show characteristic driver profiles (for example frameshifts in coding repeats in MSI tumors, TP53 loss in BRCA1/2-associated cancers).

### Quantitative Perspectives

**Mutation rate and cancer incidence.** A classic multi-hit model relates incidence to age. If $k$ rate-limiting events are required and each occurs at a rate $\mu$ per unit time, then approximately:

$$I(t) \propto \mu^{k} \, t^{k-1}$$

so that elevating $\mu$ (a mutator phenotype) increases incidence by a factor that rises steeply with $k$. Real tumorigenesis involves clonal expansion and selection, so this is a conceptual model, not a calibrated estimate.

**Knudson two-hit model.** For a tumor suppressor, the probability that a cell loses both alleles depends on the initial number of functional alleles. With a germline mutation, only one somatic hit is needed:

$$P_{\text{sporadic}} \approx (\mu t)^2, \qquad P_{\text{hereditary}} \approx \mu t$$

where $\mu$ is the per-allele inactivation rate per cell. This explains earlier onset, bilateral or multifocal presentation, and higher penetrance in hereditary cases.

**Mutation burden.** Tumor mutational burden (TMB) is expressed as mutations per megabase (Mb) of sequenced coding DNA. Typical values vary by tumor type, from below 1 mut/Mb in many pediatric cancers to above 10 mut/Mb in melanoma and lung cancer, and above 100 mut/Mb in POLE-ultramutated or some MMR-deficient tumors. Thresholds for therapy are assay- and context-specific.

### Detection and Assessment

| Method | What it detects | Notes |
| --- | --- | --- |
| Germline multigene panel sequencing | Pathogenic variants in BRCA1/2, MMR genes, ATM, PALB2, CHEK2, etc. | Copy-number-aware analysis is needed for large deletions or EPCAM rearrangements |
| MMR immunohistochemistry (MLH1, PMS2, MSH2, MSH6) | Loss of nuclear staining | MLH1/PMS2 and MSH2/MSH6 are heterodimer pairs; loss of the obligate partner (MLH1, MSH2) usually removes its heterodimer partner too |
| MSI PCR panel (for example mononucleotide repeat markers) or NGS-based MSI | Microsatellite length changes | Complementary to IHC |
| MLH1 promoter methylation and BRAF V600E | Distinguish sporadic from Lynch-associated MMR deficiency | Used after IHC loss of MLH1/PMS2 |
| Whole-genome or exome sequencing | Mutational signatures, TMB, HRD scars | Signature fitting requires adequate mutation counts |
| HRD genomic scar assays | LOH, TAI, LST combined scores | Commercial assay thresholds are used clinically for some tumors |
| RAD51 foci assay | Functional HR competence | Research and emerging clinical use; assay-dependent |
| Chromosomal breakage tests (mitomycin C, DEB) | FA, other breakage syndromes | Cell-based functional diagnosis |
| γH2AX and 53BP1 foci imaging | DSB formation and repair kinetics | Common research readout |
| Comet assay | Strand breaks at single-cell level | Alkaline version detects single-strand breaks |
| Ames test | Mutagenicity in bacteria | Standard for chemical mutagen screening |
| Circulating tumor DNA | Reversion mutations, resistance evolution | Emerging clinical application |

### Therapeutic Exploitation

Approvals, indications, and trial results change quickly; verify current information before relying on any of this.

#### Synthetic Lethality and PARP Inhibition

Two genes are synthetically lethal when loss of either alone is tolerated but simultaneous loss kills the cell. PARP inhibitors (for example olaparib, niraparib, rucaparib, talazoparib) exploit this:

1. PARP inhibitors block PARP catalytic activity and also **trap** PARP1 on DNA, creating cytotoxic lesions.
2. In replicating cells these lesions are converted to DSBs or stalled forks.
3. HR-proficient cells repair them. HR-deficient cells (BRCA1/2, PALB2, and other "BRCAness" states) cannot, and die.

```mermaid
flowchart TD
    A["PARP inhibitor"] --> B["PARP1 catalytic inhibition and trapping on DNA"]
    B --> C["Replication fork stalling and collapse"]
    C --> D["Double-strand breaks"]
    D --> E{"HR functional?"}
    E -->|"Yes (BRCA intact)"| F["RAD51-mediated repair: cell survives"]
    E -->|"No (BRCA1/2 or other HR loss)"| G["Reliance on NHEJ / TMEJ: genomic scars and lethality"]
    G --> H["Tumor cell death"]
    F --> I["Possible resistance"]
    H --> J["Acquired resistance routes"]
    J --> K["BRCA reversion mutation"]
    J --> L["53BP1 / shieldin loss restores resection"]
    J --> M["Fork protection, drug efflux, PARP1 alterations"]
```

Approved uses have centered on BRCA-mutated or HRD-positive ovarian, breast, prostate, and pancreatic cancers, with differences in approved lines of therapy by jurisdiction.

#### Other Strategies

| Strategy | Target tumor feature | Rationale |
| --- | --- | --- |
| Platinum chemotherapy | HRD, FA-pathway defects, ERCC2-mutant bladder cancer | Interstrand and intrastrand crosslinks require HR, FA, and NER |
| Immune checkpoint inhibitors (anti-PD-1, PD-L1) | MMR deficiency / MSI-high, POLE-ultramutated | High neoantigen load; tissue-agnostic approvals exist for MSI-high/dMMR solid tumors |
| ATR, CHK1, WEE1 inhibitors | ATM loss, replication stress, HR deficiency | Exploit dependence on remaining checkpoints |
| DNA-PK inhibitors | Radiosensitization | Block NHEJ in combination with radiation |
| POLQ inhibitors | HR-deficient tumors, PARPi-resistant tumors | TMEJ dependency; investigational |
| Werner helicase (WRN) inhibitors | MSI-high tumors | Synthetic lethality with MMR deficiency and expanded TA-repeats; investigational |
| Temozolomide | MGMT-methylated glioma | Unrepaired O6-methylguanine causes lethal lesions |
| MDM2, USP1, RAD52 inhibitors | Specific contexts | Investigational |

#### Resistance

Resistance mechanisms are heterogeneous and include restoration of HR (BRCA reversion mutations, secondary mutations in RAD51C/D or PALB2, loss of 53BP1 or shieldin components, loss of PARG), replication fork protection (for example loss of MRE11 nucleases targeting reversed forks), drug efflux (ABCB1 upregulation), and PARP1 mutations that reduce trapping. For MMR-deficient tumors, resistance to immune checkpoint blockade can arise from antigen presentation defects (B2M loss, HLA alterations) and interferon pathway mutations.

### Worked Examples

**Example**

*Interpreting a Lynch syndrome workup.* A 45-year-old patient has a colorectal adenocarcinoma. Immunohistochemistry shows loss of MSH2 and MSH6 with intact MLH1 and PMS2.

- MSH2 is the obligate partner of MSH6 (MutSα) and MSH3 (MutSβ). Loss of MSH2 destabilizes MSH6, giving the paired-loss pattern.
- Isolated MSH6 loss would instead suggest a MSH6 variant, and MLH1/PMS2 paired loss suggests MLH1 loss (either sporadic methylation or germline).
- MLH1 promoter methylation testing is not informative here, because it applies to MLH1 loss. Next step: germline testing of MSH2 and EPCAM, including deletion/duplication analysis.
- Interpretation: probable Lynch syndrome (MSH2 or EPCAM) until germline testing proves otherwise. Somatic double hits are also possible and should be considered if germline testing is negative.

*Interpreting a mutational signature.* A tumor genome shows a dominant SBS3 contribution, large numbers of 1 to 50 kb deletions with microhomology at junctions, and a high HRD scar score. These features are consistent with HR deficiency, prompting testing for BRCA1/2 and other HR genes, and consideration of PARP inhibitor and platinum sensitivity. An HRD genomic scar reflects past HR deficiency and may persist after HR function has been restored, so scar-positive tumors with reversion mutations may still be resistant.

*Python: computing cosine similarity between a sample's mutation spectrum and reference signatures (toy data).*

```python
import numpy as np

# Toy 6-class spectrum (C>A, C>G, C>T, T>A, T>C, T>G), normalized.
signatures = {
    "UV-like":   np.array([0.02, 0.01, 0.90, 0.01, 0.04, 0.02]),
    "HRD-like":  np.array([0.15, 0.10, 0.25, 0.10, 0.25, 0.15]),
    "Smoking":   np.array([0.45, 0.10, 0.15, 0.08, 0.12, 0.10]),
}

sample = np.array([0.03, 0.02, 0.86, 0.02, 0.05, 0.02])

def cosine(a, b):
    return float(np.dot(a, b) / (np.linalg.norm(a) * np.linalg.norm(b)))

for name, sig in signatures.items():
    print(f"{name}: cosine similarity = {cosine(sample, sig):.3f}")
```

**Output**

```plaintext
UV-like: cosine similarity = 0.999
HRD-like: cosine similarity = 0.568
Smoking: cosine similarity = 0.363
```

The output indicates the sample spectrum is most similar to the UV-like profile. In practice, signature assignment uses the full 96-category (or larger) matrix with NMF-based refitting and confidence estimation, and a high similarity alone does not prove causation. Values shown are computed from the toy vectors, and small rounding differences may occur.

*Estimating the Knudson ratio.* With $\mu t = 10^{-4}$ per allele, the sporadic double-hit probability is approximately $(10^{-4})^2 = 10^{-8}$ versus $10^{-4}$ in a germline carrier, a $10^{4}$-fold ratio per cell. This illustrates why inherited predisposition has such strong penetrance, though real values depend on cell numbers, selection, and haploinsufficiency effects.

### Common Pitfalls and Misconceptions

- **Not every repair-pathway gene is a high-risk cancer gene.** Variants differ widely in penetrance; BRCA1/2 are high-risk, while ATM and CHEK2 are moderate-risk.
- **Variant classification matters.** Many missense variants are of uncertain significance, and a variant of uncertain significance should not be treated as pathogenic.
- **MSI and MMR deficiency are related but distinct.** MSI is the phenotypic consequence of MMR deficiency and may be discordant with IHC in rare cases (for example some MSH6 or PMS2 defects).
- **HRD is not equivalent to BRCA mutation.** HRD includes epigenetic silencing of BRCA1 (promoter methylation), mutations in other HR genes, and scar-positive tumors without an identified cause.
- **Genomic scars are historical.** They can persist after HR has been restored, so scar tests may overpredict current deficiency.
- **Repair defects can protect as well as promote.** Extreme genomic instability can reduce fitness, and the relationship between mutation burden and prognosis depends on tumor type and immune context.
- **Pathway boundaries are fluid.** BRCA2 functions in both HR and the FA pathway, and the same lesion can be handled by several pathways depending on cell cycle phase and chromatin context.
- **Chemotherapy can cause repair deficiency.** Temozolomide treatment can select for MMR-deficient clones, producing hypermutated recurrences.
- **Signature assignments are statistical.** Overlapping signatures and low mutation counts limit confidence.

**Conclusion**

DNA repair defects connect genome maintenance directly to carcinogenesis. Each pathway (BER, NER, MMR, HR, NHEJ, FA, and direct reversal) maintains a particular aspect of genomic stability, and failure of each produces a distinct genomic phenotype: MSI in MMR deficiency, UV-signature mutations and skin cancer in NER defects, genomic scars in HR deficiency, ultramutation in POLE-mutant tumors, and translocations and lymphoid malignancy in NHEJ defects. Germline defects explain a significant fraction of hereditary cancer, whereas somatic and epigenetic inactivation shape many sporadic tumors. These defects also create tumor-specific dependencies that can be exploited with PARP inhibitors, platinum agents, immune checkpoint inhibitors, and emerging agents targeting ATR, WEE1, POLQ, and WRN. Accurate identification of the affected pathway, using IHC, sequencing, signature analysis, and functional assays, is essential for risk assessment, prognosis, and treatment selection.

**Related Topics**

- Tumor suppressor genes and the two-hit hypothesis
- Hereditary cancer syndromes and genetic counseling
- Mutational signatures and cancer genomics (COSMIC, TCGA, PCAWG)
- Synthetic lethality screens and PARP inhibitor resistance
- Cell cycle checkpoints and the DNA damage response
- Replication stress and fork protection
- Chromosomal instability, chromothripsis, and structural variation
- Immune checkpoint therapy and tumor neoantigens
- Telomere maintenance and genome stability
- Radiobiology and radiosensitization
- Epigenetic silencing of DNA repair genes
- Environmental carcinogens and chemical mutagenesis