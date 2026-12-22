## Mismatch Repair


### Overview

**Mismatch repair (MMR)** is a highly conserved, strand-directed DNA repair pathway. It corrects base-base mismatches and small insertion/deletion loops (IDLs) that escape the proofreading activity of replicative DNA polymerases. It also acts on some heteroduplex intermediates formed during recombination.

Refresher on replication fidelity: replicative DNA polymerases select the correct nucleotide by base-pair geometry and hydrogen bonding, with an error rate of roughly $10^{-4}$ to $10^{-5}$ per nucleotide inserted. A 3′→5′ exonuclease domain (**proofreading**) removes misincorporated nucleotides and improves accuracy by about 100-fold. MMR contributes a further improvement of about 100- to 1000-fold, which brings the final error rate to approximately $10^{-9}$ to $10^{-10}$ per base per replication. These figures are approximate and differ among organisms.

The central problem of MMR is **strand discrimination**. A mismatch such as G:T contains only normal bases, so the repair system must identify which strand is the newly synthesized (erroneous) one. If it chose the wrong strand, the mutation would be fixed permanently. Different organisms solve this problem differently.

**Key Points**

- MMR is a post-replicative pathway that removes a stretch of the new strand containing the error and resynthesizes it.
- The core proteins are the **MutS** family (mismatch sensors) and the **MutL** family (molecular matchmakers, often endonucleases). They are conserved from bacteria to humans.
- *E. coli* uses **Dam methylation** and the endonuclease **MutH** for strand discrimination. Most other bacteria and all eukaryotes lack MutH and use other strand signals (nicks and the orientation of the loaded sliding clamp).
- Loss of MMR produces a strong **mutator phenotype**, especially in microsatellites (**microsatellite instability, MSI**).
- Defects in human MMR genes cause **Lynch syndrome** and underlie a subset of sporadic cancers. MMR deficiency is also a predictive biomarker for immune checkpoint therapy.
- MMR proteins have additional roles in anti-recombination, meiotic crossover formation, antibody diversification, trinucleotide repeat expansion, and the cytotoxic response to some DNA-damaging drugs.

### Substrates and Specificity

| Substrate | Example | Recognized by |
| --- | --- | --- |
| Base-base mismatch | G:T, A:C (transitions); A:A, G:G, T:T and others (transversion-type mispairs) | MutS (bacteria); MutSα (eukaryotes) |
| Small IDL (1–2 nt) | Slippage at a mononucleotide run | MutS; MutSα and MutSβ |
| Larger IDL (up to roughly 10+ nt) | Slippage at dinucleotide or longer repeats | MutS; MutSβ preferentially |
| Heteroduplex in recombination | Mismatches between homologous or homeologous strands | MutS homologs, with outcomes that depend on context |

Mismatches are not repaired with equal efficiency. G:T, A:C and small single-nucleotide loops are among the best-repaired substrates. In *E. coli*, C:C mispairs are poorly recognized. Efficiency depends on the neighboring sequence, so these generalizations are approximate.

### Bacterial Mismatch Repair: the MutHLS System

The best-characterized system is that of *E. coli* and related enterobacteria, which involves MutS, MutL, MutH, UvrD (helicase II) and a set of exonucleases.

#### Strand Discrimination by Dam Methylation

Dam methyltransferase methylates adenine at the N6 position within the palindromic sequence 5′-GATC-3′. Immediately after replication, the new strand is unmethylated while the parental strand remains methylated. This produces **hemimethylated GATC sites** for a window of a few minutes, until Dam catches up. MutH uses this transient asymmetry to identify the new strand.

#### Components and Roles

