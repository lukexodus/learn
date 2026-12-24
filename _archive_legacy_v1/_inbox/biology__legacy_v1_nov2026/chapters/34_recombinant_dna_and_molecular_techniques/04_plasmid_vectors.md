## Plasmid Vectors


### Overview

A **plasmid** is a small, extrachromosomal, usually circular, double-stranded DNA molecule that replicates independently of the host chromosome. Naturally occurring plasmids often carry accessory genes such as antibiotic resistance, bacteriocin production, metabolic pathways, conjugation machinery, or virulence factors. A **plasmid vector** is a plasmid that has been engineered to carry, propagate, and often express foreign DNA in a host cell. Plasmid vectors are the workhorses of recombinant DNA technology because they are small, easy to manipulate, easy to purify, and replicate to high numbers in bacterial hosts.

**Key Points**

- A plasmid vector must contain, at minimum, an **origin of replication (ori)**, a **selectable marker**, and a site for inserting foreign DNA (usually a **multiple cloning site, MCS**).
- Vector choice is determined by the purpose: simple propagation, protein expression, reporter assays, mammalian transfection, genome editing, or shuttling between species.
- Copy number, host range, insert size capacity, compatibility, and stability are the core design parameters.
- Typical plasmid vectors accept inserts of roughly 0.1 to 10 kb efficiently. Larger inserts require other vectors such as BACs, YACs, or fosmids (capacities vary by system).

---

### Natural Plasmids and Their Properties

| Property | Description |
| --- | --- |
| Topology | Usually covalently closed circular (supercoiled) DNA. Linear plasmids exist (for example, in *Borrelia*, *Streptomyces*) |
| Size | From about 1 kb to over 1 Mb (megaplasmids) |
| Replication | Autonomous, using host replication machinery plus plasmid-encoded initiation factors in some cases |
| Transfer | Conjugative plasmids carry *tra* genes and an origin of transfer (*oriT*). Mobilizable plasmids carry *oriT* but need helper functions |
| Incompatibility | Plasmids sharing the same replication control machinery cannot be stably maintained together in one cell |
| Partitioning | Many low-copy plasmids encode *par* systems to segregate copies to daughter cells |
| Addiction systems | Toxin-antitoxin modules kill cells that lose the plasmid |

**Examples of natural plasmids**

- **F plasmid (fertility factor):** conjugative, about 100 kb, single copy per cell, basis for BAC vectors.
- **R plasmids:** carry antibiotic resistance genes and are often conjugative.
- **Col plasmids:** encode colicins (bacteriocins).
- **Ti plasmid (*Agrobacterium tumefaciens*):** transfers T-DNA to plant cells, the basis for plant transformation vectors.

---

### Essential Components of a Plasmid Vector

#### 1. Origin of replication (ori)

The ori is the DNA sequence at which replication initiates. It determines **copy number**, **host range**, and **incompatibility group**.

| Origin | Typical copy number (approximate, strain and conditions dependent) | Notes |
| --- | --- | --- |
| pMB1 / ColE1 (original) | about 15–20 | Basis of pBR322 |
| pUC (modified pMB1) | about 500–700 | A point mutation in RNAII/RNAI regulation raises copy number; commonly used for high-yield cloning |
| p15A | about 10–12 | Used in pACYC vectors; compatible with ColE1-type origins |
| pSC101 | about 5 | Low copy; temperature-sensitive variants exist |
| R6K γ | about 15 (requires the π protein from *pir*) | Conditional replication |
| F ori (oriS/oriV) | 1–2 | Basis for BAC and fosmid vectors |

**Copy number regulation (ColE1-type):** Replication is primed by an RNA transcript (RNAII) that forms an RNA-DNA hybrid at the origin and is cleaved by RNase H to form a primer. A small antisense RNA (RNAI) binds RNAII and blocks priming. The Rop (Rom) protein stabilizes the RNAI–RNAII interaction. Many cloning vectors (including pUC) lack *rop*, which contributes to high copy number.

