## Primase and RNA Primers


### Overview

DNA polymerases cannot begin a new strand de novo. They extend only an existing 3'-hydroxyl group that is base-paired to a template. **Primase** is the specialized enzyme that solves this problem: it is a DNA-dependent RNA polymerase that synthesizes a short **RNA primer** on a single-stranded DNA template, providing the free 3'-OH that a DNA polymerase can extend. Primers are later removed and replaced with DNA, so they are temporary intermediates of replication.

Primase differs from the RNA polymerases of transcription in several ways. It acts on single-stranded DNA, produces very short products (typically under 15 nt, before extension by a DNA polymerase in eukaryotes), is not promoter-dependent in the transcriptional sense, and is tightly integrated into the replisome. The primase systems of bacteria, archaea, eukaryotes, and phages are structurally and evolutionarily distinct, but share the same logic: recognize a template site, synthesize a short RNA, and hand the primer to a DNA polymerase.

**Key Points**

- Primase synthesizes short RNA primers (about 8–12 nt in bacteria and eukaryotes before DNA extension) that supply a 3'-OH for DNA polymerases.
- Bacterial primase **DnaG** is a single-subunit enzyme of the **Toprim** fold superfamily, and it interacts transiently with the DnaB helicase.
- Eukaryotic primase is a heterodimer (**PriS/PRIM1** and **PriL/PRIM2**) that is part of a four-subunit **Pol α–primase** complex; it produces an RNA primer of roughly 7–10 nt, which Pol α extends with about 20 nt of DNA.
- Archaeal primase (**PriS/PriL**, also called the archaeo-eukaryotic primase, AEP) is related to the eukaryotic enzyme, and some AEPs also have DNA polymerase and repair functions.
- On the leading strand, priming is needed once per origin and fork, whereas on the lagging strand a primer is needed for every Okazaki fragment.
- Primers are removed by RNase H and 5'→3' exonucleases (Pol I in bacteria) or by RNase H2 and FEN1 (eukaryotes), and the gap is filled and ligated.
- Ribonucleotides left in DNA, and primer-related errors, are corrected by ribonucleotide excision repair and by nick-translation-coupled replacement of lower-fidelity DNA.
- Primase is a target for antibacterial and antiviral strategies, and defects in primer processing contribute to genome instability.

### Why Primers Are Required

DNA polymerases select the incoming dNTP in a tight active site that depends on a duplex primer–template junction. Starting synthesis from a single-stranded template would require the polymerase to position both the first nucleotide and the template base without the stabilizing contacts provided by a pre-existing duplex. RNA polymerases, in contrast, can initiate de novo.

Using an RNA primer offers a proposed benefit for accuracy [Inference: this is a widely discussed hypothesis rather than a proven necessity]. The start of a new strand is intrinsically error-prone, because there is no proofreading of the very first nucleotides. If the first stretch is RNA, it can be identified as "foreign" by its ribose sugar and removed, along with any initiation errors, during primer excision. In this way the cell can mark and remove the least accurate portion of each new strand.

| Requirement | Explanation |
| --- | --- |
| Free 3'-OH | Nucleophile for attack on the α-phosphate of the incoming dNTP |
| Base-paired primer | Positions the 3' terminus in the active site |
| Template | Specifies the sequence of the new strand |
| RNA identity of the primer | Marks the segment for later removal and replacement |

### Primase Mechanism

#### Chemistry

Primase catalyzes the same nucleotidyl transfer chemistry as other polymerases, using NTPs instead of dNTPs:

$$(\text{NMP})_n + \text{NTP} \rightarrow (\text{NMP})_{n+1} + \text{PP}_i$$

The 3'-OH of the nascent RNA attacks the α-phosphate of the incoming ribonucleoside triphosphate. Two divalent metal ions (typically Mg$^{2+}$ or, for some primases, Mn$^{2+}$) coordinate conserved acidic residues, in a mechanism analogous to other nucleotidyl transferases.

#### Initiation Is the Slow Step

Primer synthesis has two phases:

1. **Initiation:** formation of the first phosphodiester bond between two NTPs positioned on the template. This is kinetically unfavorable, because two nucleotides must be held together at the active site without a pre-existing primer. Initiation is usually the rate-limiting step.
2. **Elongation:** once a dinucleotide is formed, further extension is faster until the primer reaches the length at which synthesis ends or is handed off.

