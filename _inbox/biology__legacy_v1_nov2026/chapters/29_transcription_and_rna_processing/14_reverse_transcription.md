## Reverse Transcription


### Overview

**Reverse transcription** is the synthesis of DNA from an RNA template, catalyzed by an RNA-dependent DNA polymerase called **reverse transcriptase (RT)**. It reverses the direction of information flow described in the simplest version of the central dogma (DNA → RNA → protein). The product is a complementary DNA (**cDNA**) strand, which can then be converted into double-stranded DNA by DNA-dependent DNA synthesis.

Reverse transcription is central to the life cycles of **retroviruses** (such as HIV-1), **retrotransposons** (LTR and non-LTR), **hepadnaviruses** (such as hepatitis B virus), **caulimoviruses** (plant pararetroviruses), **group II introns**, and the **telomerase** ribonucleoprotein, which synthesizes telomeric DNA repeats from an internal RNA template. It is also the basis of many laboratory methods, including RT-PCR, RNA-seq library preparation, and cDNA cloning.

**Key Points**

- RTs were discovered independently in 1970 by **Howard Temin** and **David Baltimore** (in Rous sarcoma virus and murine leukemia virus virions, respectively). They shared the 1975 Nobel Prize in Physiology or Medicine with Renato Dulbecco.
- Retroviral RT is a multifunctional enzyme with **RNA-dependent DNA polymerase**, **DNA-dependent DNA polymerase**, and **RNase H** activities.
- RTs lack a 3′→5′ proofreading exonuclease, so they are error-prone (commonly cited error rates are on the order of $10^{-4}$ to $10^{-5}$ per nucleotide incorporated, varying by enzyme, template and conditions).
- Strand transfers (template switching) during synthesis cause recombination and contribute to viral diversity.
- RT is a major drug target. Nucleoside/nucleotide RT inhibitors (NRTIs) and non-nucleoside RT inhibitors (NNRTIs) are cornerstones of HIV therapy.
- Reverse transcription is distinct from transcription (DNA → RNA, by RNA polymerase) and from RNA-dependent RNA replication (by RNA-dependent RNA polymerases).

### Historical Background

- **1960s:** Observations that actinomycin D (which blocks DNA-templated synthesis) inhibited Rous sarcoma virus replication led Temin to propose the **provirus hypothesis**, in which RNA tumor viruses replicate through a DNA intermediate. The idea was initially received with skepticism.
- **1970:** Temin and Mizutani, and independently Baltimore, reported RNA-directed DNA polymerase activity in virions.
- **1980s:** Cloning and structural work on HIV-1 RT, together with the AIDS epidemic, made RT a major target of drug development. The first approved anti-HIV drug, zidovudine (AZT), is an NRTI.
- **1984–1990:** Identification of telomerase (Greider and Blackburn) and demonstration that its catalytic subunit (TERT) is a reverse transcriptase.
- **1990s onward:** Discovery of non-LTR retrotransposon RTs (such as LINE-1 ORF2p), group II intron RTs, and engineered RTs with improved processivity and fidelity for laboratory use.
- **Nobel recognition:** 1975 (Temin, Baltimore, Dulbecco), and 2009 (Blackburn, Greider, Szostak, for telomeres and telomerase).

### Classes of Reverse-Transcribing Elements

| Element | Template | Primer | Location of synthesis | Product / outcome |
| --- | --- | --- | --- | --- |
| Retroviruses (HIV-1, MLV, RSV) | Viral genomic RNA (two copies, +strand) | Host tRNA (HIV-1: tRNA^Lys3; RSV: tRNA^Trp) annealed at the primer-binding site (PBS) | Cytoplasm, within the capsid/reverse transcription complex | Linear double-stranded DNA with LTRs, integrated as provirus |
| LTR retrotransposons (Ty1, Ty3, *Drosophila* copia and gypsy) | Element mRNA | Host tRNA (Ty1: tRNA^iMet) | Within virus-like particles (VLPs) in the cytoplasm | Linear dsDNA with LTRs, integrated |
| Hepadnaviruses (HBV) | Pregenomic RNA (pgRNA) | Protein primer (terminal protein domain of the polymerase) for minus strand, then a capped RNA oligonucleotide for plus strand | Within nucleocapsids | Partially double-stranded relaxed circular DNA (rcDNA) |
| Caulimoviruses (CaMV) | 35S pregenomic RNA | Host tRNA^Met | Cytoplasm (viroplasm) | Circular double-stranded DNA |
| Non-LTR retrotransposons (LINE-1, R2) | Element mRNA | Genomic DNA 3′-OH at a nick (target-primed reverse transcription, TPRT) | Nucleus, at the integration site | Element copy inserted at a new genomic locus |
| Group II introns (retrohoming) | Excised intron lariat RNA | Cleaved target DNA strand (TPRT) | Nucleus or organelle, at the target site | Intron DNA copy inserted at an intron-lacking allele |
| Telomerase | Internal RNA template (TER/TERC) | 3′ end of the chromosome (telomeric DNA) | Nucleus, at telomeres | Telomeric repeats (human: TTAGGG) added to chromosome ends |
| Retrons (bacteria) | msr/msd RNA | Internal 2′-OH of a conserved guanosine in the RNA | Cytoplasm | msDNA (RNA-DNA hybrid molecule) used in anti-phage defense in some systems |
| Diversity-generating retroelements (DGRs) | Template repeat (TR) RNA | Target-primed | Bacterial/phage genome | Mutagenic cDNA (adenine-specific) replaces the variable repeat |