| Protein | Function |
| --- | --- |
| MutS | Homodimeric ATPase that recognizes the mismatch or IDL; forms a sliding clamp after ATP binding |
| MutL | Homodimeric ATPase (GHKL family) that couples mismatch recognition to downstream steps; activates MutH and loads UvrD |
| MutH | Latent endonuclease that cuts the unmethylated strand at a hemimethylated GATC site |
| UvrD (helicase II) | Unwinds DNA from the nick toward and past the mismatch |
| Exonuclease I, Exonuclease X | 3′→5′ single-strand exonucleases (used when the nick is on the 3′ side of the mismatch) |
| RecJ, Exonuclease VII | 5′→3′ single-strand exonucleases (used when the nick is on the 5′ side); ExoVII can act in either direction |
| SSB | Coats the single-stranded gap and protects it |
| DNA polymerase III holoenzyme | Fills the gap |
| DNA ligase | Seals the final nick |
| Dam methylase | Methylates the new strand after repair, restoring the fully methylated state |

#### Pathway Steps

1. **Recognition.** A MutS dimer binds the mismatch and bends the DNA by roughly 60° (an approximate figure). A conserved **Phe-X-Glu motif** in domain I (for example Phe36 in *E. coli* MutS) stacks against a mismatched base and makes a specific contact. This is the step where mismatch binding is distinguished from binding to normal DNA.
2. **ATP-dependent conformational change.** ATP binding converts MutS into a **sliding clamp** that releases the mismatch and can diffuse along the duplex.
3. **MutL recruitment and MutH activation.** MutL joins MutS at the mismatch and activates MutH, which can be bound at a distant GATC site. DNA bending, looping or the sliding clamp can bring these proteins into a ternary complex. How the signal travels (diffusion along DNA of sliding clamps versus static, DNA-looping models) is still debated.
4. **Incision.** MutH nicks the **unmethylated** strand at the 5′ side of the G in GATC. The GATC site can be hundreds of base pairs from the mismatch, on either side.
5. **Excision.** UvrD unwinds the DNA starting at the nick, directed by MutL. The exonuclease is chosen by the polarity needed: RecJ or ExoVII when the nick is 5′ to the mismatch, ExoI, ExoX or ExoVII when it is 3′. Excision continues past the mismatch.
6. **Resynthesis and ligation.** DNA polymerase III fills the gap and DNA ligase seals the nick. Dam then methylates the new strand.

(svg_diagram) labels the illustration below, which shows the same four stages in generic form for both bacterial and eukaryotic MMR.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 510" font-family="sans-serif" font-size="13">
<text x="380" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Mismatch Repair Pathway (svg_diagram)</text>

<text x="60" y="50" font-weight="bold" fill="currentColor">1. Mismatch recognition</text>

<line x1="60" y1="85" x2="700" y2="85" stroke="currentColor" stroke-width="3" />

<line x1="60" y1="105" x2="700" y2="105" stroke="`#3b82f6`" stroke-width="3" />

<circle cx="390" cy="95" r="7" fill="`#ef4444`" />

<ellipse cx="390" cy="95" rx="38" ry="26" fill="`#f59e0b`" fill-opacity="0.35" stroke="`#f59e0b`" />

<text x="440" y="99" font-size="11" fill="currentColor">MutS / MutSα binds the mismatch</text>

<text x="380" y="140" text-anchor="middle" fill="currentColor">▼</text>

<text x="60" y="170" font-weight="bold" fill="currentColor">2. MutL recruitment and strand incision</text>

<line x1="60" y1="205" x2="700" y2="205" stroke="currentColor" stroke-width="3" />

<line x1="60" y1="225" x2="196" y2="225" stroke="`#3b82f6`" stroke-width="3" />

<line x1="204" y1="225" x2="700" y2="225" stroke="`#3b82f6`" stroke-width="3" />

<line x1="200" y1="214" x2="200" y2="238" stroke="`#ef4444`" stroke-width="2" />

<text x="200" y="256" text-anchor="middle" font-size="11" fill="currentColor">nick on new strand</text>

<circle cx="390" cy="215" r="7" fill="`#ef4444`" />

<ellipse cx="390" cy="215" rx="30" ry="22" fill="`#f59e0b`" fill-opacity="0.35" stroke="`#f59e0b`" />