Primase typically uses a purine NTP at the 3' end of the first dinucleotide (often ATP or GTP) and prefers specific template trinucleotides for initiation, particularly in bacteria. Because initiation is costly, many primases hold the template and nascent primer in a way that favors **processive synthesis of a short primer** while limiting product length.

#### Length Counting

Primase products have a characteristic length. Eukaryotic primase synthesizes RNA of about 7–10 nt, whereas bacterial primase produces products of about 10–12 nt (the range varies with conditions and species). Two broad ideas explain how the length is controlled:

- **Intrinsic limit:** the enzyme becomes less processive as the primer lengthens, so synthesis terminates after a characteristic length.
- **Ruler or handoff mechanisms:** in eukaryotes, the large primase subunit (PriL) interacts with the 5' end of the primer, forming a "molecular ruler" that holds the primer 5' end while the catalytic subunit extends the 3' end, and also coordinates handoff to Pol α. In this view, the length at which handoff occurs defines the primer size [Inference: the details of the counting mechanism differ among primase systems and are still being refined].

### Bacterial Primase: DnaG

#### Structure

*E. coli* **DnaG** (about 65 kDa, encoded by *dnaG*) is a monomeric enzyme with three domains:

| Domain | Location | Function |
| --- | --- | --- |
| **N-terminal zinc-binding domain (ZBD)** | N terminus | Binds template DNA (a zinc ribbon fold), helps recognize priming sites |
| **RNA polymerase domain (RPD)** | Central | Catalytic **Toprim** fold with the conserved acidic residues coordinating metal ions |
| **C-terminal domain (DnaB-binding domain, CTD or helicase-binding domain)** | C terminus | Binds DnaB helicase; helical bundle that mediates interaction with the N-terminal domain of DnaB |

The Toprim fold is also found in topoisomerases, some nucleases, and the OLD-family and RecR proteins; it is a Rossmann-like fold that binds metal ions through DxD or related motifs. The bacterial primase is therefore unrelated to the eukaryotic primase.

#### Template Recognition

DnaG shows a sequence preference. *E. coli* DnaG starts primers at the central nucleotide of the template trinucleotide **5'-CTG-3'** (and CAG in other contexts), where the primer begins with pppAG opposite the T in the CTG sequence [Inference: the preference is statistical; initiation at other sequences occurs in vitro and in vivo]. The strong preference for such sequences is one reason that the frequency of priming in vivo is influenced by both template sequence and regulatory interactions with helicase and SSB.

#### Interaction with DnaB

DnaG is associated with the replisome via a weak, transient interaction with the hexameric helicase **DnaB**:

- Each DnaB hexamer can bind up to three DnaG molecules. The interaction is of low affinity (micromolar), which allows DnaG to associate and dissociate for each priming event.
- DnaB stimulates DnaG activity and also affects the primer length and the frequency of priming. In *E. coli*, a DnaB–DnaG interaction is thought to **regulate fragment size**: higher engagement increases priming frequency and shortens Okazaki fragments.
- The DnaB N-terminal domain tier faces the lagging-strand template, which positions the bound DnaG near the exposed lagging strand.

Some bacteria (for example, *Bacillus subtilis*, also *Staphylococcus aureus*) additionally use other proteins to modulate primase function (for example, DnaD and DnaB loader-related proteins at initiation, and an interaction between primase and the single-stranded DNA-binding protein SSB).

#### SSB's Role

SSB coats the lagging-strand template and also interacts with DnaG via its C-terminal tail, which helps recruit primase and contributes to primer handoff to the clamp loader (see below).

#### Primer Handoff to Pol III

After synthesizing the primer, DnaG must release it to the Pol III holoenzyme. The clamp loader (the **γ/τ complex**, with its χ subunit) binds SSB, and the χ–SSB interaction displaces primase from the primer terminus, which enables the clamp loader to load the β clamp and engage the Pol III core. Competition between primase and the clamp loader for the primer terminus is an important regulatory step.

### Eukaryotic Primase: The Pol α–Primase Complex

#### Composition

The eukaryotic replicative primase is part of a **four-subunit complex**:

| Subunit (human) | Yeast name | Mass (approx.) | Function |
| --- | --- | --- | --- |
| **POLA1** (p180) | Pol1 | 165–180 kDa | Catalytic DNA polymerase α subunit (family B), lacks proofreading |
| **POLA2** (p70) | Pol12 | About 70 kDa | B subunit; regulatory and scaffolding role |
| **PRIM1** (p49, PriS) | Pri1 | About 49 kDa | Small primase subunit with the catalytic site |
| **PRIM2** (p58, PriL) | Pri2 | About 58 kDa | Large primase subunit; contains an iron–sulfur cluster domain (CTD) that binds the primer–template and is essential for activity |

Structurally, the complex is flexible, with two modules (a primase module and a polymerase module) connected by the B subunit. A flexible, regulated "arm" arrangement lets the complex shuttle the primer between the primase active site and the Pol α active site [Inference: precise structural transitions have been described by cryo-EM and are still under refinement].

#### The Iron–Sulfur Cluster

The C-terminal domain of PriL contains a **[4Fe–4S] cluster**. It is required for efficient primer synthesis and plays a role in sensing or binding the primer–template. Studies suggest that redox changes in the cluster may influence DNA binding, which has led to proposals of redox-based regulation [Inference: biological relevance of redox regulation is under investigation].

#### Steps of Primer Synthesis

1. **Template binding.** PriL (the CTD with its Fe–S cluster) and PriS engage single-stranded template DNA.
2. **Dinucleotide formation.** PriS forms the first phosphodiester bond between two NTPs. This is the slow initiation step.
3. **RNA elongation.** The primase extends the RNA to about 7–10 nt while PriL grips the primer 5' end, which acts as a length-limiting ruler.
4. **Intramolecular handoff.** The RNA–DNA hybrid is transferred from the primase active site to the Pol α active site. The B subunit and the flexible linkers mediate this.
5. **DNA extension.** Pol α adds about 20 nt of DNA, generating a hybrid primer of roughly 30 nt (the total varies and is reported in the range of about 20–35 nt).
6. **Handoff to RFC and PCNA.** The clamp loader RFC displaces Pol α–primase, loads PCNA, and recruits Pol ε (leading strand) or Pol δ (lagging strand).

```mermaid
flowchart TD
    A["Pol alpha-primase binds ssDNA template"] --> B["PriS forms first phosphodiester bond (slow initiation)"]
    B --> C["RNA primer extended to about 7-10 nt; PriL holds 5' end"]
    C --> D["Primer handed to Pol alpha active site"]
    D --> E["Pol alpha adds about 20 nt DNA (no proofreading)"]
    E --> F["RFC displaces Pol alpha-primase and loads PCNA"]
    F --> G["Pol epsilon (leading) or Pol delta (lagging) extends primer"]
```

#### Recruitment to the Replisome

Pol α–primase is tethered to the replisome via **Ctf4** in budding yeast (and **AND-1/WDHD1** in humans), a trimeric hub that binds CMG helicase and multiple client proteins. This positions Pol α–primase near the fork and gives it access to exposed lagging-strand template. CST (CTC1–STN1–TEN1) and shelterin-associated proteins also recruit Pol α–primase for **C-strand fill-in** at telomeres.

#### Primase Initiation Frequency and Fragment Size

Unlike bacteria, where DnaB interaction directly tunes primer frequency, eukaryotic priming frequency is shaped by Pol α–primase recruitment, the length of exposed single-stranded DNA, and handoff dynamics. The resulting Okazaki fragment length (about 100–200 nt) correlates with nucleosome periodicity, which suggests links between chromatin and priming [Inference: the causal direction is not fully resolved].

#### Primase and Leading-Strand Priming

On the leading strand, Pol α–primase makes the initial primer at the origin. There is also evidence that leading-strand initiation after Pol α-primase handoff involves Pol δ extending the primer before Pol ε takes over, at least in some reconstituted yeast systems (the "polymerase switch" model) [Inference: the precise polymerase usage at initiation remains debated]. Repriming downstream of leading-strand lesions can be performed by **PrimPol** (see below) or by Pol α–primase.

### Archaeal and Other Primases

#### Archaeo-Eukaryotic Primase (AEP) Superfamily

Archaea use a heterodimeric primase related to PriS/PriL, often with a separate DNA polymerase for primer extension. The AEP superfamily includes:

| Enzyme | Organism | Notes |
| --- | --- | --- |
| PriS/PriL | Archaea | Heterodimeric; some PriS subunits show DNA polymerase, terminal transferase, and lesion-bypass activities in vitro |
| **PrimPol** | Humans and many eukaryotes | Single polypeptide; primase and DNA polymerase activities; repriming and TLS-like activity; has a zinc-finger domain |
| **Bacterial primase-polymerases (PolDom)** | Bacterial NHEJ systems (for example, LigD in *Mycobacterium*) | Gap filling at breaks |
| **Pol α primase catalytic subunit (PriS/PRIM1)** | Eukaryotes | Described above |

AEPs are evolutionarily distinct from the Toprim-based bacterial DnaG.

#### Phage and Plasmid Primases

| System | Primase | Features |
| --- | --- | --- |
| Bacteriophage **T7** | gp4 (helicase–primase) | Primase and helicase are domains of one polypeptide; recognizes 5'-GTC-3' and produces tetranucleotide primers (pppAC(C/A)(C/A)) |
| Bacteriophage **T4** | gp61 primase and gp41 helicase | The helicase and primase form a primosome; pentaribonucleotide primers |
| Phage **ϕX174** and others | Host DnaG with the PriA-dependent primosome | Uses host machinery |
| ColE1-type plasmids | **RNA II** transcript (not primase) | RNA polymerase transcribes an RNA that forms an R-loop and is cleaved by RNase H to prime Pol I |
| Rolling-circle plasmids | Host RNA polymerase or primases, with Rep initiators | Lagging-strand initiation from single-stranded origins |
| Herpesviruses (HSV-1) | UL5/UL8/UL52 helicase–primase complex | Target of helicase–primase inhibitors such as pritelivir [Unverified: clinical status varies] |

T7 gp4 is often used as a model for tight primase–helicase coordination, and its short tetraribonucleotide primers illustrate that primer length varies considerably among systems. Ribosomal RNA-independent alternative priming also occurs, as when RNA polymerase transcripts prime DNA synthesis from R-loops (a feature in some bacterial stable DNA replication, cSDR).

### Primer Features at a Glance

| Feature | Bacterial primase (DnaG) | Eukaryotic Pol α–primase | T7 gp4 |
| --- | --- | --- | --- |
| Fold of the catalytic domain | Toprim | AEP | Toprim |
| Oligomeric state | Monomer (functional with DnaB) | Four-subunit complex (PriS, PriL, Pol α, B subunit) | Hexamer (helicase–primase fusion) |
| RNA primer length | About 10–12 nt | About 7–10 nt | 4 nt (tetraribonucleotide) |
| DNA extension by the same complex | No | Yes, about 20 nt by Pol α | No |
| Template preference | 5'-CTG-3' (initiation opposite T, central nucleotide) | Weak sequence preference | 5'-GTC-3' |
| Interaction with helicase | Transient with DnaB (N-terminal domain) | Via Ctf4/AND-1 and CMG | Fused |
| Primer frequency (lagging strand) | One per about 1–2 kb | One per about 100–200 nt | Once per fragment |

### Primer Removal and Replacement

Because RNA primers are not permanent parts of the genome, they must be removed and replaced with DNA.

#### Bacteria

1. **Pol I**, using its **5'→3' exonuclease** and polymerase activities, performs **nick translation**: it removes ribonucleotides at the 5' end of the downstream fragment while extending the 3'-OH of the upstream fragment.
2. **RNase HI** can hydrolyze RNA hybridized to DNA, which reduces the RNA load that Pol I must remove (the last ribonucleotide at the RNA–DNA junction typically requires an additional activity).
3. **DNA ligase (LigA, NAD$^+$-dependent)** seals the remaining nick.

#### Eukaryotes

1. **Pol δ** extends the upstream Okazaki fragment and **displaces** the 5' end of the downstream fragment, creating a flap.
2. **RNase H2** (the major enzyme) can cleave within the RNA portion, leaving a single ribonucleotide at the junction. **FEN1** (flap endonuclease 1) cleaves the flap and removes the terminal ribonucleotide.
3. For **long flaps** (those that become coated by RPA, typically more than about 25–30 nt), the nuclease–helicase **Dna2** trims the flap before FEN1 completes the cut [Inference: the relative use of this long-flap pathway in vivo is debated].
4. **DNA ligase 1** (with PCNA) seals the nick.