### Structure and Function of Reverse Transcriptase

#### Retroviral RT Architecture (HIV-1 as the Reference Model)

HIV-1 RT is a **heterodimer** of p66 (66 kDa; 560 amino acids) and p51 (51 kDa; 440 amino acids). p51 is produced by proteolytic removal of the C-terminal RNase H domain of p66 by HIV-1 protease during virion maturation. The two subunits have the same sequence over their shared region but fold differently: p66 forms the catalytically active enzyme, and p51 plays a mainly structural role.

| Domain (p66) | Approximate residues | Function |
| --- | --- | --- |
| Fingers | 1–85, 118–155 | Contacts template and incoming dNTP |
| Palm | 86–117, 156–236 | Houses the catalytic **YMDD motif** (Tyr183–Met184–Asp185–Asp186) and catalytic aspartates (Asp110, Asp185, Asp186) |
| Thumb | 237–318 | Positions the template-primer duplex |
| Connection | 319–426 | Links polymerase and RNase H domains |
| RNase H | 427–560 | Degrades RNA in RNA:DNA hybrids |

The polymerase domain resembles a right hand (fingers, palm, thumb), a fold shared with many DNA and RNA polymerases. The **two-metal-ion mechanism** applies: two Mg²⁺ ions held by the catalytic aspartates in the palm activate the primer 3′-OH for nucleophilic attack on the α-phosphate of the incoming dNTP and stabilize the pentavalent transition state and the pyrophosphate leaving group.

$$\text{(DNA)}_n + \text{dNTP} \;\xrightarrow{\text{RT, Mg}^{2+}}\; \text{(DNA)}_{n+1} + \text{PP}_i$$

The **RNase H domain** has its own metal-binding active site (catalytic carboxylates include Asp443, Glu478, Asp498 and Asp549 in HIV-1 RT) and cleaves the RNA strand of an RNA:DNA hybrid. Cleavage is distinct from simple degradation because specific sites (such as the polypurine tracts) are spared and used as primers.

#### Enzymatic Activities

1. **RNA-dependent DNA polymerase (RDDP):** Synthesizes minus-strand DNA on the RNA genome.
2. **DNA-dependent DNA polymerase (DDDP):** Synthesizes plus-strand DNA on the minus-strand DNA template.
3. **RNase H:** Degrades RNA in RNA:DNA hybrids, enabling strand transfer and removing the template.
4. **Strand displacement synthesis** and **template switching** (strand transfer), which are required for completion of the proviral DNA.

#### Other RT Types

| RT | Notes |
| --- | --- |
| MLV (Moloney murine leukemia virus) RT | Monomeric in solution (about 75 kDa), widely used as a laboratory enzyme, and engineered variants lack RNase H activity (RNase H–) or have enhanced thermostability |
| AMV (avian myeloblastosis virus) RT | Heterodimeric, has relatively strong RNase H activity and works at higher temperatures than wild-type MLV RT |
| LINE-1 ORF2p | Contains an endonuclease (EN) domain and an RT domain, and performs TPRT |
| Group II intron RTs (for example, from *Lactococcus lactis* LtrA or thermostable *Geobacillus stearothermophilus* GsI-IIC RT, and TGIRT-III) | High processivity and strong template-switching activity, used in specialized RNA-seq methods |
| Telomerase TERT | Contains a TEN domain, RNA-binding domain, RT domain and C-terminal extension; works with an integral RNA template, and is a processive repeat-adding enzyme |
| HBV polymerase | Contains terminal protein (TP), spacer, RT and RNase H domains; uses protein priming |