<ellipse cx="440" cy="215" rx="26" ry="20" fill="`#22c55e`" fill-opacity="0.35" stroke="`#22c55e`" />

<text x="490" y="219" font-size="11" fill="currentColor">MutS + MutL (endonuclease: MutH or MutLα PMS2)</text>

<text x="380" y="270" text-anchor="middle" fill="currentColor">▼</text>

<text x="60" y="290" font-weight="bold" fill="currentColor">3. Excision past the mismatch</text>

<line x1="60" y1="325" x2="700" y2="325" stroke="currentColor" stroke-width="3" />

<line x1="60" y1="345" x2="196" y2="345" stroke="`#3b82f6`" stroke-width="3" />

<line x1="520" y1="345" x2="700" y2="345" stroke="`#3b82f6`" stroke-width="3" />

<circle cx="240" cy="338" r="4" fill="`#f59e0b`" />

<circle cx="300" cy="338" r="4" fill="`#f59e0b`" />

<circle cx="360" cy="338" r="4" fill="`#f59e0b`" />

<circle cx="420" cy="338" r="4" fill="`#f59e0b`" />

<circle cx="480" cy="338" r="4" fill="`#f59e0b`" />

<text x="360" y="372" text-anchor="middle" font-size="11" fill="currentColor">error-containing segment removed (exonucleases); ssDNA coated with SSB / RPA</text>

<text x="380" y="390" text-anchor="middle" fill="currentColor">▼</text>

<text x="60" y="410" font-weight="bold" fill="currentColor">4. Resynthesis and ligation</text>

<line x1="60" y1="445" x2="700" y2="445" stroke="currentColor" stroke-width="3" />

<line x1="60" y1="465" x2="196" y2="465" stroke="`#3b82f6`" stroke-width="3" />

<line x1="200" y1="465" x2="520" y2="465" stroke="`#22c55e`" stroke-width="3" />

<line x1="520" y1="465" x2="700" y2="465" stroke="`#3b82f6`" stroke-width="3" />

<text x="360" y="488" text-anchor="middle" font-size="11" fill="currentColor">DNA polymerase fills the gap with the correct base; ligase seals the nick</text>

<text x="705" y="89" font-size="10" fill="currentColor">template</text>

<text x="705" y="109" font-size="10" fill="currentColor">new strand</text>

<text x="60" y="504" font-size="10" fill="currentColor">Legend: blue = new strand, green = repair synthesis, red = mismatch or nick, orange = MutS / MutSα and SSB or RPA</text>

</svg>

```mermaid
flowchart TD
    A["Replication error: mismatch or small loop"] --> B["MutS dimer binds the mismatch"]
    B --> C["ATP binding converts MutS to a sliding clamp"]
    C --> D["MutL recruited, ternary complex forms"]
    D --> E["MutH cuts the unmethylated strand at a hemimethylated GATC"]
    E --> F["UvrD helicase unwinds from the nick"]
    F --> G{"Nick on which side of the mismatch?"}
    G -- "5' side" --> H["RecJ or ExoVII degrade 5' to 3'"]
    G -- "3' side" --> I["ExoI, ExoX or ExoVII degrade 3' to 5'"]
    H --> J["Gap spans the mismatch, SSB coats ssDNA"]
    I --> J
    J --> K["DNA polymerase III fills the gap"]
    K --> L["DNA ligase seals the nick; Dam methylates the new strand"]
```

#### Bacteria Without MutH and Dam

Many bacteria (for example *Bacillus subtilis* and *Mycobacterium tuberculosis*) and archaea have no MutH or Dam-based discrimination. Their MutL proteins carry an intrinsic endonuclease activity (a PMS2-like active site), and the processivity clamp (β-clamp) is thought to provide the strand signal. The details of strand targeting in these organisms are less well established than in *E. coli* [Unverified in some species].

### Eukaryotic Mismatch Repair