```mermaid
flowchart TD
    A["Pol delta reaches downstream primer"] --> B["Strand displacement creates 5' flap containing RNA-DNA primer"]
    B --> C{"Flap length"}
    C -->|"Short"| D["FEN1 cleaves flap"]
    C -->|"Long, RPA-coated"| E["Dna2 trims flap, then FEN1 finishes"]
    D --> F["Gap filled by Pol delta"]
    E --> F
    F --> G["DNA ligase 1 seals nick"]
```

#### Quality Control of the Primer-Synthesized DNA

Pol α lacks proofreading, and its DNA segments contribute to a lower-fidelity part of the new strand. Nick translation by Pol δ and FEN1 is proposed to replace much of the Pol α-synthesized DNA, with mismatch repair also contributing. The extent to which Pol α-synthesized DNA persists in the genome remains an active research question [Inference: estimates vary among studies and organisms].

### Ribonucleotides in DNA and Related Genome Stability

Incorporation of single ribonucleotides into genomic DNA is common, because rNTP concentrations in cells exceed dNTP concentrations by large factors (often 10- to 100-fold or more). Replicative polymerases discriminate against rNTPs by a steric gate, but some errors persist.

| Issue | Description |
| --- | --- |
| **Ribonucleotide excision repair (RER)** | RNase H2 cleaves 5' of a single embedded ribonucleotide, and Pol δ/ε with FEN1 and ligase complete repair |
| **RNase H2 deficiency** | Causes accumulation of ribonucleotides in DNA, genome instability, and in humans is associated with **Aicardi–Goutières syndrome** (an inflammatory encephalopathy with elevated interferon signaling) |
| **Topoisomerase I processing** | Top1 can cleave at embedded ribonucleotides in RNase H2-deficient cells, which leads to 2'-3' cyclic phosphate ends and small deletions in repeated sequences |
| **Strand-specific mapping** | Patterns of ribonucleotide incorporation (for example, with polymerase variants) have been used to infer the strand usage of Pol ε and Pol δ |

Primer remnants are distinct from single embedded ribonucleotides, but both rely on RNase H2-dependent processing.

### Priming Beyond Standard Replication

#### Repriming and PrimPol

After a leading-strand polymerase stalls at a lesion, the replisome can reprime downstream, which leaves a single-stranded gap behind the fork that is filled later by translesion synthesis or template switching. In human cells, **PrimPol** (a primase–polymerase) can perform this repriming and can also act as a translesion polymerase for certain lesions [Inference: the relative contribution of PrimPol compared with Pol α–primase depends on lesion type and cell context]. PrimPol is recruited by RPA and interacts with ssDNA. In bacteria, DnaG can reprime on the leading strand when the DnaB helicase continues past a lesion.

#### Restart Primosomes

In *E. coli*, **PriA**, **PriB**, **PriC**, **DnaT**, **DnaC**, and **DnaB** assemble a **restart primosome** at stalled or collapsed forks away from the origin. PriA recognizes the fork structure, and this complex reloads DnaB, so DnaG can resume priming.

#### Telomere C-Strand Fill-In

At the end of linear chromosomes, telomerase extends the 3' G-rich strand. The complementary C-strand is filled in by **Pol α–primase** guided by the **CST** complex (CTC1–STN1–TEN1). This is one example of controlled priming in the absence of a replisome.

#### Mitochondrial DNA