### The Retroviral Reverse Transcription Pathway

The pathway below describes HIV-1 and other retroviruses with a genome of two plus-strand RNA copies. The viral RNA contains, from 5′ to 3′: **R** (a short repeat), **U5** (unique 5′ sequence), the **primer-binding site (PBS)**, the gene region (gag-pol-env), the **polypurine tract (PPT)**, **U3** (unique 3′ sequence) and **R**. The final product is a double-stranded DNA that has **long terminal repeats (LTRs)** at both ends, each with the organization U3–R–U5.

#### Step-by-Step Mechanism

1. **Initiation (minus-strand strong-stop DNA):** A host tRNA (tRNA^Lys3 for HIV-1) is annealed through its 3′ 18 nucleotides to the PBS, located immediately downstream of U5. RT extends the tRNA 3′-OH, copying U5 and R to produce **minus-strand strong-stop DNA** (−sssDNA). The synthesis stops at the 5′ end of the RNA template (a "strong stop").
2. **RNase H degradation:** RNase H degrades the RNA in the RNA:DNA hybrid (the R and U5 regions of the genome), freeing the −sssDNA.
3. **First strand transfer (minus-strand transfer):** The −sssDNA anneals through its R region to the complementary **R region at the 3′ end** of the same or the second genomic RNA copy (intramolecular or intermolecular transfer). This is a template switch that depends on R-R complementarity.
4. **Minus-strand elongation:** RT continues synthesizing minus-strand DNA along the full length of the genome. RNase H degrades the RNA template as synthesis proceeds, with exceptions.
5. **PPT priming:** RNase H cleavage leaves the **polypurine tract (PPT)**, a purine-rich RNA segment, intact, and the PPT serves as the primer for plus-strand synthesis.
6. **Plus-strand strong-stop DNA synthesis:** RT extends the PPT primer, copying U3, R, U5 and the tRNA primer region (the 18 nt of tRNA covalently attached to minus-strand DNA, up to a modified base) to produce **plus-strand strong-stop DNA** (+sssDNA).
7. **Removal of primers:** RNase H removes the tRNA primer and the PPT primer, which exposes the complementary PBS sequences on the two strands.
8. **Second strand transfer (plus-strand transfer):** The +sssDNA PBS region anneals to the complementary PBS on the 3′ end of the minus-strand DNA (an intramolecular transfer in the usual model).
9. **Completion:** Both strands are extended by RT, with each strand serving as template for the other, and strand displacement leads to a linear, double-stranded DNA with complete LTRs at both ends. A central DNA flap (central polypurine tract, cPPT, and central termination sequence, CTS) is generated in lentiviruses like HIV-1, as a result of second-site plus-strand initiation, and it may facilitate nuclear import [Inference regarding its exact role].

The resulting **linear viral DNA** is part of the **preintegration complex (PIC)**, which is imported into the nucleus (for HIV-1, through the nuclear pore, with the capsid involved in this process) and integrated by integrase to form the provirus.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 640" width="820" height="640" font-family="sans-serif" font-size="12">
<text x="410" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Retroviral Reverse Transcription (svg_diagram)</text>

<text x="20" y="52" fill="currentColor" font-weight="bold">Genomic RNA (+ strand)</text>

<rect x="60" y="60" width="40" height="20" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<text x="80" y="75" text-anchor="middle" fill="#000">R</text>

<rect x="100" y="60" width="70" height="20" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<text x="135" y="75" text-anchor="middle" fill="#000">U5</text>

<rect x="170" y="60" width="30" height="20" fill="#e55" stroke="#900" stroke-width="2" />

<text x="185" y="75" text-anchor="middle" fill="#000">PBS</text>

<rect x="200" y="60" width="380" height="20" fill="`#eeeeee`" stroke="#555" stroke-width="2" />

<text x="390" y="75" text-anchor="middle" fill="#000">gag - pol - env</text>

<rect x="580" y="60" width="30" height="20" fill="`#c8f0c8`" stroke="`#2e7d32`" stroke-width="2" />

<text x="595" y="75" text-anchor="middle" fill="#000">PPT</text>

<rect x="610" y="60" width="80" height="20" fill="`#e6b9e6`" stroke="`#7b3f7b`" stroke-width="2" />