Eukaryotes use multiple **heterodimeric** MutS and MutL homologs.

#### MutS Homologs

| Complex | Subunits | Main substrates |
| --- | --- | --- |
| **MutSα** | MSH2–MSH6 | Base-base mismatches, 1–2 nt IDLs |
| **MutSβ** | MSH2–MSH3 | Larger IDLs (about 2 to more than 10 nt) |
| MutSγ | MSH4–MSH5 | Meiotic recombination intermediates (Holliday junctions), not canonical MMR |

MSH2 is the shared subunit. MSH2 is stabilized by its partners, so loss of MSH2 also destabilizes MSH6 and MSH3. Loss of MSH6 leaves MutSβ intact, which can partially compensate for IDLs but not for base-base mismatches.

#### MutL Homologs

| Complex | Subunits | Role |
| --- | --- | --- |
| **MutLα** | MLH1–PMS2 (human); Mlh1–Pms1 (yeast) | Principal MMR endonuclease; PMS2 carries the latent endonuclease active site |
| MutLβ | MLH1–PMS1 | Function not well defined in MMR |
| MutLγ | MLH1–MLH3 | Backup endonuclease in MMR (minor); main role in meiotic crossover resolution |

The PMS2 (yeast Pms1) endonuclease domain contains a conserved metal-binding motif (DQHA(X)$_2$E(X)$_4$E). Its activity is **latent** until it is activated by the mismatch-bound MutS complex, the sliding clamp **PCNA** and the clamp loader **RFC**, in an ATP-dependent manner.

#### Other Required Factors

- **PCNA** and **RFC**: PCNA is the ring-shaped sliding clamp that tethers DNA polymerases δ and ε to DNA. In MMR it also stimulates mismatch recognition, activates MutLα's endonuclease, and, because it is loaded in a fixed orientation, marks the strand it is on.
- **EXO1**: a 5′→3′ exonuclease (and 5′ flap endonuclease) of the Rad2/XPG family that degrades the nicked strand toward and past the mismatch.
- **RPA**: coats single-stranded DNA exposed during excision and limits EXO1 action to prevent over-resection.
- **DNA polymerase δ**: resynthesizes the gap (and can carry out strand displacement, enabling an EXO1-independent mode of excision with **FEN1** removing flaps).
- **DNA ligase I (LIG1)**: seals the final nick.
- **HMGB1** and chromatin factors: assist access through nucleosomes. Mismatch repair must work on chromatin, and nucleosome assembly can occlude the lesion, so chromatin remodeling and histone chaperones (such as CAF-1) are linked to efficient MMR.

#### Strand Discrimination in Eukaryotes

Eukaryotes have no Dam-like methylation signal for MMR. The current view is that discontinuities in the newly synthesized strand provide the signal:

- **Lagging strand**: the 5′ end of every Okazaki fragment is a natural nick or gap where RFC loads PCNA.
- **Leading strand**: there are no Okazaki fragments, so the signal is less obvious. Proposed signals include nicks created by the endonuclease activity of MutLα itself, ribonucleotides incorporated into the new strand and cut by RNase H2, and replication fork-associated PCNA. The relative importance of these mechanisms is debated [Unverified].
- **PCNA orientation**: PCNA is loaded asymmetrically at 3′ primer-template junctions, so its orientation on DNA distinguishes the new strand from the template. MutLα uses this to direct its cut to the correct strand.

After MutLα makes a nick on the new strand, EXO1 can excise from that nick, and in some cases EXO1-independent pathways (Pol δ displacing the strand and FEN1 cleaving flaps) contribute.

#### Pathway Steps