Mitochondrial DNA replication uses **POLRMT** (the mitochondrial RNA polymerase) to synthesize primers at the origin of the heavy strand and for the light strand. A distinct primase–helicase, **PrimPol**, has also been reported in mitochondria, and **Twinkle** is the mitochondrial replicative helicase related to T7 gp4 (human Twinkle's primase activity is not apparent) [Inference: details of mtDNA priming remain under study].

#### Priming of Reverse Transcription

Retroviruses use a **host tRNA** (for example, tRNA$^{\text{Lys,3}}$ for HIV-1) as the primer for minus-strand DNA synthesis by reverse transcriptase. This is another example of RNA as the initiator of DNA synthesis, with no primase required.

### Quantitative Aspects

#### Primer Number

For a lagging strand of length $L$ with mean Okazaki fragment length $\ell$, the number of primers is approximately:

$$N_{\text{primers}} \approx \frac{L}{\ell}$$

Leading strands require only one primer per fork per initiation plus any repriming events.

#### RNA and Pol α DNA Content of the Genome

If every primer is an RNA of length $r$ followed by Pol α-synthesized DNA of length $d$, the fraction of newly synthesized lagging strand that is initially primer-derived is:

$$f_{\text{primer}} = \frac{r + d}{\ell}$$

For eukaryotes ($r \approx 10$ nt, $d \approx 20$ nt, $\ell \approx 150$ nt), $f_{\text{primer}} \approx 0.2$, so about 20% of each lagging-strand fragment is initially primer-derived (that is, 6–7% RNA and 13% Pol α DNA). The final fraction retained is lower, because much of this is replaced during maturation [Inference: values are order-of-magnitude estimates].

#### Priming Rate

The primer synthesis rate per fork is:

$$k_{\text{prime}} = \frac{v}{\ell}$$

where $v$ is the fork speed. In *E. coli* ($v \approx 1000$ nt/s, $\ell \approx 1500$ nt), $k_{\text{prime}} \approx 0.67\ \text{s}^{-1}$. In a human cell ($v \approx 25$ nt/s, $\ell \approx 150$ nt), $k_{\text{prime}} \approx 0.17\ \text{s}^{-1}$.

**Example**

The following Python script computes primer-related quantities. The inputs are illustrative approximations.

```python
def primer_stats(lagging_len_nt, frag_nt, fork_nt_per_s, rna_nt, polalpha_dna_nt=0):
    """Idealized primer statistics for one lagging strand.

    lagging_len_nt: total length of lagging strand synthesized (nt)
    frag_nt: mean Okazaki fragment length (nt)
    fork_nt_per_s: fork rate (nt/s)
    rna_nt: RNA primer length (nt)
    polalpha_dna_nt: DNA added by Pol alpha after the RNA (nt)
    """
    n_primers = lagging_len_nt / frag_nt
    rate = fork_nt_per_s / frag_nt
    rna_total = n_primers * rna_nt
    primer_fraction = (rna_nt + polalpha_dna_nt) / frag_nt
    return n_primers, rate, rna_total, primer_fraction

cases = {
    "E. coli (lagging strand, one fork)": dict(
        lagging_len_nt=2.32e6, frag_nt=1500, fork_nt_per_s=1000, rna_nt=11),
    "Human (1 Mb lagging strand, eukaryotic primase)": dict(
        lagging_len_nt=1e6, frag_nt=150, fork_nt_per_s=25, rna_nt=10, polalpha_dna_nt=20),
}

for name, kw in cases.items():
    n, r, rna, frac = primer_stats(**kw)
    print(name)
    print(f"  Primers needed      : {n:,.0f}")
    print(f"  Priming rate        : {r:.2f} per second")
    print(f"  Total RNA laid down : {rna:,.0f} nt")
    print(f"  Primer fraction     : {frac*100:.1f}% of each fragment")
```

**Output**

```text
E. coli (lagging strand, one fork)
  Primers needed      : 1,547
  Priming rate        : 0.67 per second
  Total RNA laid down : 17,017 nt
  Primer fraction     : 0.7% of each fragment
Human (1 Mb lagging strand, eukaryotic primase)
  Primers needed      : 6,667
  Priming rate        : 0.17 per second
  Total RNA laid down : 66,667 nt
  Primer fraction     : 20.0% of each fragment
```

The script assumes uniform fragment length. Real fragments follow a broad distribution, and the fork speed and fragment size vary with cell type and conditions.

### Methods for Studying Primase and Primers

| Method | Principle | Information obtained |
| --- | --- | --- |
| In vitro primase assay | Single-stranded template with radiolabeled NTPs; products resolved on denaturing gels | Activity, primer length, template preference |
| Coupled primase–polymerase assay | Pol α–primase with dNTPs and NTPs | Primer handoff and hybrid primer length |
| Filter-binding and fluorescence anisotropy | Measure DNA binding by primase domains | Binding affinities |
| Cryo-EM and X-ray crystallography | Structures of DnaG, Pol α–primase, T7 gp4, PrimPol | Active-site architecture, ruler mechanism, conformational change |
| Single-molecule fluorescence and force spectroscopy | Monitor priming and handoff in real time | Kinetics of initiation, DnaB–DnaG dynamics |
| Reconstituted replisome assays | Purified replisome proteins replicate defined templates | Fragment size, coupling to helicase |
| Okazaki fragment sequencing and 5' end mapping | Map starting positions of nascent fragments | Sequence preference and primer start sites in vivo |
| Ribonucleotide mapping (for example, HydEn-seq, emRiboSeq) | Detect embedded ribonucleotides | Primer remnants, RER activity, polymerase usage |
| Genetics of *dnaG*, *PRIM1/2*, *POLA1* alleles | Temperature-sensitive and separation-of-function mutants | Cellular roles and phenotypes |

### Clinical and Biological Relevance

| Topic | Connection |
| --- | --- |
| **Aicardi–Goutières syndrome** | Mutations in RNase H2 subunits impair ribonucleotide removal and trigger innate immune responses |
| **X-linked reticulate pigmentary disorder (XLPDR) and POLA1 variants** | Hypomorphic mutations in *POLA1* have been associated with developmental and immune phenotypes, including altered type I interferon signaling [Inference: mechanisms are still being clarified] |
| **PRIM1 and PRIM2** | Overexpression or dysregulation has been reported in some cancers [Unverified: causal role not established] |
| **Telomere biology and CST** | Mutations in CST components cause Coats plus syndrome and related telomere disorders, linked to defective C-strand fill-in |
| **Antibacterial development** | DnaG is a candidate target because it is essential and structurally distinct from human primases [Unverified: no DnaG-directed antibiotic is in clinical use] |
| **Antiviral therapy** | Herpesvirus helicase–primase inhibitors (such as pritelivir) block the viral primase complex |
| **Biotechnology** | Primase-based isothermal amplification methods, for example primase–polymerase systems for whole-genome amplification, and random hexamer primers (a synthetic substitute for natural primase products) are widely used |
| **Cancer chemotherapy** | Nucleoside analogs incorporated at primer ends can inhibit Pol α and other polymerases |

### Common Misconceptions

- **"Primase is the same as RNA polymerase."** Primase is a distinct enzyme from the multisubunit RNA polymerase of transcription. It is a specialized, low-processivity enzyme with unrelated structure (Toprim in bacteria; AEP in eukaryotes and archaea).
- **"The RNA primer stays in the DNA."** Primers are removed and replaced by DNA during maturation, and the nick is sealed by ligase.
- **"Primase makes the whole primer in eukaryotes."** In eukaryotes, primase makes only about 7–10 nt of RNA; Pol α then extends the primer with about 20 nt of DNA before handoff.
- **"Only the lagging strand needs primers."** The leading strand needs at least one primer per initiation event, and primers are also needed after repriming events and at stalled-fork restarts.
- **"All primases make primers of the same length."** Primer length varies: T7 gp4 makes tetraribonucleotides, bacterial DnaG makes roughly 10–12 nt, and eukaryotic primase about 7–10 nt before DNA extension.
- **"Primase has strong proofreading."** Primase and Pol α lack proofreading, and errors in primer-synthesized segments are handled by replacement and repair.
- **"DNA replication always requires a primase."** Some systems use RNA polymerase transcripts (ColE1 plasmids, R-loop priming), protein primers (terminal-protein priming in phage ϕ29 and adenovirus), or tRNA (retroviral reverse transcription).

### Practice Problems

**Example**

1. A lagging-strand template is 3 kb long and the Okazaki fragments average 1,500 nt in *E. coli*. How many primers are needed?
   - $3000/1500 = 2$ primers.
2. A eukaryotic fork moves at 25 nt/s and Okazaki fragments average 150 nt. How often must a primer be made?
   - $v/\ell = 25/150 \approx 0.17$ primers per second, or about one primer every 6 seconds.
3. Eukaryotic hybrid primers contain 10 nt of RNA and 20 nt of Pol α DNA. What fraction of a 150-nt Okazaki fragment is RNA, and what fraction is Pol α DNA?
   - RNA: $10/150 \approx 6.7\%$; Pol α DNA: $20/150 \approx 13.3\%$.
4. A *dnaG* temperature-sensitive mutant is shifted to the nonpermissive temperature. Predict the effect on DNA replication.
   - Lagging-strand priming fails, and in a strongly defective mutant, continued DNA synthesis stops because new primers cannot be made. Existing replication forks can continue only until the template runs out of primed sites.
5. Why does the removal of RNA primers require an enzyme with 5'→3' exonuclease or flap endonuclease activity?
   - The primer is at the 5' end of each downstream fragment, so removal must proceed from or near the 5' end. Ligation then requires a 5'-phosphate on the downstream DNA and a 3'-OH on the upstream DNA.
6. A researcher finds that an RNase H2-deficient cell line accumulates ribonucleotides in genomic DNA. Why does this occur?
   - RNase H2 initiates ribonucleotide excision repair. Without it, single ribonucleotides incorporated by replicative polymerases remain in the DNA, and some are processed by Topoisomerase I into lesions.
7. What is the evidence-based role of the iron–sulfur cluster in PriL?
   - It is required for efficient primer–template binding and primase activity. Its redox state may modulate DNA binding, although the physiological significance of this regulation is under study.
8. Explain how the χ–SSB interaction helps transfer a primer to Pol III in *E. coli*.
   - The χ subunit of the clamp loader binds SSB on the lagging-strand template. This contact helps displace primase from the primer terminus, so the clamp loader can load the β clamp and recruit the Pol III core.

### Quick Reference

| Question | Short answer |
| --- | --- |
| What does primase make? | A short RNA primer with a 3'-OH |
| Primase type in bacteria | DnaG (Toprim fold, monomer) |
| Primase type in eukaryotes | PriS/PriL (PRIM1/PRIM2) within the Pol α–primase complex (AEP fold) |
| Bacterial primer length | About 10–12 nt |
| Eukaryotic primer composition | About 7–10 nt RNA plus about 20 nt DNA from Pol α |
| Primers per lagging-strand fragment | One |
| Bacterial primase–helicase partner | DnaB (transient interaction) |
| Eukaryotic hub for Pol α–primase | Ctf4/AND-1 on CMG |
| Primer removal (bacteria) | Pol I (nick translation) and RNase HI |
| Primer removal (eukaryotes) | Pol δ displacement, FEN1, RNase H2, and Dna2 for long flaps |
| Nick sealing | LigA (bacteria) or ligase 1 (eukaryotes) |
| Repriming enzyme in humans | PrimPol (and Pol α–primase) |
| Disease linked to RNase H2 defects | Aicardi–Goutières syndrome |
| Alternative primer sources | RNA polymerase transcripts, tRNAs, protein primers |

**Conclusion**

Primase solves a fundamental constraint of DNA replication: polymerases need a primed 3'-OH, so a specialized RNA polymerase lays down short primers at origins, on every lagging-strand fragment, and during repriming and restart. Bacterial DnaG and eukaryotic Pol α–primase evolved from unrelated protein folds, but both rely on slow initiation, strict length control, and coordinated handoff to a clamp loader and a processive polymerase. Because RNA primers and the DNA made by Pol α are lower in fidelity or chemically distinct, cells remove and replace them through Pol I or Pol δ with FEN1, RNase H, Dna2, and ligase. Errors or deficiencies in these steps, as well as in ribonucleotide excision repair, are tied to genome instability, immune activation, and human disease.

**Related Topics**

- Replication fork architecture and the replisome
- Replicative helicases: DnaB and CMG
- Leading and lagging strands and Okazaki fragment synthesis
- DNA polymerases: Pol α, δ, ε, and Pol III
- Sliding clamps and clamp loaders (β clamp, PCNA, RFC, γ complex)
- Okazaki fragment maturation: FEN1, Dna2, RNase H2, and DNA ligases
- Ribonucleotide excision repair and RNase H2 biology
- PrimPol, repriming, and DNA damage tolerance
- Telomere replication, CST, and C-strand fill-in
- Restart primosomes (PriA, PriB, PriC, DnaT)
- Protein-primed and RNA-primed replication in viruses and plasmids
- Key references: Frick and Richardson (2001, *Annu. Rev. Biochem.*); Kuchta and Stengel (2010, *Biochim. Biophys. Acta*); Baranovskiy and Tahirov (2017, *J. Biol. Chem.*); Burgers and Kunkel (2017, *Annu. Rev. Biochem.*); Bell and Labib (2016, *Cold Spring Harb. Perspect. Biol.*)