<text x="650" y="75" text-anchor="middle" fill="#000">U3</text>

<rect x="690" y="60" width="40" height="20" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<text x="710" y="75" text-anchor="middle" fill="#000">R</text>

<text x="20" y="118" fill="currentColor" font-weight="bold">1. tRNA primer anneals at PBS; synthesis of minus-strand strong-stop DNA</text>

<rect x="170" y="126" width="30" height="14" fill="#e55" stroke="#900" stroke-width="2" />

<line x1="170" y1="148" x2="60" y2="148" stroke="`#1f4e8c`" stroke-width="4" marker-end="url(#arrRT)" />

<text x="60" y="168" fill="currentColor">−sssDNA (copies U5 and R)</text>

<text x="20" y="206" fill="currentColor" font-weight="bold">2–3. RNase H removes RNA; first strand transfer to 3′ R</text>

<path d="M60,222 C60,262 710,262 710,230" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrRT)" />

<text x="385" y="280" text-anchor="middle" fill="currentColor">−sssDNA anneals via R:R complementarity</text>

<text x="20" y="318" fill="currentColor" font-weight="bold">4. Minus-strand elongation; RNase H degrades RNA except the PPT</text>

<line x1="710" y1="338" x2="185" y2="338" stroke="`#1f4e8c`" stroke-width="4" marker-end="url(#arrRT)" />

<text x="450" y="358" text-anchor="middle" fill="currentColor">minus-strand DNA (full length)</text>

<text x="20" y="396" fill="currentColor" font-weight="bold">5–6. PPT primes plus-strand strong-stop DNA</text>

<rect x="580" y="406" width="30" height="14" fill="`#c8f0c8`" stroke="`#2e7d32`" stroke-width="2" />

<line x1="610" y1="428" x2="740" y2="428" stroke="`#b8860b`" stroke-width="4" marker-end="url(#arrRT)" />

<text x="610" y="448" fill="currentColor">+sssDNA (U3, R, U5, tRNA region)</text>

<text x="20" y="486" fill="currentColor" font-weight="bold">7–8. Primers removed; second strand transfer at PBS</text>

<path d="M740,502 C740,542 200,542 190,512" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrRT)" />

<text x="470" y="560" text-anchor="middle" fill="currentColor">+sssDNA PBS anneals to complementary PBS on minus strand</text>

<text x="20" y="596" fill="currentColor" font-weight="bold">9. Completion: linear dsDNA with LTRs (U3-R-U5) at both ends</text>

<rect x="60" y="604" width="200" height="14" fill="`#e6b9e6`" stroke="`#7b3f7b`" stroke-width="2" />

<text x="160" y="615" text-anchor="middle" fill="#000">5′ LTR</text>

<rect x="260" y="604" width="300" height="14" fill="`#eeeeee`" stroke="#555" stroke-width="2" />

<text x="410" y="615" text-anchor="middle" fill="#000">gag - pol - env</text>

<rect x="560" y="604" width="200" height="14" fill="`#e6b9e6`" stroke="`#7b3f7b`" stroke-width="2" />

<text x="660" y="615" text-anchor="middle" fill="#000">3′ LTR</text>

</svg>

```mermaid
flowchart TD
    A["Genomic RNA with 5′ R-U5-PBS ... PPT-U3-R 3′"] --> B["tRNA primer anneals at PBS"]
    B --> C["RT synthesizes minus-strand strong-stop DNA (R, U5)"]
    C --> D["RNase H degrades RNA in the RNA:DNA hybrid"]
    D --> E["First strand transfer: −sssDNA anneals to 3′ R"]
    E --> F["Minus-strand elongation along the genome"]
    F --> G["RNase H degrades RNA template except PPT"]
    G --> H["PPT primes plus-strand synthesis"]
    H --> I["Plus-strand strong-stop DNA (U3, R, U5, tRNA-copy)"]
    I --> J["RNase H removes tRNA and PPT primers"]
    J --> K["Second strand transfer: PBS:PBS annealing"]
    K --> L["Strand extension and displacement"]
    L --> M["Linear dsDNA with full LTRs at both ends"]
    M --> N["Preintegration complex: nuclear import and integration"]
```

#### Template Switching, Recombination, and Genetic Variability