1. **Recognition.** MutSα (or MutSβ for larger loops) binds the mismatch and exchanges ADP for ATP, becoming a sliding clamp.
2. **MutLα recruitment.** MutSα, MutLα and PCNA assemble at the lesion.
3. **Incision.** MutLα's PMS2 endonuclease, activated by PCNA and RFC, nicks the discontinuous (new) strand. Several nicks can be made.
4. **Excision.** EXO1 (with RPA) degrades the new strand from a nick through the mismatch (EXO1-independent displacement synthesis is an alternative).
5. **Resynthesis.** Pol δ, PCNA and RFC fill the gap.
6. **Ligation.** LIG1 seals the nick. Chromatin is reassembled on the repaired DNA.

```mermaid
flowchart TD
    A["Mismatch or IDL after replication"] --> B{"Substrate type"}
    B -- "Base-base or 1-2 nt loop" --> C["MutS alpha: MSH2-MSH6 binds"]
    B -- "Larger loop" --> D["MutS beta: MSH2-MSH3 binds"]
    C --> E["ATP-bound sliding clamp"]
    D --> E
    E --> F["MutL alpha: MLH1-PMS2 recruited with PCNA and RFC"]
    F --> G["PMS2 endonuclease nicks the new strand"]
    G --> H["EXO1 with RPA excises past the mismatch"]
    G --> I["Alternative: Pol delta strand displacement and FEN1 flap removal"]
    H --> J["Pol delta resynthesizes the gap"]
    I --> J
    J --> K["LIG1 seals the nick; chromatin reassembly"]
```

### The MutS Mechanism in Detail

MutS family proteins are ATPases of the ABC transporter-like fold. Each subunit has several domains: a mismatch-binding domain, a connector domain, a lever domain, a clamp domain, and an ATPase domain. Two principal models describe how mismatch binding triggers repair:

| Model | Idea | Status |
| --- | --- | --- |
| **Sliding clamp (molecular switch) model** | ATP binding after mismatch recognition converts MutS into a mobile clamp that moves away and signals downstream proteins from a distance | Supported by biochemical and single-molecule data; widely used |
| **Static activation (DNA bending or looping) model** | MutS stays at the mismatch and activates repair through DNA bending or looping; interaction with MutH or MutL occurs without long-distance sliding | Supported by some studies; debated |

Both models agree that an ATP-dependent conformational change in MutS is the committed step that licenses repair. How the MutS-MutL complex communicates to the distant nick remains an active research area, so statements about long-distance signaling should be treated as model-dependent.

### Quantitative Treatment of Fidelity

Fidelity improves multiplicatively across successive layers. If $\mu_{pol}$ is the base-selection error rate, $f_{proof}$ the fraction of errors surviving proofreading, and $f_{MMR}$ the fraction surviving MMR:

$$\mu_{final} = \mu_{pol} \times f_{proof} \times f_{MMR}$$

For a diploid genome of $G$ base pairs replicated once per cell division, the expected number of newly fixed errors is:

$$E = G \times \mu_{final}$$

**Example**

The script below compares the expected errors per genome per division with and without each fidelity layer. It uses typical approximate values, not measured constants.

```python
genome_bp = 6.4e9            # diploid human genome (bp)
base_error = 1e-5            # polymerase base selection error rate
proofreading_factor = 1e-2   # fraction of errors surviving proofreading
mmr_factor = 1e-2            # fraction of errors surviving mismatch repair

stages = {
    "Polymerase selectivity only": base_error,
    "+ Proofreading": base_error * proofreading_factor,
    "+ Mismatch repair": base_error * proofreading_factor * mmr_factor,
}

for name, rate in stages.items():
    print(f"{name:<30} rate = {rate:.0e}  errors/genome/division = {rate * genome_bp:,.1f}")
```

**Output**

```text
Polymerase selectivity only    rate = 1e-05  errors/genome/division = 64,000.0
+ Proofreading                 rate = 1e-07  errors/genome/division = 640.0
+ Mismatch repair              rate = 1e-09  errors/genome/division = 6.4
```

This is an illustrative model. Real error rates vary with sequence context, replication timing, and the polymerase (Pol δ, Pol ε), and MMR efficiency is not uniform across the genome. Studies indicate that MMR efficiency is higher in early-replicating, open-chromatin regions than in late-replicating heterochromatin, which affects local mutation rates.