#### 2. Selectable marker

A marker allows only plasmid-containing cells to grow under selective conditions.

| Marker type | Examples | Mechanism |
| --- | --- | --- |
| Antibiotic resistance | *bla* (ampicillin), *kan*/*nptII* (kanamycin), *cat* (chloramphenicol), *tetA* (tetracycline), *aadA* (spectinomycin/streptomycin) | Enzymatic inactivation or efflux of the antibiotic |
| Auxotrophic complementation | *URA3*, *LEU2*, *TRP1*, *HIS3* (yeast) | Restores the ability to synthesize an essential metabolite in a mutant host |
| Mammalian selection | *neo* (G418), *hph* (hygromycin), *pac* (puromycin), *bsd* (blasticidin) | Resistance to cytotoxic drugs in eukaryotic cells |
| Antibiotic-free | *sacB*, toxin-antitoxin, essential gene complementation | Used for counter-selection or marker-free selection |

#### 3. Multiple cloning site (MCS) or polylinker

A short DNA segment with many unique restriction sites clustered together, enabling flexible insertion of DNA using different enzyme combinations. Good MCS design includes restriction sites that are unique in the vector, produce a variety of compatible and non-compatible ends, and keep a consistent reading frame in expression vectors.

#### 4. Accessory elements

- **Screening markers** (for example, *lacZα* for blue-white screening)
- **Promoters** for transcription of the insert (T7, T3, SP6, lac, tac, araBAD, CMV, EF1α)
- **Ribosome binding site (Shine-Dalgarno)** for bacterial translation
- **Terminators** (for example, T7 terminator, rrnB T1/T2)
- **Epitope or affinity tags** (His₆, GST, MBP, FLAG, HA, Myc)
- **Protease cleavage sites** (TEV, thrombin, Factor Xa, PreScission)
- **Sequencing primer binding sites** (M13 forward and reverse, T7, SP6)
- **Origin of single-stranded DNA replication** (f1 ori) for phagemids
- **Origin of transfer (*oriT*)** for conjugal mobilization

---

### Anatomy of a Cloning Vector

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 460" width="100%" role="img" aria-label="Generic plasmid vector map">
<title>Generic Plasmid Vector Map (svg_diagram)</title>
<rect x="0" y="0" width="640" height="460" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Generic Plasmid Vector Map (svg_diagram)</text>
<circle cx="320" cy="240" r="140" fill="none" stroke="#444444" stroke-width="10" />
<path d="M 320 100 A 140 140 0 0 1 441 170" fill="none" stroke="#2b6cb0" stroke-width="22" />
<path d="M 441 170 A 140 140 0 0 1 441 310" fill="none" stroke="#c53030" stroke-width="22" />
<path d="M 441 310 A 140 140 0 0 1 320 380" fill="none" stroke="#2f855a" stroke-width="22" />
<path d="M 320 380 A 140 140 0 0 1 199 310" fill="none" stroke="#b7791f" stroke-width="22" />
<path d="M 199 310 A 140 140 0 0 1 199 170" fill="none" stroke="#6b46c1" stroke-width="22" />
<path d="M 199 170 A 140 140 0 0 1 320 100" fill="none" stroke="#718096" stroke-width="22" />

<text x="320" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="`#111111`">pVector</text>

<text x="320" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">~3 kb (example)</text>

<text x="400" y="80" font-family="Arial, sans-serif" font-size="13" fill="`#2b6cb0`" font-weight="bold">MCS (unique sites)</text>

<text x="470" y="245" font-family="Arial, sans-serif" font-size="13" fill="`#c53030`" font-weight="bold">Selectable marker</text>

<text x="470" y="263" font-family="Arial, sans-serif" font-size="12" fill="`#c53030`">(for example, AmpR)</text>

<text x="400" y="420" font-family="Arial, sans-serif" font-size="13" fill="`#2f855a`" font-weight="bold">Origin of replication</text>

<text x="30" y="360" font-family="Arial, sans-serif" font-size="13" fill="`#b7791f`" font-weight="bold">Promoter</text>

<text x="30" y="378" font-family="Arial, sans-serif" font-size="12" fill="`#b7791f`">(expression vectors)</text>

<text x="20" y="165" font-family="Arial, sans-serif" font-size="13" fill="`#6b46c1`" font-weight="bold">Reporter / screening</text>

<text x="20" y="183" font-family="Arial, sans-serif" font-size="12" fill="`#6b46c1`">(for example, lacZ-alpha)</text>

<text x="130" y="80" font-family="Arial, sans-serif" font-size="13" fill="`#718096`" font-weight="bold">Primer sites</text>

</svg>

---

### Classes of Plasmid Vectors

#### 1. General-purpose cloning vectors

Designed for propagation and subcloning of DNA fragments in *E. coli*.

| Vector | Size | Features |
| --- | --- | --- |
| **pBR322** | 4,361 bp | Early vector; *bla* and *tet* markers; ColE1-type origin (low-moderate copy); insertional inactivation of *tet* or *bla* for screening |
| **pUC18 / pUC19** | 2,686 bp | High copy; *bla*; *lacZα* with MCS; blue-white screening; the two differ in MCS orientation |
| **pGEM-T / pGEM-T Easy** | about 3 kb | TA-cloning vector with 3′ T overhangs; T7 and SP6 promoters flank the insert; blue-white screening |
| **pBluescript II (SK/KS)** | about 2.96 kb | Phagemid with f1 ori; T3 and T7 promoters flank the MCS; allows in vitro RNA synthesis and single-stranded DNA rescue |
| **pCR2.1-TOPO** | about 3.9 kb | TOPO cloning; kanamycin and ampicillin resistance |

**Example: Why pUC19 supports blue-white screening**

The MCS lies within the *lacZα* coding sequence. In a host that carries *lacZΔM15* (for example, DH5α), α-complementation restores β-galactosidase activity in cells carrying empty vector. On plates with IPTG and X-gal, those colonies are blue. Insertion of DNA into the MCS disrupts *lacZα*, producing white colonies.

#### 2. Bacterial expression vectors

Designed for high-level production of a recombinant protein.

**Core design elements:**

- A **strong, regulatable promoter**
- A **Shine-Dalgarno sequence** at an appropriate distance from the start codon
- An **in-frame start codon** (and tag, if present)
- A **transcription terminator**
- Often a gene encoding a **repressor** (for example, *lacI*) on the plasmid to tighten control

| System | Promoter | Inducer | Host requirement | Notes |
| --- | --- | --- | --- | --- |
| pET (Novagen) | T7 (T7*lac* variants) | IPTG | DE3 lysogen carrying T7 RNA polymerase under *lacUV5* control (for example, BL21(DE3)) | High-level expression; basal expression controlled by T7 lysozyme (pLysS/pLysE) or the *lac* operator |
| pBAD | *araBAD* | L-arabinose | Standard strains (best with *araBAD*-deficient or *araE*-modified hosts) | Tight, titratable regulation; glucose represses |
| pGEX | *tac* | IPTG | Standard strains | GST fusion; glutathione affinity purification |
| pMAL | *tac* | IPTG | Standard strains | MBP fusion; amylose affinity purification; MBP often improves solubility |
| pQE | T5 (with *lac* operators) | IPTG | Strains carrying *lacI* (for example, M15[pREP4]) | N- or C-terminal His₆ tag |

**Fusion tags**

| Tag | Approximate size | Purification matrix | Common purpose |
| --- | --- | --- | --- |
| His₆ | about 0.8 kDa | Ni²⁺-NTA or Co²⁺ resin | Small tag; immobilized metal affinity chromatography (IMAC) |
| GST | about 26 kDa | Glutathione resin | Affinity purification; can enhance solubility (variable) |
| MBP | about 42 kDa | Amylose resin | Often enhances solubility |
| FLAG | 8 aa | Anti-FLAG antibody resin | Gentle elution with peptide |
| SUMO | about 11 kDa | Often paired with His₆ | Can enhance solubility and allows scarless cleavage by SUMO protease |

#### 3. Eukaryotic expression vectors

| Host | Example vectors | Key features |
| --- | --- | --- |
| **Mammalian cells** | pcDNA3.1, pCMV, pEGFP-N1/C1, pLenti | CMV, EF1α, or CAG promoter; polyadenylation signal (for example, bGH or SV40 polyA); Kozak consensus sequence; *neo* or other mammalian selection marker; bacterial ori and *bla* for propagation in *E. coli* |
| **Yeast (*S. cerevisiae*)** | YEp (2μ), YCp (CEN/ARS), YIp (integrating), YAC | Auxotrophic markers (*URA3*, *LEU2*, *TRP1*, *HIS3*); promoters such as GAL1 (galactose-inducible), ADH1, or TEF1; shuttle design with bacterial ori and marker |
| **Insect cells** | pFastBac (baculovirus donor) | Polyhedrin or p10 promoter; transposition into bacmid in *E. coli* DH10Bac |
| **Plants** | pCAMBIA, pBIN19, pGreen (binary vectors) | T-DNA left and right borders, plant selection marker (for example, *nptII*, *hptII*), CaMV 35S promoter; transferred via *Agrobacterium* |
| **Pichia pastoris** | pPIC9, pPICZ | AOX1 methanol-inducible promoter; integration into the genome; α-factor secretion signal |

#### 4. Shuttle vectors

A **shuttle vector** replicates in two or more different host species, typically carrying two origins of replication and appropriate markers for each host. A typical yeast-*E. coli* shuttle vector carries a bacterial ori and *bla* (for propagation in *E. coli*) plus a yeast origin (2μ or ARS/CEN) and a yeast auxotrophic marker.

#### 5. Reporter vectors

Used to study promoter activity, transcription factor function, or localization.

| Reporter | Detection | Typical application |
| --- | --- | --- |
| *lacZ* (β-galactosidase) | Colorimetric (X-gal, ONPG) | Bacterial, yeast, and mammalian reporter assays |
| Luciferase (firefly, *Renilla*, NanoLuc) | Luminescence | Quantitative promoter and enhancer assays; dual-luciferase normalization |
| GFP and variants (EGFP, mCherry) | Fluorescence | Localization, live-cell imaging, transfection tracking |
| CAT (chloramphenicol acetyltransferase) | Radioactive or ELISA | Older reporter system |

#### 6. Promoter-trap and promoter-probe vectors

Contain a promoterless reporter gene downstream of a cloning site. Insertion of DNA fragments with promoter activity activates the reporter, allowing identification of regulatory sequences.

#### 7. Phagemids

Hybrid plasmid-phage vectors that carry a plasmid origin plus an f1 (or M13) origin of single-stranded replication. In the presence of a helper phage, phagemids are packaged as single-stranded DNA in phage particles. They are used in sequencing, site-directed mutagenesis, and **phage display** (peptides or antibody fragments displayed on phage coat protein).

#### 8. Genome editing and gene regulation vectors

| Vector type | Example | Function |
| --- | --- | --- |
| CRISPR-Cas9 expression plasmids | pX330, pX459, lentiCRISPR | Express Cas9 and a guide RNA (gRNA) from a U6 promoter |
| Base editor and prime editor plasmids | Cytosine and adenine base editor vectors | Express fusion editors and guide RNAs |
| shRNA vectors | pLKO.1 | Express short hairpin RNAs for RNA interference; often in lentiviral backbones |
| Inducible expression systems | Tet-On/Tet-Off vectors | Doxycycline-regulated transgene expression |

#### 9. Viral vector transfer plasmids

Plasmids used to produce viral vectors (lentivirus, retrovirus, adenovirus, AAV) typically carry the transgene flanked by viral packaging signals and long terminal repeats or inverted terminal repeats. Viral proteins are supplied *in trans* by separate packaging and envelope plasmids. Production in producer cells (for example, HEK293T) yields replication-incompetent viral particles. Specific biosafety requirements apply.

#### 10. Large-insert vectors (non-plasmid or plasmid-derived)

| Vector | Host | Approximate capacity | Basis |
| --- | --- | --- | --- |
| Cosmid | *E. coli* | about 35–45 kb | Plasmid with λ *cos* sites, packaged in λ phage heads |
| Fosmid | *E. coli* | about 40 kb | F-plasmid origin; single copy, stable |
| BAC | *E. coli* | about 100–300 kb | F-plasmid-based; single or low copy |
| PAC | *E. coli* | about 100–300 kb | P1 phage-derived |
| YAC | Yeast | about 200 kb to over 1 Mb | Yeast centromere, telomeres, ARS |

---

### Plasmid Incompatibility and Co-Transformation

Two plasmids with the same replication control mechanism compete and one is eventually lost without selection. Compatible vectors with different origins can be maintained simultaneously.

| Origin family | Compatible with |
| --- | --- |
| ColE1 / pMB1 / pUC | p15A, pSC101, RSF1030 |
| p15A (pACYC) | ColE1-type, pSC101 |
| pSC101 | ColE1-type, p15A |

**Example:** Co-expression of two proteins can use a pET vector (ColE1-type, ampicillin or kanamycin resistance) together with a pACYC-type vector (p15A, chloramphenicol resistance). Each plasmid requires its own antibiotic.

---

### Plasmid Copy Number and Yield

Copy number affects DNA yield and expression level, and can affect cell fitness.

$$\text{Plasmid DNA per cell (copies)} = \text{copy number}$$

Approximate theoretical plasmid DNA mass from a culture can be estimated from molecular size:

$$m_{plasmid} = \frac{N \times L \times 650\ \text{g/mol}}{N_A}$$

where $N$ is the number of plasmid molecules, $L$ is the plasmid length in bp, $650$ g/mol is the average mass of a base pair, and $N_A$ is Avogadro's number ($6.022 \times 10^{23}\ \text{mol}^{-1}$).

**Example**

How many molecules are in 1 µg of a 3,000 bp plasmid?

Mass of one mole: $3000 \times 650 = 1.95 \times 10^{6}\ \text{g/mol}$

Moles in 1 µg: $\frac{1 \times 10^{-6}}{1.95 \times 10^{6}} = 5.13 \times 10^{-13}\ \text{mol}$

Molecules: $5.13 \times 10^{-13} \times 6.022 \times 10^{23} \approx 3.09 \times 10^{11}$

**Output**

Approximately 3.1 × 10¹¹ plasmid molecules per microgram.

**Practical yield guidance** (approximate and dependent on strain, medium, and growth conditions):

- High-copy plasmids (pUC-based) can yield several to tens of micrograms of plasmid per mL of culture in rich media, and often about 3–5 µg per mL of LB culture in a typical miniprep.
- Low-copy plasmids typically yield a small fraction of that, often requiring larger culture volumes.
- Very large plasmids and BACs usually yield less and need specialized protocols.

---

### Host Strains for Plasmid Work

| Strain | Key genotype features | Use |
| --- | --- | --- |
| DH5α | *recA1*, *endA1*, *lacZΔM15* | General cloning; stable inserts; high-quality plasmid DNA; blue-white screening |
| TOP10 | *recA1*, *endA1*, *mcrA* deletion, *lacZΔM15* | Cloning; accepts methylated DNA |
| XL1-Blue | *recA1*, *endA1*, F′ with *lacI*ᵠ *lacZΔM15* | Cloning; supports phagemid rescue (carries F′ episome) |
| Stbl2 / Stbl3 | *recA13*, *mcrA*, *mcrBC*, *mrr* | Stable propagation of repetitive sequences and retroviral/lentiviral plasmids |
| NEB 10-beta | *mcrA*, *mcrBC*, *mrr*, *hsdRMS* deletions | Large plasmids, methylated DNA |
| BL21(DE3) | Lacks Lon and OmpT proteases; T7 RNA polymerase under *lacUV5* control | Protein expression with pET vectors |
| JM110 / dam⁻ dcm⁻ strains | Lack Dam and Dcm methylation | Preparing unmethylated DNA for enzymes blocked by methylation (for example, ClaI, XbaI in some contexts, BclI) |

**Key Points**

- ***recA*⁻** minimizes recombination, protecting inserts from rearrangement.
- ***endA*⁻** eliminates endonuclease I, which improves plasmid DNA quality and stability in minipreps.
- ***mcr* and *mrr* mutations** allow the host to propagate DNA that has been methylated in other organisms (for example, mammalian genomic DNA).

---

### Plasmid Construction Workflow

```mermaid
flowchart TD
    A["Define purpose: propagation, expression, reporter, editing"] --> B["Choose vector backbone: ori, marker, promoter, tags"]
    B --> C["Choose host strain compatible with vector"]
    C --> D["Design insert and cloning strategy: restriction, Gibson, Golden Gate"]
    D --> E["Assemble recombinant plasmid"]
    E --> F["Transform host and select on antibiotic"]
    F --> G["Screen colonies: blue-white, colony PCR"]
    G --> H["Plasmid preparation: miniprep"]
    H --> I["Verify: restriction digest and sequencing"]
    I --> J["Scale up: midiprep or maxiprep"]
    J --> K["Downstream use: expression, transfection, editing"]
```

---

### Plasmid Purification and Analysis

#### Alkaline lysis miniprep (principle)

1. **Resuspension** in a buffer containing Tris, EDTA, and RNase A.
2. **Lysis** with NaOH and SDS: SDS solubilizes membranes and denatures proteins, and NaOH denatures both chromosomal and plasmid DNA.
3. **Neutralization** with potassium acetate (acidic): the small, supercoiled plasmid DNA renatures quickly and stays in solution. Chromosomal DNA, proteins, and SDS-potassium complexes precipitate.
4. **Clearing and binding:** centrifuge, then bind the supernatant to a silica membrane in high-salt conditions.
5. **Wash and elution** in low-salt buffer or water.

#### Plasmid conformations on agarose gels

| Form | Description | Relative migration (in the absence of intercalating dye in the gel) |
| --- | --- | --- |
| Supercoiled (covalently closed circular) | Compact, twisted | Fastest |
| Linear | Cut once | Intermediate |
| Open circular (nicked) | Relaxed circle with a single-strand break | Slowest |

[Inference] Relative band positions can shift with gel percentage, buffer, and the presence of ethidium bromide in the gel, so identification of forms is best confirmed by comparison with an undigested and a single-cut sample.

#### Quantification and quality metrics

- **A₂₆₀/A₂₈₀** of about 1.8 indicates relatively pure DNA. Low ratios suggest protein or phenol contamination.
- **A₂₆₀/A₂₃₀** of about 2.0–2.2 indicates low salt or organic contamination.
- DNA concentration from absorbance:

$$C_{dsDNA}\ (\mu g/mL) = A_{260} \times 50 \times \text{dilution factor}$$

**Example**

A 1:10 dilution of a plasmid prep gives $A_{260} = 0.25$.

$$C = 0.25 \times 50 \times 10 = 125\ \mu g/mL$$

**Output**

The plasmid stock is about 125 µg/mL.

---

### Design Considerations and Best Practices

#### Choosing copy number

- Use **high-copy** vectors for cloning, subcloning, and DNA yield.
- Use **low-copy** vectors for toxic, unstable, or very large inserts, or when tightly controlled expression is needed.

#### Preventing leaky expression

- Use vectors with additional repressors (*lacI*ᵠ, *lacI*) and tight promoters (pBAD, pET with T7 lysozyme).
- Add glucose (for *lac*-based systems) to the medium to reduce basal expression through catabolite repression.

#### Avoiding recombination and rearrangements

- Use *recA*⁻ hosts.
- Avoid long direct repeats in constructs.
- Use special strains (for example, Stbl-type) for retroviral long terminal repeats, repetitive DNA, and inverted repeats.

#### Codon usage and mRNA features

- Match codon usage to the host (codon-optimized genes or strains supplying rare tRNAs, such as Rosetta-type hosts).
- Avoid strong mRNA secondary structure around the start codon.

#### Antibiotic choice

- Carbenicillin is more stable than ampicillin and reduces satellite colonies.
- Match antibiotic concentrations to the host strain and the protocol, since optimal concentrations vary.

#### Reading frame in fusion vectors

For N- or C-terminal tags, the insert must maintain the correct reading frame across the junction. Vectors are often supplied in three frames (for example, pGEX-4T-1, 4T-2, 4T-3) to simplify this.

---

### Common Problems and Troubleshooting

| Symptom | Possible causes | Remedies |
| --- | --- | --- |
| Low plasmid yield | Low-copy vector; old culture; insufficient aeration; poor lysis | Use a higher copy vector or a larger culture; grow to the late log or early stationary phase; ensure proper culture volume-to-flask ratio; follow lysis timing |
| Plasmid loss without selection | No selection pressure; incompatible co-resident plasmid | Maintain antibiotic selection; check incompatibility groups |
| Insert deletion or rearrangement | Toxic, repetitive, or unstable sequences; *recA*⁺ host | Use *recA*⁻ strains; lower-copy vectors; grow at 30°C |
| No expression | Wrong frame; missing promoter or ribosome binding site; wrong host (for example, T7 promoter without DE3) | Sequence-verify; confirm host genotype and inducer |
| Toxic protein, poor growth | Leaky expression | Tighter promoter control; low-copy vector; glucose; lower induction temperature |
| Inclusion bodies | Rapid synthesis and misfolding | Lower temperature (16–25°C); lower inducer concentration; solubility tags (MBP, SUMO); co-expressed chaperones |
| Restriction enzyme will not cut | Dam, Dcm, or CpG methylation blocking; incomplete digest | Prepare DNA from a methylation-deficient strain; check enzyme sensitivity; verify buffer and incubation |
| Bands on gel do not match prediction | Plasmid conformations; partial digest; star activity | Include undigested control; repeat digestion with fresh enzyme and recommended conditions |

---

### Biosafety and Ethics

- Plasmid vectors that carry antibiotic resistance genes should be handled and disposed of using appropriate decontamination (autoclaving or chemical inactivation).
- Many vectors are designed with **biological containment features**, such as host strains with auxotrophies or conditional replication (for example, R6K origin requiring *pir*), reducing survival outside the laboratory.
- Work with viral vector plasmids, toxins, oncogenes, or pathogenic sequences requires institutional biosafety committee review and adherence to national guidelines. Requirements vary by country and institution.

---

### Conclusion

Plasmid vectors are modular DNA platforms whose behavior is defined by a small set of functional modules: an origin of replication, a selectable marker, a cloning site, and optional expression, reporter, or editing cassettes. Choosing the right vector depends on the biological question, the host organism, the size and nature of the insert, and the required level and control of expression. Careful pairing of vector and host strain, attention to copy number and compatibility, and rigorous verification by restriction analysis and sequencing underpin reliable recombinant DNA work. Specific copy numbers, yields, and conditions vary with strain, medium, and protocol, so empirical optimization and manufacturer documentation should guide final decisions.

---

**Related Topics**

- Restriction endonucleases and cloning strategies
- DNA ligation, Gibson assembly, and Golden Gate assembly
- Competent cells and transformation methods
- Recombinant protein expression and purification
- Mammalian transfection methods and lentiviral vector production
- CRISPR-Cas9 delivery plasmids and guide RNA design
- Large-insert vectors: BACs, YACs, fosmids, and cosmids
- Phage display and phagemid technology
- Bacterial conjugation and horizontal gene transfer
- Plasmid sequencing, annotation, and map tools
- Biosafety levels and recombinant DNA regulations