Template switching occurs not only at the two obligatory strand transfers but also at other positions, which accounts for **recombination** between the two co-packaged RNA genomes in heterozygous virions. In HIV-1, recombination is frequent, with estimates of several to many template switches per genome per replication cycle (values vary by study and by virus system) [Unverified for any single number].

**Mutation rate.** HIV-1 RT has a mutation rate on the order of $10^{-5}$ to $10^{-4}$ per base per cycle in cell-based assays, with substitutions as well as insertions and deletions. For a genome of length $L \approx 9{,}700$ nucleotides, the expected number of new mutations per replication cycle is:

$$\lambda = \mu L$$

where $\mu$ is the per-site mutation rate. For $\mu = 3\times10^{-5}$ and $L = 9{,}700$, $\lambda \approx 0.29$, meaning that a substantial share of progeny genomes carry at least one new mutation. The fraction with no new mutation under a Poisson model is $e^{-\lambda}$.

Together with high replication rates and recombination, this variability drives rapid evolution of drug resistance and immune escape. Rates differ among estimates and depend on the assay.

### Other Reverse Transcription Mechanisms

#### Target-Primed Reverse Transcription (TPRT)

Non-LTR retrotransposons and group II introns do not use a tRNA primer. Instead, the RT uses the 3′-OH of a nicked genomic DNA strand as a primer.

**LINE-1 (human):**

1. The L1 mRNA is translated in the cytoplasm to produce ORF1p (an RNA-binding protein with nucleic acid chaperone activity) and ORF2p (EN and RT activities). These proteins bind their own mRNA (**cis preference**) to form an RNP.
2. The RNP enters the nucleus. The ORF2p endonuclease nicks genomic DNA, usually at a degenerate consensus such as 5′-TTTT/A-3′, which exposes a 3′-OH on the T-rich strand.
3. The T-rich DNA strand anneals with the poly(A) tail of the L1 RNA, and ORF2p RT uses the 3′-OH to prime cDNA synthesis on the RNA.
4. Second-strand cleavage and synthesis, and resolution by host repair, complete integration. Many insertions are 5′-truncated, which accounts for the large number of short L1 fragments in the genome.

L1 activity underlies the generation of **Alu** (SINE) insertions and processed pseudogenes in trans, and L1 retrotransposition can cause disease-causing insertions in germline and somatic cells.

**Group II intron retrohoming:** The intron RNP reverse splices into the top strand of the target DNA, the IEP cleaves the bottom strand, and the bottom strand primes reverse transcription of the integrated intron RNA.

#### Hepadnavirus Reverse Transcription (HBV)

HBV replicates through an RNA intermediate, but with **different priming** and a different genome form.

1. The polymerase (P protein) binds the **epsilon (ε) stem-loop** at the 5′ end of the pregenomic RNA (pgRNA), and the packaging of pgRNA and P into nucleocapsids is coupled to this binding.
2. A **tyrosine residue in the terminal protein (TP) domain** of P is used for protein priming, with the TP hydroxyl serving as a nucleophile that attaches the first nucleotide. A short primer is synthesized using the ε bulge as template, and then transferred to the 3′ copy of the direct repeat DR1.
3. Minus-strand DNA is synthesized, and RNase H degrades the pgRNA, leaving a capped 5′ RNA oligo that includes DR1.
4. The RNA oligo is translocated to DR2 to prime plus-strand synthesis, which is followed by circularization and partial extension, giving **relaxed circular DNA (rcDNA)**.

In the nucleus, rcDNA is converted to covalently closed circular DNA (**cccDNA**) by host repair factors. cccDNA is a stable episomal template for transcription and is the main barrier to curing chronic hepatitis B [Inference regarding the relative importance of all mechanisms of persistence].

#### Telomerase

Telomerase uses an internal RNA template to add telomeric repeats to chromosome ends, countering shortening caused by incomplete end replication.

- **Components:** The catalytic protein **TERT**, the RNA component **TER (TERC in humans, with an 11-nt template region copying part of the repeat)**, and accessory proteins (dyskerin and associated proteins for human RNA stability, TCAB1 for localization, and others).
- **Cycle:** The template region pairs with the 3′ single-stranded telomeric overhang, TERT adds nucleotides up to the template boundary, the product translocates (repositioning the template), and the cycle repeats, so that telomerase is a **repeat-addition processive** enzyme.
- **Regulation:** Telomerase is active in germline, stem cells, and most cancers (roughly 85–90% of tumors reactivate TERT expression, for example by *TERT* promoter mutations), and is limited in most somatic cells. A minority of cancers maintain telomeres by a recombination-based pathway called ALT.
- **Disease:** Mutations in *TERT*, *TERC*, and related factors cause **dyskeratosis congenita**, some forms of pulmonary fibrosis, and bone marrow failure syndromes.