### Consequences of MMR Deficiency

#### Mutator Phenotype and Microsatellite Instability

Cells lacking MMR accumulate mutations at a rate roughly 100- to 1000-fold higher than normal (the magnitude depends on the organism, locus and assay). **Microsatellites** are short tandem repeats (for example poly-A or CA repeats) and are especially vulnerable, because polymerase slippage creates IDLs that only MMR removes. The result is **microsatellite instability (MSI)**: tumor DNA shows allele lengths that differ from the normal tissue.

#### Mutational Signatures

Tumors with defective MMR show characteristic substitution signatures catalogued by COSMIC, such as SBS6, SBS14, SBS15, SBS20, SBS21, SBS26 and SBS44, together with abundant indels at repeats. Some of these (SBS14, SBS20) co-occur with polymerase ε or δ proofreading mutations. Signature numbering and assignments are revised over catalog versions.

#### Sensitivity and Resistance to Drugs

MMR proteins can convert certain lesions into signals that kill the cell. For example, O⁶-methylguanine produced by **temozolomide** pairs with thymine during replication. MutSα recognizes the O⁶-meG:T mispair and initiates repair on the new strand, but because the lesion persists in the template, repair repeats in "futile cycles" that lead to persistent gaps, checkpoint activation and cell death. Consequently, **MMR-deficient cells are tolerant of methylating agents** and of some other drugs (such as 6-thioguanine and, to a degree, cisplatin), a common mechanism of acquired resistance. In contrast, MMR deficiency makes cells **more sensitive** to some other agents, and synthetic lethal relationships (for example with Werner helicase, WRN, in MSI cancers) are an area of active research [findings still emerging].

### Clinical Relevance

#### Lynch Syndrome

**Lynch syndrome** (hereditary nonpolyposis colorectal cancer, HNPCC) is an autosomal dominant cancer predisposition caused by a heterozygous germline mutation in an MMR gene. Tumors develop when the remaining wild-type allele is lost somatically (a two-hit mechanism).

| Gene | Notes |
| --- | --- |
| *MLH1* | Among the most frequently affected genes; high cancer risk |
| *MSH2* | Among the most frequently affected genes; high cancer risk |
| *MSH6* | Lower penetrance on average; later onset; more endometrial cancer |
| *PMS2* | Lowest penetrance among the four on average |
| *EPCAM* | 3′ end deletions silence the neighboring *MSH2* promoter by epigenetic mechanisms |

Associated cancers include colorectal and endometrial cancer (the most common) and also cancers of the ovary, stomach, small bowel, urinary tract, pancreas and brain. Lifetime risk estimates vary widely by gene, sex, and population (for colorectal cancer, commonly quoted ranges are about 10% to 80%, and for endometrial cancer roughly 15% to 60%), so these should be read as approximate ranges. **Muir-Torre syndrome** is a Lynch variant with sebaceous skin tumors. **Constitutional mismatch repair deficiency (CMMRD)** results from biallelic germline mutations and presents in childhood with hematological malignancies, brain tumors and gastrointestinal cancers, often with café-au-lait skin spots.

#### Sporadic MMR-Deficient Cancers

A large share of MSI tumors are **sporadic**, most often caused by epigenetic silencing of *MLH1* through promoter hypermethylation (typically in the context of the CpG island methylator phenotype and *BRAF* V600E mutation in colorectal cancer). Distinguishing Lynch from sporadic cases is a standard part of tumor testing.

#### Diagnostic Approaches

