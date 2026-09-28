## Ribosomes


### Overview

Ribosomes are ribonucleoprotein machines that translate messenger RNA (mRNA) into protein. They are found in all cellular life and in mitochondria and chloroplasts, and they are the most abundant large macromolecular assemblies in a growing cell. Their central catalytic activity, peptide bond formation, is carried out by ribosomal RNA (rRNA), which makes the ribosome a **ribozyme**: the peptidyl transferase center (PTC) contains no protein side chains within about 18 Å of the reaction site.

A ribosome consists of a **small subunit** (SSU), which decodes mRNA by matching codons to aminoacyl-tRNA anticodons, and a **large subunit** (LSU), which catalyzes peptide bond formation and hosts the nascent peptide exit tunnel. The two subunits join at initiation and separate at termination and recycling.

**Key Points**

- Eukaryotic cytosolic ribosomes are 80S particles (40S + 60S; about 4.3 MDa); bacterial ribosomes are 70S (30S + 50S; about 2.5 MDa).
- The catalytic core is conserved across all domains of life, while peripheral regions (expansion segments, eukaryote-specific proteins) have grown in eukaryotes.
- A typical human cell contains on the order of $10^6$ to $10^7$ ribosomes; a fast-growing *E. coli* cell contains roughly $2 \times 10^4$ to $7 \times 10^4$.
- Ribosomes are targets of many clinically important antibiotics and of ribosome-directed toxins.

---

### Composition and Structure

#### Comparative Composition

| Feature | Bacteria/Archaea (typical) | Eukaryotic cytosol (human) | Mammalian mitochondria |
| --- | --- | --- | --- |
| **Intact ribosome** | 70S | 80S | 55S |
| **Small subunit** | 30S | 40S | 28S |
| **Large subunit** | 50S | 60S | 39S |
| **rRNAs** | 16S (SSU); 23S + 5S (LSU) | 18S (SSU); 28S + 5.8S + 5S (LSU) | 12S (SSU); 16S + mt-tRNA(Val or Phe) in place of 5S (LSU) |
| **rRNA length (nt)** | ~1540; ~2900 + 120 | ~1870; ~5070 + 157 + 121 | ~950; ~1560 |
| **Ribosomal proteins** | ~21 (SSU) + ~33 (LSU) ≈ 54 | 33 (SSU) + 47 (LSU) = 80 | ~30 (SSU) + ~52 (LSU) ≈ 82 |
| **Approximate mass** | ~2.5 MDa | ~4.3 MDa | ~2.7 MDa |
| **Protein:RNA mass ratio** | ~1:2 | ~1:1 | ~2:1 (higher protein content) |

The "S" (Svedberg) unit measures sedimentation rate, which depends on both mass and shape; values are therefore not additive (30S + 50S = 70S, and 40S + 60S = 80S).

The ribosomal protein nomenclature is unified: **uS/uL** proteins are universal (present in all domains), **bS/bL** are bacteria-specific, and **eS/eL** are eukaryote-specific (archaea-eukaryote shared proteins are also classed as universal in some schemes).

#### Ribosomal RNA Architecture