#### Retrons and Diversity-Generating Retroelements

**Retrons** are bacterial elements that encode an RT and a noncoding RNA. The RT uses a 2′-OH group of an internal guanosine in the RNA as a primer, producing a branched RNA–DNA hybrid called msDNA. Many retrons serve anti-phage defense functions and have been adapted for genome-editing applications as sources of single-stranded DNA in cells.

**Diversity-generating retroelements (DGRs)**, found in bacteria and phages, use an RT with an error-prone, adenine-specific mechanism to mutagenize a defined variable region. In the *Bordetella* phage BPP-1, this process diversifies a tail-fiber gene to alter receptor specificity.

### Inhibitors of Reverse Transcriptase

| Class | Mechanism | Examples | Notes |
| --- | --- | --- | --- |
| **NRTIs/NtRTIs** (nucleoside/nucleotide RT inhibitors) | Analogs lacking a 3′-OH. After intracellular phosphorylation to the triphosphate, they are incorporated into DNA and cause **chain termination** | Zidovudine (AZT), lamivudine (3TC), emtricitabine (FTC), abacavir, tenofovir (as TDF or TAF) | Competitive with natural dNTP. Tenofovir and lamivudine/emtricitabine are also active against HBV |
| **NNRTIs** (non-nucleoside RT inhibitors) | Bind a hydrophobic **allosteric pocket** near the polymerase active site in HIV-1 RT, causing conformational changes that impair catalysis | Efavirenz, nevirapine, rilpivirine, doravirine, etravirine | Specific to HIV-1 RT, with no activity against HIV-2 RT in general |
| **NCRTIs** (nucleotide-competing RT inhibitors) | Bind in a way that competes with the incoming dNTP | Experimental (for example, indolopyridones) | Investigational |
| **RNase H inhibitors** | Chelate the active-site metals | Experimental | No approved drug [Inference regarding the barriers to development] |
| **Capsid inhibitors** (related) | Interfere with capsid integrity and reverse transcription complex function | Lenacapavir | Act on capsid rather than RT directly |

**Resistance mechanisms.** Resistance arises through mutations that either **reduce incorporation** of the analog (for example, M184V for lamivudine/emtricitabine, K65R for tenofovir) or promote **excision** of the incorporated analog by pyrophosphorolysis (thymidine analog mutations, TAMs, for AZT). NNRTI resistance is mediated by mutations in the binding pocket (such as K103N and Y181C). The relationship between mutations and drug susceptibility depends on the genetic background and is assessed by genotyping.

**Combination antiretroviral therapy (cART)** typically combines drugs from different classes to suppress replication and prevent the emergence of resistance. A widely used backbone consists of two NRTIs combined with an integrase inhibitor, though specific regimens vary by guideline and patient.

### Reverse Transcription in the Laboratory

#### Principle of cDNA Synthesis

A typical first-strand cDNA synthesis reaction contains RNA template, a **primer**, RT, dNTPs, buffer with Mg²⁺ (or Mn²⁺ in some cases), an RNase inhibitor, and a reducing agent (DTT).

| Primer | Annealing target | Advantages | Limitations |
| --- | --- | --- | --- |
| **Oligo(dT)** (often 18–20 nt, sometimes anchored as oligo(dT)VN) | poly(A) tail of mRNA | Specific for polyadenylated mRNA, gives full-length bias toward 3′ ends | Misses non-polyadenylated RNA; 3′ bias with degraded RNA |
| **Random hexamers or nonamers** | Many positions across all RNA | Covers rRNA, tRNA, non-polyadenylated RNA, degraded RNA; even coverage | Priming from rRNA can dominate unless depleted; fragments are shorter |
| **Gene-specific primer** | Defined sequence | Highest specificity and sensitivity for a target | Applicable to one or few targets only |
| **Template-switching oligo (TSO)** | Non-templated C tail added by RT at the cDNA 5′ end | Captures the 5′ end of the transcript, used in SMART and single-cell protocols | Strand-invasion artifacts are possible |

#### Choosing and Using an RT