| Test | Principle | Notes |
| --- | --- | --- |
| **IHC for MLH1, PMS2, MSH2, MSH6** | Loss of nuclear staining indicates loss of the protein | Pinpoints the affected gene; MLH1/PMS2 and MSH2/MSH6 are lost in pairs because of heterodimer stability |
| **MSI PCR panel** | Compares repeat lengths in tumor and normal DNA at a set of microsatellite markers | The classical Bethesda panel (BAT25, BAT26, D2S123, D5S346, D17S250) is largely superseded by panels of mononucleotide repeats |
| **NGS-based MSI and tumor mutation burden** | Counts indel instability across many repeat loci | Used in pan-cancer profiling |
| **MLH1 promoter methylation and *BRAF* V600E testing** | Identifies sporadic MLH1 loss | Used when MLH1/PMS2 expression is absent |
| **Germline sequencing and deletion analysis** | Finds pathogenic variants, including large rearrangements and *EPCAM* deletions | Confirms Lynch syndrome |

**Example**

The following sketch classifies a tumor from a five-marker microsatellite panel using the revised Bethesda convention (two or more unstable markers = MSI-high, one = MSI-low, none = microsatellite stable). It illustrates the logic only. Modern clinical assays use different panels and validated thresholds.

```python
markers = {
    "BAT25": True,    # True = tumor allele length differs from normal
    "BAT26": True,
    "D2S123": False,
    "D5S346": True,
    "D17S250": False,
}

unstable = sum(markers.values())
total = len(markers)

if unstable >= 2:
    call = "MSI-H"
elif unstable == 1:
    call = "MSI-L"
else:
    call = "MSS"

print(f"Unstable markers: {unstable}/{total} ({unstable / total:.0%}) -> {call}")
```

**Output**

```text
Unstable markers: 3/5 (60%) -> MSI-H
```

#### Immunotherapy

MMR-deficient tumors accumulate many frameshift mutations that generate abundant **neoantigens** and are often infiltrated by lymphocytes. In 2017 the US FDA granted the first tissue-agnostic approval of an immune checkpoint inhibitor (pembrolizumab) for unresectable or metastatic solid tumors that are MSI-high or MMR-deficient. Related agents have since been approved in various indications, with details that depend on the tumor type and jurisdiction. Response rates are higher in dMMR tumors than in MMR-proficient tumors, but not all dMMR tumors respond.

### Additional Biological Roles of MMR Proteins

- **Anti-recombination (homeologous recombination suppression).** MutS and MutL homologs reject strand exchange between diverged sequences, because mismatches in the heteroduplex trigger MMR (or helicase-mediated disruption). This contributes to species barriers in bacteria (for example *E. coli* and *Salmonella*) and genome stability in yeast.
- **Meiotic crossover formation.** MutSγ (MSH4–MSH5) and MutLγ (MLH1–MLH3) promote and resolve crossovers (class I crossovers), independent of the repair of mismatches. This function is essential for fertility in mice and yeast.
- **Antibody diversification.** In somatic hypermutation and class-switch recombination, AID deaminates cytosine to uracil, and MutSα, EXO1 and error-prone polymerase η convert the resulting U:G mismatches into mutations at neighboring A:T base pairs, which broadens the mutation spectrum.
- **Trinucleotide repeat expansion.** In models of Huntington disease and other repeat disorders, MSH2–MSH3 (and MLH1, MLH3, PMS1) promote somatic CAG repeat expansion, and variants in *MSH3* and *MLH1* modify age of onset in Huntington disease. This is a case where MMR is mutagenic.
- **DNA damage signaling and apoptosis.** MMR proteins can signal to checkpoint and apoptotic pathways in response to certain adducts (for example O⁶-meG), as described under drug sensitivity above.
- **Oxidative damage.** MutSα can interact with 8-oxoguanine-containing mismatches (such as 8-oxoG:A), and MMR proteins may influence repair of oxidative damage, though the primary pathway for oxidative base lesions is base excision repair [role in some contexts is debated].

### Experimental Methods