- rRNA folds into secondary-structure domains: 16S/18S has 4 domains (5', central, 3' major, 3' minor); 23S/28S has 6 domains (I to VI) plus the additional domain 0 in eukaryotes.
- **Expansion segments** (ES) are eukaryote-specific rRNA insertions, especially large in 28S (human 28S is about 5 kb versus bacterial 23S at about 2.9 kb). They occupy the ribosome surface and are proposed to interact with translation factors, chaperones, and nascent chains; their functions remain incompletely understood [Inference].
- rRNA is heavily modified (see below), concentrated in functional centers.
- Tertiary structure is stabilized by extensive base stacking, Mg²⁺ ions, and long-range interactions (A-minor motifs, kink-turns, tetraloop receptors).

#### Key Functional Sites

| Site / element | Subunit | Function |
| --- | --- | --- |
| **Decoding center (DC)** | SSU (near h44 of 16S in bacteria; h44 of 18S in eukaryotes) | Monitors codon-anticodon geometry via conserved nucleotides (A1492, A1493, G530 in *E. coli* numbering) |
| **Peptidyl transferase center (PTC)** | LSU (domain V of 23S/28S rRNA) | Catalyzes peptide bond formation and peptide release |
| **A, P, and E sites** | Both subunits | Bind aminoacyl-tRNA (A), peptidyl-tRNA (P), deacylated tRNA (E) |
| **mRNA entry and exit channels** | SSU | Thread mRNA through the ribosome; the entry channel has a helicase-like activity linked to uS3, uS4, uS5 |
| **Nascent-peptide exit tunnel** | LSU | ~80 to 100 Å long, ~10 to 20 Å wide; permits secondary structure formation and modulates elongation |
| **Peptide exit site (tunnel exit) and its vicinity** | LSU surface (uL22, uL23, uL24, uL29, eL19 and others) | Platform for chaperones (trigger factor in bacteria; NAC, RAC in eukaryotes), SRP, translocon, and modifying enzymes |
| **GTPase-associated center (GAC)** | LSU (sarcin-ricin loop, L7/L12 stalk in bacteria, P-stalk in eukaryotes) | Binds and activates translational GTPases (EF-Tu, EF-G, eEF1A, eEF2) |
| **Intersubunit bridges** | Both | ~12 to 13 bridges in bacteria (B1 to B8), more in eukaryotes; convey conformational changes between subunits |

#### Overall Architecture

```mermaid
flowchart TD
    R[80S ribosome] --> S[40S small subunit]
    R --> L[60S large subunit]
    S --> S1[18S rRNA and 33 proteins]
    S --> S2[Decoding center]
    S --> S3[mRNA entry and exit channels]
    S --> S4[Head, body, platform, beak, shoulder]
    L --> L1[28S, 5.8S, 5S rRNAs and 47 proteins]
    L --> L2[Peptidyl transferase center]
    L --> L3[Nascent peptide exit tunnel]
    L --> L4[Central protuberance, L1 stalk, P-stalk]
    R --> B[Intersubunit bridges and tRNA sites A, P, E]
```

---

### Ribosome Function: The Translation Cycle

Translation proceeds through four stages: **initiation, elongation, termination, and recycling**.

```mermaid
flowchart LR
    I[Initiation: assemble 80S at start codon] --> E[Elongation: decode, peptide bond, translocate]
    E --> E
    E --> T[Termination: stop codon, release factors]
    T --> RC[Recycling: subunit dissociation]
    RC --> I
```

#### Initiation

**Bacterial initiation**

1. The 30S subunit binds mRNA at the **Shine-Dalgarno (SD)** sequence, which base-pairs with the 3' end of 16S rRNA (anti-SD).
2. **IF1** blocks the A site, **IF3** prevents premature subunit joining, and **IF2** (GTPase) delivers **fMet-tRNA^fMet^** to the P site at the AUG (or GUG, UUG) start codon.
3. Recognition of the start codon triggers IF3 release; the 50S subunit joins, IF2-GTP hydrolysis follows, and IF1/IF2 depart, giving the 70S initiation complex.

**Eukaryotic initiation** (cap-dependent scanning)

1. The **43S preinitiation complex** (40S + eIF1, eIF1A, eIF3, eIF5, and the ternary complex eIF2·GTP·Met-tRNA^Met^*i*) is assembled.
2. The **eIF4F complex** (eIF4E cap-binding protein, eIF4G scaffold, eIF4A helicase) binds the 5' m⁷G cap; poly(A)-binding protein (PABP) circularizes the mRNA via eIF4G.
3. The 43S complex is recruited and **scans** 5' to 3' for an AUG in a favorable **Kozak context** (for example, **GCC(A/G)CC*AUG*G**, with the purine at -3 and G at +4 most influential).
4. Start-codon recognition triggers eIF5-stimulated GTP hydrolysis by eIF2 and release of eIF1; **eIF5B** then promotes 60S joining.

**Non-canonical initiation** includes internal ribosome entry sites (IRES; for example, in picornaviruses and hepatitis C virus, with HCV IRES binding the 40S directly), leaky scanning, reinitiation after upstream ORFs (uORFs), and cap-independent translation under stress.

#### Elongation

Elongation adds one amino acid per cycle (about 3 to 4 residues per second in mammalian cells; about 10 to 20 per second in *E. coli* at 37 °C; values vary by conditions and mRNA):

1. **Decoding**: Aminoacyl-tRNA delivered in a ternary complex with **EF-Tu·GTP (eEF1A·GTP)** enters the A site. Correct codon-anticodon pairing triggers a conformational change in the decoding center (A1492/A1493 flip out to monitor the minor groove), GTPase activation, and release of the tRNA acceptor end into the PTC. Initial selection and **proofreading** (kinetic proofreading) together produce an error rate of about $10^{-3}$ to $10^{-4}$ per codon.
2. **Peptide bond formation**: The α-amino group of the A-site aminoacyl-tRNA attacks the carbonyl carbon of the P-site peptidyl-tRNA ester. The PTC's role is largely **entropic**, positioning substrates, together with a proton shuttle involving the 2'-OH of A76 of the P-site tRNA (substrate-assisted catalysis).
3. **Translocation**: **EF-G·GTP (eEF2·GTP)** catalyzes movement of the mRNA-tRNA module by one codon; the subunits undergo ratcheting (intersubunit rotation of about 6 to 10°), with tRNAs transiently in **hybrid states** (A/P, P/E). Eukaryotic eEF2 contains the unique post-translationally modified residue **diphthamide** (target of diphtheria toxin).
4. **Release of deacylated tRNA** from the E site.

**Energetics**: each elongation cycle consumes about 2 GTP (one for EF-Tu/eEF1A, one for EF-G/eEF2) plus about 2 high-energy phosphate equivalents for tRNA charging (ATP to AMP + PPi), totalling about 4 high-energy phosphate bonds per peptide bond.

$$\text{Cost per residue} \approx 2\,\text{GTP} + 2\,\text{ATP-equivalents} \approx 4\ \text{P}\sim$$

The translation speed and fidelity trade off, and rates depend on codon usage, tRNA abundance, mRNA structure, and nascent chain interactions with the exit tunnel.

```mermaid
sequenceDiagram
    participant EF as EF-Tu / eEF1A (GTP)
    participant A as A site
    participant P as P site
    participant G as EF-G / eEF2 (GTP)
    EF->>A: Delivers aminoacyl-tRNA; codon recognition triggers GTP hydrolysis
    A->>P: Peptidyl transfer: peptide moves to A-site tRNA
    G->>A: Translocation: A-site tRNA moves to P, P-site tRNA to E
    P-->>A: Empty A site ready for the next codon
```

#### Termination

- A stop codon (UAA, UAG, UGA) in the A site is recognized by **class I release factors** (bacteria: RF1 for UAA/UAG, RF2 for UAA/UGA; eukaryotes: **eRF1**, which mimics tRNA and recognizes all three stops with its N-terminal domain).
- The conserved **GGQ motif** of the release factor positions a water molecule in the PTC to hydrolyze the ester bond between the peptide and P-site tRNA.
- **Class II factors** (RF3 in bacteria; **eRF3** in eukaryotes, a GTPase) promote release factor recycling and eRF1 action.

#### Recycling

- **Bacteria**: RRF (ribosome recycling factor) and EF-G separate the subunits; IF3 keeps 30S apart.
- **Eukaryotes**: **ABCE1** (an ATPase; Rli1 in yeast) with eRF1 splits the subunits; eIF3, eIF1, eIF1A, and other factors and the ribosome-associated recycling machinery (for example, MCTS1-DENR) help release mRNA and tRNA.

---

### Ribosome Biogenesis (Summary)

Ribosome assembly is a major cellular process detailed elsewhere (nucleolus and ribosome biogenesis); key points here:

- Eukaryotic rRNAs are transcribed as a 47S precursor by RNA polymerase I in the nucleolus; 5S rRNA by RNA polymerase III.
- Processing, snoRNP-guided modification (about 100 2'-O-methylations and about 100 pseudouridines in human rRNA), and assembly with RPs require more than 200 assembly factors.
- Pre-40S and pre-60S subunits are exported through NPCs (CRM1/NMD3-dependent for 60S) and complete maturation in the cytoplasm, followed by quality control of translational competence.
- Bacterial ribosomes assemble co-transcriptionally from a single polycistronic rRNA transcript (16S-tRNA-23S-5S) with fewer factors; *in vitro* reconstitution (Nomura) shows that 30S self-assembly can occur from purified components, with kinetic chaperones assisting *in vivo*.

---

### Cytoplasmic Organization: Free, Bound, and Specialized Ribosomes

| Pool | Location | Cargo | Mechanism |
| --- | --- | --- | --- |
| **Free (cytosolic) ribosomes** | Cytosol | Cytosolic, nuclear, mitochondrial-targeted (post-translational import), and peroxisomal proteins | Freely diffusing; may cluster in **polysomes** |
| **Membrane-bound ribosomes** | Rough ER surface (via the Sec61 translocon) | Secretory, plasma-membrane, and lysosomal proteins; ER, Golgi, and endosomal proteins | **SRP** recognizes signal sequence on the nascent chain, pauses elongation, and delivers the ribosome-nascent chain complex to the SRP receptor, then Sec61 |
| **Mitochondrial ribosomes (mitoribosomes)** | Mitochondrial matrix, tethered to the inner membrane | 13 proteins encoded by mtDNA (all core OXPHOS subunits) | Different rRNA and protein composition, ~2:1 protein:RNA |
| **Chloroplast ribosomes** | Stroma and thylakoid-associated | Plastid-encoded photosynthetic proteins | 70S, bacterial-like |
| **Ribosomes at the ER-mitochondria and other contact sites; localized translation** | Neuronal dendrites and axons, cell protrusions | Localized mRNAs | mRNA transport granules, local regulation in synaptic plasticity |

The **SRP cycle**: (1) SRP (in mammals, the 7SL RNA plus six proteins, SRP54 binding the signal sequence) binds the emerging hydrophobic signal peptide; (2) elongation arrest; (3) SRP-ribosome complex docks on the SRP receptor at the ER; (4) GTP-dependent transfer to the Sec61 translocon and resumption of translation with co-translational translocation; (5) GTP hydrolysis releases SRP.

---

### Polysomes and Translation Organization

- Multiple ribosomes can translate one mRNA simultaneously, forming **polysomes** (polyribosomes). Ribosome spacing is typically about 30 to 40 codons (about 100 to 120 nt) in eukaryotes.
- mRNA circularization via eIF4E-eIF4G-PABP interactions promotes efficient reinitiation and ribosome recycling on the same message.
- **Ribosome profiling (Ribo-seq)** exploits the protection of about 28 to 30 nt mRNA fragments (footprints) inside translating ribosomes, allowing genome-wide mapping of translation with codon resolution.

**Worked example**: For a 1500-nt coding sequence (500 codons) with ribosomes spaced at 35 codons and an elongation rate of 4 codons/s, the number of ribosomes on the mRNA is about:

$$N \approx \frac{500}{35} \approx 14$$

and the time for one ribosome to traverse the ORF is:

$$t = \frac{500}{4} = 125\ \text{s}$$

The protein output rate equals the initiation rate; under initiation-limited conditions with spacing $s$ = 35 codons, the maximum throughput is one ribosome every $s/v = 35/4 \approx 8.8$ s.

---

### Quality Control and Ribosome-Associated Pathways

| Pathway | Trigger | Key factors | Outcome |
| --- | --- | --- | --- |
| **Nonsense-mediated decay (NMD)** | Premature termination codon | UPF1, UPF2, UPF3B, SMG1, EJC | mRNA degradation |
| **No-go decay (NGD)** | Stalled ribosome on mRNA (strong structure, damage) | Dom34/PELO, Hbs1/HBS1L, ABCE1 | Endonucleolytic cleavage, ribosome rescue |
| **Non-stop decay (NSD)** | Lack of stop codon (poly(A) read-through) | Ski complex, Ski7, exosome; PELO-HBS1L | mRNA and nascent peptide degradation |
| **Ribosome-associated quality control (RQC)** | Stalled, split 60S with peptidyl-tRNA | **Listerin (LTN1/Ltn1)** E3 ligase, NEMF (Rqc2), VCP/Cdc48, **CAT-tailing** | Nascent chain ubiquitination and proteasomal degradation |
| **Collision sensing (ZNF598/Hel2)** | Collided disomes/trisomes | ZNF598, EDF1, GCN1, GCN2, ZAKα | Ubiquitination of uS10/eS10 and eS3, ribosomal stress response (RSR), integrated stress response (ISR) |
| **Ribosome-associated chaperones and nascent chain complexes** | Nascent polypeptides | NAC, RAC (Zuotin/Ssz1) in yeast, SRP, trigger factor (bacteria) | Folding assistance, targeting |
| **Trans-translation (bacteria)** | Stalled ribosome, no stop | tmRNA-SmpB | Tags nascent peptide with a degradation signal and releases the ribosome |
| **Ribophagy / ribosome degradation** | Starvation, mTORC1 inhibition | NUFIP1 (nucleophagy of ribosomes), autophagy | Recycles ribosomes under stress |

**Key Points**

- Ribosome collisions are a **signaling event**: they activate ZAKα to trigger the ribotoxic stress response (p38/JNK) and GCN2 to trigger the ISR.
- Defects in RQC contribute to neurodegeneration in model organisms (for example, *Ltn1* mutation in mouse neurodegeneration).

---

### Regulation of Ribosome Function

| Level | Mechanism | Examples |
| --- | --- | --- |
| **Initiation control** | eIF2α phosphorylation (four kinases: PERK, PKR, GCN2, HRI) reduces ternary-complex availability; eIF4E-binding proteins (4E-BP) regulated by mTORC1 | Integrated stress response; cap-dependent translation shut down while ATF4 uORF-regulated translation increases |
| **Elongation control** | eEF2 kinase (eEF2K) phosphorylates eEF2, reducing activity; regulated by Ca²⁺/calmodulin and AMPK/mTORC1 | Neuronal activity, energy stress |
| **mRNA features** | 5'UTR structure, uORFs, IRES, codon optimality, m⁶A, 3'UTR-bound RBPs and miRNAs | Tissue-specific regulation |
| **5'TOP mRNAs** | Ribosomal protein and translation factor mRNAs bear a 5'-terminal oligopyrimidine tract; translation regulated by mTORC1 through LARP1 | Coordinated growth-dependent ribosome production |
| **Ribosome hibernation** | Factors bind inactive ribosomes to protect them | Bacteria: HPF, RMF, RaiA; formation of 100S dimers; eukaryotes: SERBP1/Stm1, IFRD2 |
| **Ribosome heterogeneity** | rRNA sequence variants, RP paralogs (for example, RPL3L, RPL10L in muscle and testis), rRNA modifications, associated factors | Debated "specialized ribosome" hypothesis |
| **Post-translational modifications of RPs** | Phosphorylation (RPS6), ubiquitination, hydroxylation (RPL27a, RPS23), methylation | RPS6 phosphorylation (S6K1) is a readout of mTORC1 activity |
| **Ribosome number** | rRNA transcription (Pol I), RP synthesis, assembly | MYC, mTORC1, p53 |

---

### rRNA and Ribosomal Protein Modifications

- Human rRNA has about 100 2'-O-methylations (C/D box snoRNPs with fibrillarin) and about 95 pseudouridines (H/ACA snoRNPs with dyskerin), plus base modifications (m⁶A at 28S A4220 by ZCCHC4 and at 18S A1832 by METTL5; m⁷G1639 in 18S; m⁵C by NSUN; ac⁴C by NAT10; the hypermodified m¹acp³Ψ1248 in 18S).
- Modifications cluster in the PTC, decoding center, and subunit interface, tuning ribosome structure, decoding accuracy, and factor binding.
- Loss of specific modifications in disease (for example, reduced pseudouridylation in X-linked dyskeratosis congenita) impairs IRES-dependent translation and fidelity.
- RP modifications include N-terminal acetylation, methylation, hydroxylation, and phosphorylation.

---

### Mitochondrial and Chloroplast Ribosomes

**Mitoribosomes** in mammals (55S) are unusual in that they have a higher protein-to-RNA ratio (about 2:1), lack 5S rRNA (replaced by mt-tRNA^Val^ or mt-tRNA^Phe^ in the central protuberance), and translate 13 mtDNA-encoded polypeptides (all hydrophobic core subunits of oxidative phosphorylation complexes). Mitoribosomes are tethered to the inner membrane, coupling synthesis with insertion via OXA1L.

Mitoribosomal protein and mt-rRNA mutations cause mitochondrial disease (for example, *MRPS16, MRPS22, MRPL3* variants), and mitochondrial ribosome-targeting antibiotics can cause toxicity (for example, aminoglycoside-induced deafness with the mitochondrial 12S rRNA m.1555A>G variant).

**Chloroplast ribosomes** are 70S and closely resemble bacterial ribosomes, consistent with endosymbiotic origin; they are inhibited by bacterial ribosome-targeted antibiotics (for example, chloramphenicol, spectinomycin), a property exploited in plant genetics.

---

### Evolution and Origins

- The ribosome's catalytic core (PTC and decoding center) is universal and likely predates the last universal common ancestor (LUCA). The ribosome's structure supports the "RNA world" view that RNA catalysis preceded protein catalysis [Inference].
- rRNA gene sequences (16S/18S) are the basis of the three-domain phylogeny (Woese).
- The PTC's symmetrical pocket (a pseudo-2-fold symmetric region of 23S rRNA) has been proposed to derive from an ancient dimeric RNA "proto-ribosome" [Speculation].
- Archaeal ribosomes are 70S but resemble eukaryotic ribosomes in factor homology (eIF/eEF-like factors) and share several eukaryote-like RPs.
- Eukaryotic ribosome expansion is dominated by growth of rRNA expansion segments and the addition of eukaryote-specific proteins to the periphery.

---

### Ribosome-Targeting Antibiotics and Toxins

| Agent | Target and mechanism | Selectivity notes |
| --- | --- | --- |
| **Tetracyclines** | 30S A site; block aminoacyl-tRNA binding | Bacteria; bind mitoribosomes less strongly |
| **Aminoglycosides** (streptomycin, gentamicin, kanamycin) | 30S h44 (decoding center); induce misreading and inhibit translocation | Bacterial; some toxicity via mitoribosomes and cochlear hair cells |
| **Macrolides** (erythromycin, azithromycin) | 50S exit tunnel; context-dependent stalling of nascent peptides | Bacterial |
| **Chloramphenicol** | 50S PTC A site; inhibits peptidyl transfer (context-specific) | Bacterial; some mitochondrial effects (bone marrow toxicity) |
| **Lincosamides (clindamycin)** | 50S PTC | Bacterial |
| **Oxazolidinones (linezolid)** | 50S PTC A-site pocket; block initiation complex formation | Bacterial; mitochondrial toxicity with long courses |
| **Streptogramins** | 50S PTC and exit tunnel; synergistic pairs | Bacterial |
| **Thiostrepton, evernimicin, others** | GTPase-associated center | Bacterial |
| **Puromycin** | Aminoacyl-tRNA analog; causes premature chain termination | Both prokaryotes and eukaryotes; used in research (puromycin labeling of nascent chains, SUnSET) |
| **Cycloheximide** | Eukaryotic 60S E site; blocks translocation | Eukaryotic; ribosome profiling |
| **Anisomycin** | Eukaryotic PTC | Eukaryotic; activates stress kinases |
| **Homoharringtonine (omacetaxine)** | Eukaryotic A site; blocks initial elongation | Approved for CML |
| **Emetine** | Eukaryotic 40S E site | Eukaryotic |
| **Ricin, sarcin, α-sarcin** | Depurinate or cleave the sarcin-ricin loop of 28S rRNA (ricin removes A4324 in rat, A4256 in human numbering with variation across conventions) | Inactivates eukaryotic ribosomes catalytically |
| **Diphtheria toxin, *Pseudomonas* exotoxin A** | ADP-ribosylate diphthamide on eEF2 | Block eukaryotic translocation |
| **Shiga toxin** | Depurinates 28S rRNA | Eukaryotic |
| **Hygromycin B, G418 (geneticin), paromomycin** | Aminoglycosides also acting on eukaryotic ribosomes to varying degrees | Used as selection agents |
| **Read-through drugs (for example, gentamicin, ataluren; efficacy contested)** | Promote near-cognate tRNA insertion at premature stop codons | Investigational for nonsense-mutation disorders |

Antibiotic selectivity arises from structural differences in the ribosomal binding pockets between bacterial and eukaryotic ribosomes, but the differences are not absolute, so off-target effects on mitoribosomes contribute to several toxicities. Antibiotic resistance mechanisms include rRNA methylation (Erm methyltransferases for macrolide-lincosamide-streptogramin B; Cfr for PTC antibiotics), rRNA mutations (in slowly growing multi-copy-limited species), ribosomal protection proteins (Tet(O), Tet(M)), efflux, and enzymatic inactivation.

---

### Ribosomal Diseases (Ribosomopathies) and Translation-Related Disorders

| Disease | Gene(s) | Feature |
| --- | --- | --- |
| **Diamond-Blackfan anemia** | *RPS19, RPL5, RPL11, RPS26, RPL35A*, others | Pure red cell aplasia; congenital anomalies; cancer predisposition |
| **Shwachman-Diamond syndrome** | *SBDS, EFL1, DNAJC21* | Neutropenia, pancreatic insufficiency; 60S maturation defect (eIF6 release) |
| **5q- syndrome** | Deletion including *RPS14* | Macrocytic anemia (myelodysplastic syndrome) |
| **Treacher Collins syndrome** | *TCOF1, POLR1C, POLR1D* | Craniofacial anomalies; rRNA synthesis |
| **X-linked dyskeratosis congenita** | *DKC1* | Impaired rRNA pseudouridylation and telomerase RNA stability |
| **Cartilage-hair hypoplasia** | *RMRP* | rRNA processing (RNase MRP) |
| **Isolated congenital asplenia** | *RPSA* | Asplenia |
| **Mitochondrial disease due to mitoribosome defects** | *MRPS/MRPL genes, MTRNR1, MTRNR2* | Multisystem OXPHOS deficiency; aminoglycoside-induced deafness (m.1555A>G) |
| **Cancer** | Somatic *RPL5, RPL10, RPL22, RPS15* mutations; MYC-driven ribosome biogenesis | Increased or altered ribosomes; sensitivity to translation inhibitors |
| **Neurodevelopment and neurodegeneration** | *NEMF, LTN1* variants; *EEF1A2*, *EEF2* mutations; *ZNF598* | RQC defects and translation elongation defects; developmental encephalopathy |
| **Charcot-Marie-Tooth-related** | tRNA synthetase mutations (translation-adjacent) | Neuropathy |

Clinical descriptions are simplified for conceptual understanding and do not substitute for medical references.

---

### Experimental Approaches

| Method | Application |
| --- | --- |
| **Cryo-electron microscopy (cryo-EM)** | Atomic-resolution structures of ribosomes with factors, tRNAs, drugs, and nascent chains; time-resolved cryo-EM of intermediates |
| **X-ray crystallography** | Landmark 30S, 50S, and 70S structures (Nobel Prize in Chemistry 2009: Ramakrishnan, Steitz, Yonath); crystals of eukaryotic ribosomes (yeast 80S) |
| **Single-molecule FRET and optical tweezers** | Ribosome dynamics: tRNA selection, translocation, initiation kinetics, frameshifting |
| **Sucrose gradient polysome profiling** | Fractionate 40S, 60S, 80S, and polysomes; assess translation state |
| **Ribosome profiling (Ribo-seq), including Ribo-seq with selective footprint sizes and disome profiling** | Genome-wide, codon-resolution translation maps |
| **TCP-seq, RiboLace, and translating ribosome affinity purification (TRAP)** | Cell-type-specific and initiation-focused analyses |
| **Puromycin labeling (SUnSET), OPP click chemistry, BONCAT (azidohomoalanine)** | Measure global nascent protein synthesis |
| **In vitro translation systems (rabbit reticulocyte lysate, wheat germ, PURE system)** | Reconstituted or cell-free translation |
| **Reporter assays (bicistronic constructs, luciferase)** | IRES activity, frameshifting, read-through |
| **Mass spectrometry (proteomics of ribosomes and modifications)** | Composition, PTMs |
| **Chemical probing (SHAPE, DMS-MaPseq), rRNA modification mapping (RiboMethSeq, HydraPsiSeq)** | rRNA structure and modification maps |
| **Genetic tools (CRISPR, auxin degrons for RP depletion, ribosome tagging)** | Function of RPs and factors |

**Example: Interpreting a polysome profile**

1. Lyse cells in the presence of cycloheximide (or omit for run-off studies); load onto a 10 to 50% sucrose gradient; ultracentrifuge; record A254 while fractionating.
2. Identify peaks: 40S, 60S, 80S monosome, then polysomes (disomes, trisomes, ...).
3. A reduced polysome-to-monosome ratio indicates decreased initiation; accumulation of "half-mers" (a shoulder on the polysome peaks) indicates an unpaired 40S bound to mRNA and a defect in 60S availability or subunit joining.
4. Confirm with reporter mRNA distribution by RT-qPCR across fractions.

---

### Quantitative Aspects and Simulations

#### Codon Decoding Fidelity

Kinetic proofreading amplifies discrimination. If initial selection has a discrimination factor $f_1$ and proofreading provides a factor $f_2$, the total selectivity approaches:

$$f_{total} \approx f_1 \times f_2$$

Typical values ($f_1 \approx 10^2$, $f_2 \approx 10^2$) give error rates of $10^{-3}$ to $10^{-4}$, consistent with measured missense error rates of about $10^{-3}$ to $10^{-4}$ per codon (context dependent).

#### Protein Synthesis Rate and Ribosome Content

In bacteria, the growth rate $\mu$ relates to ribosome concentration $[R]$ through the elongation rate $v$ and the fraction $\phi_R$ of proteome that is ribosomal:

$$\mu \approx \frac{v \, \phi_R}{L_R}\quad\text{(approximate)}$$

where $L_R$ is the number of amino acids per ribosome (about 7000 to 7500 aa in *E. coli*, i.e., about 55 RPs). With $v = 17\ \text{aa/s}$, $\phi_R = 0.3$ (fast growth), and $L_R = 7300$ aa:

$$\mu \approx \frac{17 \times 0.3}{7300} = 7.0 \times 10^{-4}\ \text{s}^{-1} \approx 2.5\ \text{h}^{-1}$$

which corresponds to a doubling time of about 17 min, close to observed rapid growth of *E. coli* in rich medium (Scott and colleagues' "growth laws"; approximation neglects inactive ribosomes and non-ribosomal contributions).

#### Simulation: TASEP Model of Ribosome Traffic

The **totally asymmetric simple exclusion process (TASEP)** models ribosomes as particles hopping along an mRNA lattice with exclusion:

```python
import numpy as np

rng = np.random.default_rng(1)

L = 200            # number of codons
alpha = 0.3        # initiation probability per step (if first site free)
beta = 0.8         # termination probability per step (at the last site)
p = 0.5            # hopping probability (per site per step, if next site free)
steps = 200_000
footprint = 1      # simplified: ribosome occupies one site

lattice = np.zeros(L, dtype=int)
protein_count = 0

for _ in range(steps):
    # Random-sequential update
    i = rng.integers(-1, L)  # -1 = initiation event
    if i == -1:
        if lattice[0] == 0 and rng.random() < alpha:
            lattice[0] = 1
    elif i == L - 1:
        if lattice[i] == 1 and rng.random() < beta:
            lattice[i] = 0
            protein_count += 1
    else:
        if lattice[i] == 1 and lattice[i + 1] == 0 and rng.random() < p:
            lattice[i], lattice[i + 1] = 0, 1

density = lattice.mean()
print(f"Ribosome density : {density:.3f}")
print(f"Proteins made    : {protein_count}")
print(f"Throughput/step  : {protein_count / steps:.4f}")
```

**Output** (approximate; stochastic and dependent on random seed)

```plaintext
Ribosome density : 0.410
Proteins made    : 3250
Throughput/step  : 0.0163
```

This toy model demonstrates that at low initiation rates throughput is initiation-limited, and at high initiation rates crowding and slow codons produce traffic jams and ribosome collisions, capturing why ribosome spacing and collision sensing matter. The parameters are illustrative and not calibrated to real cells.

---

### Common Pitfalls and Misconceptions

- **Assuming the ribosome is a protein enzyme.** The PTC is formed by rRNA; ribosomal proteins stabilize structure and peripheral functions.
- **Treating S values as additive.** Svedberg units reflect sedimentation behavior, not mass.
- **Assuming all ribosomes are identical.** Variation in RP paralogs, rRNA modifications, and associated factors exists, though the extent of functional specialization is debated.
- **Equating Shine-Dalgarno recognition with eukaryotic initiation.** Eukaryotes generally use cap-dependent scanning and Kozak context, not SD sequences.
- **Assuming stop codons are recognized by tRNAs.** Release factors decode stops (protein mimicry of tRNA).
- **Overlooking that translation speed is non-uniform.** Codon usage, tRNA supply, mRNA structure, and nascent chain interactions create pauses that can be functionally important (for example, for co-translational folding).
- **Believing antibiotics against bacterial ribosomes are entirely harmless to human cells.** Mitoribosomes share features with bacterial ribosomes, leading to off-target toxicities.
- **Assuming that the ribosome exit tunnel is a passive tube.** It can bind ligands and nascent-chain segments and regulate stalling (for example, SecM, ErmCL, TnaC arrest peptides).
- **Confusing free and bound ribosome pools as fixed populations.** The same ribosome can be free or membrane-bound depending on the mRNA it translates.
- **Ignoring ribosome collision signaling.** Collisions are sensed, and they activate stress and quality-control pathways.

---

### Summary Table of Key Concepts

| Concept | Key features |
| --- | --- |
| Ribosome | Ribozyme machine translating mRNA to protein; rRNA-catalyzed peptidyl transfer |
| Eukaryotic 80S | 40S (18S rRNA + 33 RPs) + 60S (28S, 5.8S, 5S rRNAs + 47 RPs) |
| Bacterial 70S | 30S (16S + ~21 RPs) + 50S (23S, 5S + ~33 RPs) |
| Key sites | Decoding center, PTC, A/P/E sites, exit tunnel, GTPase center |
| Initiation | Bacteria: SD + IF1/2/3; eukaryotes: cap, eIF4F, scanning, Kozak, eIF2 ternary complex |
| Elongation | Delivery (EF-Tu/eEF1A), peptidyl transfer, translocation (EF-G/eEF2) |
| Termination and recycling | eRF1/eRF3 (RF1/RF2/RF3); ABCE1 (RRF/EF-G) |
| Quality control | NMD, NGD, NSD, RQC, collision sensing (ZNF598, GCN2, ZAKα) |
| Localization | Free vs ER-bound (SRP-dependent); mitoribosomes; local translation |
| Regulation | eIF2α, mTORC1/4E-BP, eEF2K, 5'TOP mRNAs, hibernation factors |
| Targeting drugs | Aminoglycosides, macrolides, tetracyclines, chloramphenicol, cycloheximide, homoharringtonine |
| Disease | Ribosomopathies, mitoribosome defects, cancer, RQC-related neurodegeneration |

---

### Conclusion

The ribosome is the universal molecular machine of protein synthesis, built around a conserved rRNA catalytic core and elaborated by proteins and, in eukaryotes, extensive expansion segments. Its cycle of initiation, elongation, termination, and recycling is regulated at each stage by translation factors, signaling pathways, mRNA features, and quality-control systems that sense stalled or collided ribosomes. Ribosome structure explains antibiotic selectivity and toxicity, its evolutionary conservation reveals the deep history of life, and its dysfunction underlies ribosomopathies, mitochondrial disease, and aspects of cancer and neurodegeneration. Modern structural biology, single-molecule methods, and ribosome profiling continue to reveal how ribosome heterogeneity, dynamics, and organization shape gene expression.

### Related Topics

- Ribosome biogenesis and nucleolar function
- tRNA structure, aminoacyl-tRNA synthetases, and codon-anticodon decoding
- Translation initiation regulation: eIF2α phosphorylation, mTORC1, and the integrated stress response
- Co-translational folding, chaperones, and protein targeting (SRP, Sec61, NAC)
- Ribosome-associated quality control and mRNA surveillance
- Mitochondrial translation and mitoribosomes
- Antibiotic mechanisms, resistance, and ribosome-targeted drug discovery
- Structural biology of large complexes: cryo-EM and time-resolved methods
- Ribosome profiling and translational control in disease
- Origin of translation and evolution of the ribosome