| Property | Considerations |
| --- | --- |
| **Processivity** | Higher processivity yields longer products from difficult templates |
| **Thermostability** | Higher reaction temperatures (for example, 50–55 °C) reduce RNA secondary structure effects |
| **RNase H activity** | RNase H–minus enzymes (such as engineered MLV RT variants) improve yield of long cDNA |
| **Fidelity** | RTs lack proofreading, so fidelity depends on the enzyme and conditions |
| **Template-switching efficiency** | Important for 5′ end capture and for adapter ligation–free libraries |

#### RT-PCR and RT-qPCR

- **One-step RT-PCR:** RT and PCR in a single tube, with a gene-specific reverse primer. Convenient and reduces contamination risk, but is less flexible.
- **Two-step RT-PCR:** cDNA is made first, and aliquots are used for multiple PCRs, allowing many targets from one cDNA.
- **RT-qPCR:** Quantitative real-time detection of cDNA. Relative quantification typically uses the $2^{-\Delta\Delta C_t}$ method:

$$\text{Fold change} = 2^{-\Delta\Delta C_t}, \qquad \Delta\Delta C_t = (C_{t,\text{target}} - C_{t,\text{ref}})_{\text{treated}} - (C_{t,\text{target}} - C_{t,\text{ref}})_{\text{control}}$$

This formula assumes near 100% amplification efficiency for both target and reference assays (a doubling per cycle), and it should be validated experimentally. Reference gene stability must also be verified in the conditions studied.

- **Controls:** No-RT controls (to detect genomic DNA contamination), no-template controls, and spike-in RNA standards. Primers that span exon–exon junctions or flank an intron reduce amplification from genomic DNA.

#### RNA-seq and Related Methods

Reverse transcription is the key step in converting RNA to a sequencable library. Variants include:

- **Stranded libraries** (dUTP second-strand marking or adapter ligation to preserve strand information).
- **SMART-seq (template-switching)** for full-length coverage and single-cell RNA-seq.
- **Droplet-based single-cell methods** (for example, using barcoded oligo(dT) primers with unique molecular identifiers, UMIs, to count molecules and correct amplification bias).
- **TGIRT-seq**, which uses a thermostable group II intron RT with efficient template switching to capture structured RNAs such as tRNAs.
- **Direct RNA sequencing** by nanopore avoids reverse transcription, which removes RT-related biases.
- **Reverse transcription–based modification mapping:** RT stops or misincorporates at certain modified bases (such as m1A or inosine, or after SHAPE and DMS chemical probing), allowing structure and modification mapping by sequence readout.

**Sources of RT-related artifacts:** Template switching between different RNAs (which creates chimeras), mispriming, internal priming at A-rich stretches, RNA secondary structure causing premature termination, and carryover of inhibitors such as salts or ethanol.

**Example**

The following script simulates the length distribution of cDNA produced from a collection of mRNAs by oligo(dT) priming with premature termination, and calculates mutation load from an RT error rate. All parameters are hypothetical and illustrative.

```python
import numpy as np

rng = np.random.default_rng(42)

# Hypothetical parameters
n_molecules = 10_000
mrna_length = 3_000          # nt, from the 3' end (oligo(dT) priming)
p_stop_per_nt = 4e-4         # probability RT dissociates at each nucleotide
error_rate = 5e-5            # per-nucleotide misincorporation rate

# Length of cDNA synthesized before dissociation (geometric distribution)
raw = rng.geometric(p_stop_per_nt, size=n_molecules)
lengths = np.minimum(raw, mrna_length)

full_length_fraction = np.mean(lengths == mrna_length)
expected_full_length = (1 - p_stop_per_nt) ** (mrna_length - 1)

# Errors per cDNA molecule (Poisson with mean = error_rate * length)
errors = rng.poisson(error_rate * lengths)

print(f"Mean cDNA length            : {lengths.mean():.0f} nt")
print(f"Median cDNA length          : {np.median(lengths):.0f} nt")
print(f"Full-length fraction (sim.) : {full_length_fraction:.3f}")
print(f"Full-length fraction (theory): {expected_full_length:.3f}")
print(f"Mean errors per molecule    : {errors.mean():.3f}")
print(f"Molecules with >=1 error    : {np.mean(errors >= 1):.3f}")
```

**Output**

The values vary slightly between runs because of random sampling (a fixed seed makes the run reproducible on the same library versions). A representative result has this form:



```
Mean cDNA length            : ~1,9xx nt
Median cDNA length          : ~1,7xx nt
Full-length fraction (sim.) : ~0.30x
Full-length fraction (theory): 0.301
Mean errors per molecule    : ~0.09x
Molecules with >=1 error    : ~0.09x
```