| Method | What it measures |
| --- | --- |
| **In vitro MMR assay with a heteroduplex plasmid** | Repair of a site-specific mismatch (strand-specific nick provides directionality) in cell extracts or purified proteins |
| **Forward mutation assays (for example *CAN1* in yeast, *rpoB* or *lacI* in *E. coli*)** | Mutation rate in wild type versus MMR mutants |
| **Reversion of frameshift reporters (for example *lys2*-A14)** | Mutation rate at homopolymeric runs |
| **Electrophoretic mobility shift and filter-binding assays** | Mismatch binding by MutS homologs |
| **Single-molecule fluorescence (FRET, optical tweezers, DNA curtains)** | Sliding clamp dynamics, ATPase cycle, MutS–MutL interactions |
| **Cryo-EM and X-ray crystallography** | Structures of MutS and MutL bound to DNA |
| **Whole-genome sequencing of mutation accumulation lines** | Genome-wide mutation spectrum and rate |

### Comparison of Bacterial and Eukaryotic Systems

| Feature | *E. coli* | Eukaryotes (human) |
| --- | --- | --- |
| Mismatch sensor | MutS homodimer | MutSα (MSH2–MSH6), MutSβ (MSH2–MSH3) |
| MutL | MutL homodimer | MutLα (MLH1–PMS2), others |
| Strand signal | Hemimethylated GATC (Dam) | Nicks and gaps, PCNA orientation |
| Incision enzyme | MutH | PMS2 endonuclease (MutLα) |
| Helicase | UvrD | Not strictly required; RFC, PCNA and EXO1 mediate excision |
| Exonucleases | ExoI, ExoX, RecJ, ExoVII | EXO1 (and displacement by Pol δ with FEN1) |
| Polymerase | Pol III | Pol δ |
| Ligase | DNA ligase (LigA) | LIG1 |

### Common Misconceptions

- **"MMR repairs damaged bases."** MMR corrects mispaired but chemically normal bases (and small loops) arising mostly from replication errors. Chemically modified bases are handled primarily by base excision repair and nucleotide excision repair, although MMR can process some mismatched lesions.
- **"All organisms use methylation to find the new strand."** Dam-directed discrimination is characteristic of *E. coli* and close relatives. Most other organisms use strand discontinuities and clamp orientation.
- **"MMR works equally well everywhere in the genome."** Efficiency varies with replication timing, chromatin state and sequence context.
- **"MMR loss simply raises mutation rates."** Loss also changes drug sensitivity, immune visibility and the recombination and repeat-expansion landscape, so its effects differ by context.
- **"MutS and MutL act only in replication error repair."** They also participate in meiosis, antibody diversification, anti-recombination and damage signaling.

**Conclusion**

Mismatch repair is the final replication fidelity checkpoint. A MutS-family sensor recognizes mismatches and small loops, an ATP-driven conformational change recruits MutL-family proteins, a strand-specific signal (Dam methylation in *E. coli*, nicks and PCNA orientation in eukaryotes) directs an incision on the new strand, and excision, resynthesis and ligation restore the correct sequence. This process improves replication accuracy by roughly two to three orders of magnitude. Its failure underlies Lynch syndrome and many sporadic cancers, causes microsatellite instability, alters responses to chemotherapy, and creates tumors that respond to immune checkpoint inhibitors. The same proteins also take part in meiotic recombination, immune diversification and, in some contexts, repeat expansion.

**Related Topics**

- Proofreading and DNA polymerase fidelity (exonuclease domains of Pol δ and Pol ε)
- Base excision repair and the repair of uracil and 8-oxoguanine
- Nucleotide excision repair
- Replication-coupled chromatin assembly and histone chaperones
- Polymerase proofreading-associated polyposis (POLE and POLD1 mutations)
- Lynch syndrome genetics, surveillance and genetic counseling
- Microsatellite instability testing and tumor mutation burden
- Immune checkpoint inhibitors in MMR-deficient cancers
- Meiotic recombination and crossover regulation (MutSγ, MutLγ)
- Somatic hypermutation and class-switch recombination
- Trinucleotide repeat expansion disorders
- Synthetic lethality in MSI cancers (WRN helicase)