The digits shown as `x` are placeholders because exact simulated values depend on the random number generator implementation. The theoretical full-length fraction equals $(1-p)^{L-1}$ with $p = 4\times10^{-4}$ and $L = 3000$, which is about 0.30. The example illustrates why oligo(dT)-primed cDNA is biased toward 3′ ends for long transcripts, and why long targets benefit from more processive enzymes.

### Biological and Evolutionary Significance

- **Retroelements and genome structure:** Retrotransposons make up a large part of many genomes. In humans, LINE-1 elements account for about 17% of the genome and Alu elements about 10%, and endogenous retroviruses (ERVs) about 8% (approximate; varies by annotation). Most are inactive remnants.
- **Processed pseudogenes:** Reverse transcription of cellular mRNAs by L1 machinery and insertion at new sites generates intron-less pseudogene copies.
- **Co-option (domestication):** Some retroviral genes have been co-opted for host functions. Syncytin genes (from ERV *env*) contribute to placenta formation, and *Arc* (from a Ty3/gypsy *gag*) is involved in neuronal intercellular signaling.
- **RNA world connection:** The existence of RT supports models in which RNA genomes could be converted to DNA, which is a more stable genetic material [Inference].
- **Relationship to other polymerases:** RTs share the palm-domain fold with RNA-dependent RNA polymerases and other polymerases, implying common ancestry [Inference]. Telomerase TERT and non-LTR retrotransposon RTs are believed to share lineage with group II intron RTs [Inference].
- **Medical relevance:** Retroviruses cause AIDS (HIV-1/2), adult T-cell leukemia (HTLV-1) and, in animals, many cancers. Retroviral vectors (for example, gammaretroviral and lentiviral) are used in gene therapy and research.

### Common Misconceptions and Caveats

**Key Points**

- **Reverse transcription does not violate the central dogma.** Crick's formulation prohibits transfer from protein to nucleic acid or protein to protein, whereas information flow from RNA to DNA is permitted.
- **RT is not a proofreading enzyme.** Its error rate is relatively high, but error rates differ greatly by enzyme, template sequence context and reaction conditions, so values should be treated as approximate.
- **Most RT-PCR artifacts arise from the method, not the enzyme alone.** RNA quality, priming, and genomic DNA contamination can have larger effects than polymerase choice.
- **"cDNA" is not an exact replica of the transcript's full length** in typical protocols. Premature termination and priming biases produce incomplete products.
- **Not all reverse transcription occurs in the nucleus.** Retroviral reverse transcription occurs mostly in the cytoplasm (with ongoing debate about the location of completion for HIV-1, where evidence supports uncoating and completion within or near the nucleus) [Inference regarding the exact site].
- **Telomerase is a reverse transcriptase but is not a retroviral enzyme,** and it works with an integral RNA template rather than an exogenous RNA.
- **Numbers vary.** Genome fractions, mutation and recombination rates, and kinetic parameters depend on organism, assay and annotation.

### Conclusion

Reverse transcription is the RNA-templated synthesis of DNA by reverse transcriptase, an enzyme family found in retroviruses, retrotransposons, hepadnaviruses, group II introns, telomerase, retrons and diversity-generating retroelements. The retroviral pathway proceeds through a tRNA-primed minus-strand strong-stop DNA, two obligatory strand transfers, PPT-primed plus-strand synthesis, and RNase H-mediated template removal, producing an LTR-flanked double-stranded DNA for integration. Other systems use target-primed, protein-primed, or telomere-primed mechanisms. The error-prone, recombinogenic nature of RT drives viral evolution and drug resistance, makes RT a principal antiviral target, and underlies essential laboratory methods such as RT-qPCR and RNA-seq.

**Related Topics**

- HIV-1 life cycle, integration and latency
- Retroviral integrase and the preintegration complex
- LINE-1 retrotransposition and genome evolution
- Endogenous retroviruses and domesticated retroelement genes
- Telomere biology, telomerase regulation and cancer
- Hepatitis B virus cccDNA and antiviral strategies
- Antiretroviral drug resistance and genotyping
- RT-qPCR experimental design and normalization
- Single-cell RNA-seq library chemistry and UMIs
- RNA structure and modification probing by reverse transcription
- Retrons and bacterial anti-phage defense systems
- Retroviral vectors and gene therapy delivery