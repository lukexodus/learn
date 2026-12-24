## Prokaryotic and Eukaryotic Replication Machinery


**Key Points**

- All cellular DNA replication follows the same logic. An **origin** is recognized, a **replicative helicase** is loaded and activated, a **primase** lays down RNA primers, a **processive polymerase** tethered to a **sliding clamp** extends them 5'→3', and the products are matured and ligated. Topology and termination are resolved by dedicated enzymes.
- Bacteria such as *Escherichia coli* usually replicate a single circular chromosome from one origin (*oriC*) with a compact, highly integrated replisome. Eukaryotes replicate multiple linear chromosomes from thousands of origins and must also copy chromatin, coordinate with the cell cycle, and handle chromosome ends.
- The core protein families are conserved between domains: ring-shaped AAA+ helicases (DnaB and MCM2-7), sliding clamps (β clamp and PCNA), clamp loaders (γ complex and RFC), and single-stranded DNA-binding proteins (SSB and RPA). Their specific components and regulation differ.
- The two replicative helicases are mechanistically distinct. Bacterial **DnaB** encircles the **lagging-strand** template and translocates 5'→3'. Eukaryotic **CMG** encircles the **leading-strand** template and translocates 3'→5'.
- Bacterial initiation is driven by a single initiator protein, **DnaA**. Eukaryotic initiation is split into two temporally separated steps, **licensing** (G1) and **firing** (S), which enforces once-per-cell-cycle replication.
- Eukaryotes use three main replicative polymerases: **Pol α–primase** (initiation of primers), **Pol ε** (generally the leading strand), and **Pol δ** (generally the lagging strand). Bacteria use one replicative polymerase, the **Pol III holoenzyme**, for both strands.

### Overview

**DNA replication** is the copying of a genome so that each daughter cell receives a complete copy. It is **semiconservative**: each daughter duplex contains one parental strand and one newly synthesized strand, a result established by the Meselson–Stahl density-gradient experiment. The machinery that performs this copying is called the **replisome**, a multiprotein assembly that moves along the DNA at each **replication fork**.

Several constraints shape every replication system:

- **Antiparallel strands.** The two parental strands run in opposite directions, so one nascent strand (the **leading strand**) is made continuously and the other (the **lagging strand**) is made as short **Okazaki fragments**.
- **5'→3' synthesis only.** DNA polymerases extend a primer 3'-OH using an incoming deoxynucleoside triphosphate (dNTP).
- **Primer dependence.** No replicative DNA polymerase can start a chain de novo, so a primase supplies RNA primers.
- **Processivity requirement.** A polymerase that dissociated after each few nucleotides would make replication impractically slow, so replicative polymerases are tethered to circular **sliding clamps** that encircle the DNA.
- **Topological stress.** Unwinding a helical duplex overwinds the DNA ahead of the fork and entangles the sister duplexes behind it. **Topoisomerases** are needed to relieve this.

A **replicon** is the unit of DNA replicated from a single origin. Bacterial chromosomes are typically single replicons, whereas a eukaryotic genome contains thousands of replicons.

### Comparative Landscape

| Feature | Bacteria (e.g., *E. coli*) | Eukaryotes (e.g., budding yeast, humans) |
| --- | --- | --- |
| Genome organization | Usually one circular chromosome in a nucleoid (some bacteria have linear or multiple chromosomes) | Multiple linear chromosomes packaged into nucleosomes |
| Genome size (examples) | ~4.6 Mb (*E. coli*) | ~12 Mb (*S. cerevisiae*); ~3.1 Gb haploid (human) |
| Origins | One (*oriC*), sequence-defined | ~400 in budding yeast; tens of thousands estimated in human cells |
| Origin recognition | DnaA binds DnaA boxes | ORC (origin recognition complex); sequence specificity varies widely between species |
| Fork speed | ~500–1,000 nt/s | Roughly 1–3 kb/min (~15–50 nt/s) |
| Okazaki fragment length | ~1,000–2,000 nt | ~100–200 nt |
| Cell-cycle coupling | Linked to growth rate and cell mass; overlapping rounds possible in fast growth | Strictly confined to S phase; once per cell cycle |
| Nucleosomes | Absent (nucleoid-associated proteins instead) | Present; must be disassembled and reassembled behind the fork |

Values vary by organism, growth condition, and measurement method.

### Initiation in Bacteria

In *E. coli*, the origin *oriC* is a region of about 245 base pairs that contains three kinds of elements:

- **DnaA boxes**, 9-nucleotide sequences (consensus approximately 5'-TTATCCACA-3') that bind the initiator protein DnaA. Five high-affinity boxes (R1–R5) are commonly described, along with additional lower-affinity sites.
- A **DNA unwinding element (DUE)**, an AT-rich region containing three 13-nucleotide repeats that melts readily.
- Binding sites for accessory DNA-bending proteins such as **IHF** and **Fis**, which modulate the architecture of the origin.

**Sequence of events:**

1. **DnaA-ATP** binds the DnaA boxes and assembles into an oligomer on *oriC*. Only the ATP-bound form is competent for initiation.
2. The DnaA oligomer, helped by IHF, bends and strains the DNA, which promotes melting of the DUE.
3. DnaA contacts the helicase loader complex **DnaB–DnaC**. DnaC (a related AAA+ protein) assists in opening the DnaB ring and placing it around single-stranded DNA. Two DnaB hexamers are loaded, one on each strand, to establish two oppositely directed forks.
4. DnaC hydrolyzes ATP and is released, which frees DnaB to translocate.
5. DnaB recruits the primase **DnaG** and the **Pol III holoenzyme**, forming two replisomes.

```mermaid
flowchart TD
    A["DnaA-ATP binds DnaA boxes in oriC"] --> B["DnaA oligomer bends oriC; IHF assists"]
    B --> C["AT-rich DUE melts into single strands"]
    C --> D["DnaB-DnaC complexes delivered to each strand"]
    D --> E["DnaC releases after ATP hydrolysis; DnaB encircles lagging-strand template"]
    E --> F["DnaG primase and Pol III holoenzyme recruited"]
    F --> G["Two bidirectional replisomes assembled"]
    G --> H["Re-initiation restrained: SeqA sequesters hemimethylated oriC; RIDA and DDAH lower DnaA-ATP"]
```

**Regulation of bacterial initiation:**

- **Active DnaA-ATP level.** The ratio of DnaA-ATP to DnaA-ADP tracks initiation capacity. **RIDA** (regulatory inactivation of DnaA, in which the Hda protein works with the DNA-loaded β clamp) and **DDAH** (the *datA* locus) convert DnaA-ATP to DnaA-ADP, while **DARS** sites help regenerate DnaA-ATP.
- **Sequestration.** The adenine methylase **Dam** methylates GATC sequences, which are abundant at *oriC*. After replication, the new *oriC* is **hemimethylated** and is bound by **SeqA**, which temporarily blocks re-initiation.
- **Growth-rate coupling.** In rich medium *E. coli* can divide faster than the roughly 40-minute time needed to copy its chromosome by starting new rounds before earlier ones finish (**multifork replication**). The precise trigger linking cell mass to initiation is debated, and the "initiation mass" idea is a model rather than a fully settled mechanism [Inference].

**Nomenclature note.** In other bacteria the names differ. For example, in *Bacillus subtilis* the replicative helicase is called DnaC and its loader is DnaI, assisted by DnaB and DnaD, so protein names must be read within the species context.

### Initiation in Eukaryotes

Eukaryotic initiation is divided into two non-overlapping phases that depend on the activity of cyclin-dependent kinases (CDKs), which are low in G1 and high in S, G2, and M.

#### Phase 1: Licensing (G1, low CDK)

**Licensing** loads an inactive helicase onto DNA at potential origins.

1. **ORC** (Orc1–6, a hexameric AAA+ complex) binds the origin. In budding yeast, ORC recognizes a defined **ARS consensus sequence (ACS)**, an element of about 11 base pairs within an autonomously replicating sequence. In metazoans, ORC shows little sequence specificity, and origin location is influenced by chromatin context, DNA structure, and transcription.
2. **Cdc6** joins ORC, and **Cdt1** delivers the **MCM2-7** helicase, a heterohexamer of six related AAA+ subunits (Mcm2, 3, 4, 5, 6, 7).
3. ATP hydrolysis drives the loading of MCM2-7 as a **head-to-head double hexamer** that encircles **double-stranded DNA**. This is an inactive form of the helicase, because MCM2-7 alone does not unwind DNA.

A licensed origin is called a **pre-replicative complex (pre-RC)**. Loading of more MCM than needed creates **dormant origins** that can fire if replication forks stall nearby.

#### Phase 2: Firing (S phase, high CDK and DDK)

**Firing** converts the loaded MCM double hexamer into two active, oppositely directed **CMG** helicases.

1. **DDK** (Dbf4-dependent kinase, Cdc7–Dbf4) phosphorylates MCM subunits.
2. **CDK** phosphorylates the firing factors **Sld3** and **Sld2** (budding yeast names). Their metazoan counterparts or functional relatives are **Treslin (with MTBP)** and **RecQL4**, while **Dpb11** corresponds to **TopBP1**.
3. These phosphorylations promote recruitment of **Cdc45** and the **GINS** complex (Sld5, Psf1, Psf2, Psf3), together with **Pol ε** and other factors such as **Mcm10**. The assembly of **Cdc45–MCM2-7–GINS** is the **CMG helicase**.
4. The two CMGs separate, with each encircling a single strand (steric exclusion of the other strand). They pass each other and move in opposite directions, melting the origin and establishing two forks. Details of the exact order of strand ejection and helicase passing continue to be refined.
5. **RPA** coats the exposed single-stranded DNA, and **Pol α–primase** begins priming.

```mermaid
flowchart TD
    subgraph Lic["Licensing in G1: low CDK"]
        A["ORC binds origin"] --> B["Cdc6 joins ORC"]
        B --> C["Cdt1 delivers MCM2-7"]
        C --> D["MCM2-7 double hexamer loaded on double-stranded DNA"]
    end
    subgraph Fire["Firing in S: high CDK and DDK"]
        E["DDK phosphorylates MCM"] --> F["Sld3 and Cdc45 recruited"]
        F --> G["CDK phosphorylates Sld3 and Sld2; Dpb11 bridges; GINS and Pol epsilon join"]
        G --> H["CMG helicase formed; origin melted"]
        H --> I["RPA, Pol alpha-primase, PCNA, Pol delta and Pol epsilon assemble"]
    end
    D --> E
```

#### Enforcing Once-Per-Cell-Cycle Replication

The same kinases that activate firing also prevent new licensing, so an origin cannot be relicensed after firing:

- CDK phosphorylates ORC, Cdc6, and (in yeast) MCM components, which blocks their licensing function through inactivation, degradation, or nuclear export.
- In metazoans, **geminin** binds and inhibits Cdt1, and Cdt1 is degraded in S phase in a PCNA-dependent process.
- Relicensing outside G1 can cause **rereplication** and genome instability.

### Replicative Helicases

| Property | DnaB (bacterial) | CMG (eukaryotic) |
| --- | --- | --- |
| Architecture | Homohexameric ring (DnaB) | Cdc45 + MCM2-7 (heterohexamer) + GINS |
| Translocation direction | 5'→3' | 3'→5' |
| Strand encircled | Lagging-strand template | Leading-strand template |
| Loader | DnaC (E. coli) | ORC–Cdc6–Cdt1, then DDK and CDK activation |
| Primase contact | Directly interacts with DnaG | Indirect, via Ctf4/AND-1 hub to Pol α–primase |
| Polymerase contact | Via τ subunit of Pol III | Pol ε binds the CMG directly |

Both helicases unwind DNA by a **steric exclusion** mechanism, in which one strand passes through the central channel of the ring and the other is excluded from it. Isolated helicases unwind DNA more slowly than the speed seen at a functioning fork, and coupling to the polymerase is generally reported to accelerate and stabilize unwinding [behavior varies with conditions and assay].

### Single-Stranded DNA-Binding Proteins

Single-stranded DNA (ssDNA) exposed at the fork is prone to forming secondary structures, to nuclease attack, and to reannealing. It is covered by:

- **SSB** in bacteria, a homotetramer that binds ssDNA cooperatively and also interacts with many replication and repair proteins through its flexible C-terminal tail.
- **RPA** in eukaryotes, a heterotrimer (RPA70, RPA32, RPA14) with multiple oligonucleotide-binding (OB) folds. RPA-coated ssDNA is also a signal that activates the ATR checkpoint kinase.

### Primases

| Property | Bacterial DnaG | Eukaryotic Pol α–primase |
| --- | --- | --- |
| Composition | Single polypeptide | Four subunits: Pol1/POLA1 (polymerase), Pol12/POLA2 (regulatory B subunit), Pri1/PRIM1 (small primase), Pri2/PRIM2 (large primase) |
| Product | RNA primer of roughly 10–12 nt | Hybrid primer: ~7–10 nt RNA followed by ~20 nt DNA |
| Regulation | Transient interaction with DnaB sets primer frequency | Recruited to fork via Ctf4 trimer (AND-1 in humans) |
| Proofreading | None (primer is later removed) | Pol α lacks a 3'→5' exonuclease; its DNA segment is error-prone and is removed with the primer |

Pol α–primase makes the primer for each Okazaki fragment and also primes the leading strand at the origin. A few other primase systems exist (for instance, PrimPol in eukaryotes for repriming past damage), but they are not the main replicative primases.

### Sliding Clamps and Clamp Loaders

A **sliding clamp** is a ring-shaped protein that encircles duplex DNA and slides freely along it, tethering polymerases and other proteins to the DNA.

| Property | Bacteria | Eukaryotes |
| --- | --- | --- |
| Clamp | β clamp (a dimer of DnaN subunits, forming a ring) | PCNA (a homotrimer, forming a ring) |
| Clamp loader | γ complex (also called the DnaX complex; in the Pol III holoenzyme, built from τ/γ, δ, δ', with ψ and χ) | RFC (RFC1–5 pentamer) |
| Loader mechanism | ATP-driven AAA+ pentamer that opens the clamp and places it at a primer–template junction | Same general logic |
| Alternative loaders/unloaders | — | Ctf18-RFC, Elg1-RFC (ATAD5), Rad24-RFC (loader of the 9-1-1 checkpoint clamp) |

**Details of the E. coli DnaX complex.** The *dnaX* gene produces two proteins: the full-length **τ** and a shorter **γ**. The γ form arises from a programmed ribosomal frameshift. τ includes extra C-terminal domains that bind the DnaB helicase and the polymerase cores, so τ acts as a scaffold of the holoenzyme.

**Clamp-interacting proteins.** PCNA and β clamp bind many partners through short motifs (for PCNA, the **PIP box**). Pol δ, FEN1, LIG1, CAF-1, and many repair factors all use PIP-type motifs and compete for the same clamp surface.

### DNA Polymerases

#### Bacterial Polymerases (E. coli)

| Polymerase | Gene(s) | Main role |
| --- | --- | --- |
| **Pol III** | *dnaE* (α), *dnaQ* (ε), *holE* (θ), plus accessory subunits | Replicative polymerase for both strands |
| **Pol I** | *polA* | Primer removal and gap filling by nick translation (5'→3' exonuclease + polymerase); some DNA repair |
| Pol II | *polB* | Repair and restart roles |
| Pol IV | *dinB* | Translesion synthesis; Y-family |
| Pol V | *umuDC* | Translesion synthesis; Y-family, induced by the SOS response |

**Pol III core.** The core is a **trimer of α (polymerase), ε (3'→5' proofreading exonuclease), and θ (stabilizer of ε)**. In the full holoenzyme, the τ scaffold holds multiple cores together. Biochemical and single-molecule studies support up to three cores per holoenzyme, with cores able to exchange dynamically, though the number engaged at any moment may vary. With a β clamp, Pol III is highly processive (tens of kilobases or more in vitro) and synthesizes at roughly 1,000 nt/s.

#### Eukaryotic Polymerases

| Polymerase | Subunits (yeast names; human in parentheses) | Main role |
| --- | --- | --- |
| **Pol α–primase** | Pol1 (POLA1), Pol12 (POLA2), Pri1 (PRIM1), Pri2 (PRIM2) | Synthesizes the RNA–DNA primer; low processivity and no proofreading |
| **Pol δ** | Pol3 (POLD1, catalytic), Pol31 (POLD2), Pol32 (POLD3); POLD4 in mammals | Lagging-strand synthesis; Okazaki fragment maturation; repair synthesis; proofreading exonuclease |
| **Pol ε** | Pol2 (POLE, catalytic), Dpb2 (POLE2), Dpb3 (POLE3), Dpb4 (POLE4) | Generally leading-strand synthesis; proofreading exonuclease; binds the CMG helicase |
| Pol γ | POLG, POLG2 | Mitochondrial DNA replication |
| Translesion polymerases | Pol η, Pol ι, Pol κ, Rev1, Pol ζ (Rev3–Rev7) | Bypass of DNA lesions; lower fidelity |

Pol α, Pol δ, and Pol ε are all **B-family** polymerases. The catalytic subunit of Pol ε is unusually large and contains a second, inactive polymerase-like domain, and a region of the enzyme confers intrinsic processivity that is further enhanced by PCNA.

#### Division of Labor at the Eukaryotic Fork

The consensus model is the following:

- **Pol α–primase** starts each strand by making a short RNA–DNA primer.
- **RFC** loads PCNA onto the primer, and a **polymerase switch** replaces Pol α with a high-processivity polymerase.
- **Pol ε** extends the **leading strand** and **Pol δ** extends the **lagging strand**.

This assignment is supported by genetic and biochemical evidence, notably by the distinct mutational signatures of polymerase-mutant strains mapping to opposite strands. It remains an active research area, and some studies suggest that Pol δ can also contribute to leading-strand synthesis, at least in initiation or under some conditions [model details may vary].

### Replisome Architecture

The SVG below compares the bacterial and eukaryotic replisomes schematically.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 580" width="900" height="580" role="img" aria-label="Bacterial versus eukaryotic replisome architecture (svg_diagram)">
<title>Bacterial vs. Eukaryotic Replisome Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="580" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Bacterial vs. Eukaryotic Replisome Architecture (svg_diagram)</text>
<rect x="20" y="45" width="410" height="515" rx="14" fill="#f5f7fb" stroke="#9aa7c0" stroke-width="2" />
<rect x="470" y="45" width="410" height="515" rx="14" fill="#fbf7f0" stroke="#c0a77a" stroke-width="2" />
<text x="225" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Bacterial replisome (E. coli)</text>
<ellipse cx="225" cy="125" rx="85" ry="24" fill="#fff3c4" stroke="#b58900" stroke-width="2" />
<text x="225" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">DnaB helicase (5'→3')</text>
<line x1="310" y1="125" x2="335" y2="125" stroke="#444444" stroke-width="2" />
<rect x="335" y="108" width="85" height="34" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="377" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">DnaG primase</text>
<line x1="225" y1="149" x2="225" y2="185" stroke="#444444" stroke-width="2" />
<rect x="95" y="185" width="260" height="40" rx="6" fill="#dbe8fb" stroke="#1f5fbf" stroke-width="2" />
<text x="225" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">τ scaffold + γ-complex clamp loader</text>
<line x1="160" y1="225" x2="125" y2="275" stroke="#444444" stroke-width="2" />
<line x1="290" y1="225" x2="325" y2="275" stroke="#444444" stroke-width="2" />
<rect x="40" y="275" width="170" height="50" rx="6" fill="#dbe8fb" stroke="#1f5fbf" stroke-width="2" />
<text x="125" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pol III core + β clamp</text>
<text x="125" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">leading strand</text>
<rect x="240" y="275" width="170" height="50" rx="6" fill="#dbe8fb" stroke="#1f5fbf" stroke-width="2" />
<text x="325" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pol III core + β clamp</text>
<text x="325" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">lagging strand</text>
<line x1="325" y1="325" x2="325" y2="355" stroke="#444444" stroke-width="2" />
<rect x="240" y="355" width="170" height="34" rx="6" fill="#fde2e0" stroke="#c0392b" stroke-width="2" />
<text x="325" y="376" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Pol I, RNase H, LigA</text>
<line x1="325" y1="389" x2="325" y2="410" stroke="#444444" stroke-width="2" />
<rect x="240" y="410" width="170" height="34" rx="6" fill="#eeeeee" stroke="#666666" stroke-width="2" />
<text x="325" y="431" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">SSB on lagging ssDNA</text>
<rect x="40" y="410" width="170" height="34" rx="6" fill="#eeeeee" stroke="#666666" stroke-width="2" />
<text x="125" y="431" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Gyrase / Topo IV</text>
<text x="225" y="530" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Single origin (oriC); ~1000 nt/s per fork</text>
<text x="675" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Eukaryotic replisome (yeast / human)</text>
<ellipse cx="675" cy="125" rx="95" ry="24" fill="#fff3c4" stroke="#b58900" stroke-width="2" />
<text x="675" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">CMG helicase (3'→5')</text>
<line x1="675" y1="149" x2="675" y2="185" stroke="#444444" stroke-width="2" />
<rect x="545" y="185" width="260" height="40" rx="6" fill="#dbe8fb" stroke="#1f5fbf" stroke-width="2" />
<text x="675" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Fork protection complex (Mrc1, Tof1–Csm3)</text>
<line x1="610" y1="225" x2="575" y2="275" stroke="#444444" stroke-width="2" />
<line x1="740" y1="225" x2="785" y2="275" stroke="#444444" stroke-width="2" />
<rect x="490" y="275" width="170" height="50" rx="6" fill="#dbe8fb" stroke="#1f5fbf" stroke-width="2" />
<text x="575" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pol ε + PCNA</text>
<text x="575" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">leading strand</text>
<rect x="700" y="275" width="170" height="50" rx="6" fill="#dbe8fb" stroke="#1f5fbf" stroke-width="2" />
<text x="785" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pol δ + PCNA</text>
<text x="785" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">lagging strand</text>
<line x1="575" y1="325" x2="575" y2="355" stroke="#444444" stroke-width="2" />
<rect x="490" y="355" width="170" height="34" rx="6" fill="#dbe8fb" stroke="#1f5fbf" stroke-width="2" />
<text x="575" y="376" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">RFC loads PCNA</text>
<line x1="785" y1="325" x2="785" y2="355" stroke="#444444" stroke-width="2" />
<rect x="700" y="355" width="170" height="34" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="785" y="376" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Ctf4 hub + Pol α–primase</text>
<line x1="785" y1="389" x2="785" y2="410" stroke="#444444" stroke-width="2" />
<rect x="700" y="410" width="170" height="34" rx="6" fill="#eeeeee" stroke="#666666" stroke-width="2" />
<text x="785" y="431" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">RPA on lagging ssDNA</text>
<rect x="490" y="410" width="170" height="34" rx="6" fill="#eeeeee" stroke="#666666" stroke-width="2" />
<text x="575" y="431" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Top1 / Top2</text>
<line x1="785" y1="444" x2="785" y2="455" stroke="#444444" stroke-width="2" />
<rect x="700" y="455" width="170" height="34" rx="6" fill="#fde2e0" stroke="#c0392b" stroke-width="2" />
<text x="785" y="476" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">FEN1, Dna2, LIG1</text>
<text x="675" y="530" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Many origins; ~15–50 nt/s per fork</text>
</svg>

**Bacterial replisome organization.** The Pol III holoenzyme is tied to DnaB through the τ subunit of the clamp loader. Because the lagging-strand polymerase must synthesize in the direction opposite to fork movement, the lagging-strand template forms a **loop** that grows as the fork advances and collapses when the polymerase releases a completed fragment and re-engages a new primer closer to the fork. This is the **trombone model**. The replisome maintains a coordinated pace between strands, and single-molecule studies indicate the replisome is more dynamic than a rigid assembly, with polymerase exchange occurring during synthesis.

**Eukaryotic replisome organization.** The core of the replisome progression complex is CMG with associated factors:

- **Pol ε** binds the C-terminal face of the MCM ring, near the leading-strand template exit.
- The **Ctf4** trimer (AND-1 in humans) forms a hub that links CMG to **Pol α–primase** and other proteins, which positions the primase at the fork.
- The **fork protection complex** (Mrc1 with Tof1–Csm3 in yeast; Claspin with Timeless–Tipin in metazoans) stabilizes the fork, promotes normal fork speed, and mediates checkpoint signaling.
- **Pol δ** works on the lagging strand with a PCNA clamp loaded by RFC.

Structural and single-molecule work continues to refine this picture, and the arrangement of lagging-strand components around the fork is an active area of study.

### Lagging-Strand Coordination and Maturation

On the lagging strand each Okazaki fragment is primed, extended, trimmed of its primer, and joined to the preceding fragment. Briefly, the maturation chemistry differs between domains:

- **Bacteria.** Pol I uses its 5'→3' exonuclease and polymerase activities (nick translation), with RNase H assisting in RNA removal. **LigA**, an NAD⁺-dependent DNA ligase, seals the nick.
- **Eukaryotes.** Pol δ displaces the 5' end of the downstream fragment into a **flap**, which is cleaved by **FEN1** (and by **Dna2** for long flaps bound by RPA). **LIG1**, an ATP-dependent ligase, seals the nick. **RNase H2** also contributes to RNA removal.

A **nick** is a break with a 3'-OH and an adjacent 5'-phosphate in a duplex, and DNA ligase can seal only nicks, not gaps or flaps.

### Topological Management

Unwinding at the fork produces **positive supercoils** ahead of the fork. Fork rotation can also drive intertwining (precatenanes) behind the fork.

| Enzyme | Type | Action |
| --- | --- | --- |
| **DNA gyrase** (GyrA2GyrB2) | Bacterial type II topoisomerase | Introduces negative supercoils using ATP; relieves positive supercoils ahead of the fork |
| **Topoisomerase IV** | Bacterial type II topoisomerase | Decatenates interlinked daughter chromosomes after replication |
| **Topoisomerase I** (eukaryotic Top1) | Type IB | Single-strand nicking and rotation; relieves supercoils |
| **Topoisomerase II** (Top2/TOP2A, TOP2B) | Eukaryotic type II | Double-strand passage; relieves supercoils and decatenates sister chromatids |

### Termination

#### Bacterial Termination

In *E. coli*, the termination region lies opposite *oriC*. About ten **Ter** sites (TerA–J) are bound by the protein **Tus**. A Tus–Ter complex blocks the DnaB helicase from one direction but not the other (a **polar** or direction-dependent block), and the sites are arranged so that they form a **replication fork trap**, which causes the two forks to meet within the terminus region. After forks converge:

1. Remaining unreplicated DNA is completed and the replisomes disassemble.
2. The two daughter circles are often interlinked (**catenated**), and **Topo IV** separates them.
3. If recombination has produced a **chromosome dimer**, the **XerC/XerD** recombinases at the ***dif*** site, assisted by the **FtsK** translocase, resolve it to monomers.

Not all bacteria have a Tus–Ter system, and many replicate with forks that meet without a specialized trap.

#### Eukaryotic Termination

Forks from adjacent origins converge anywhere between origins, because there are no dedicated termination sites. Converging forks must:

1. Complete synthesis of the final stretches of DNA.
2. **Disassemble the CMG helicase.** CMG is **ubiquitylated** on its Mcm7 subunit (by SCF-Dia2 in budding yeast and CUL2-LRR1 in metazoans) and extracted from chromatin by the **p97/Cdc48** segregase. In metazoans, a backup mitotic pathway involving the ubiquitin ligase TRAIP has been described.
3. **Resolve topological links** between sister chromatids by Top2 before or during mitosis.

### Linear Chromosomes and Telomeres

Linear chromosomes pose the **end-replication problem**: after the terminal RNA primer on the lagging strand is removed, the 3' overhang of the template cannot be fully copied by polymerase, so the chromosome would shorten each round. Eukaryotes solve this with **telomerase**, a ribonucleoprotein containing a catalytic reverse transcriptase subunit (TERT) and a template-containing RNA (TER or TERC), which extends the 3' end of the telomere. Circular bacterial chromosomes do not have this problem, although some bacteria with linear chromosomes (such as *Borrelia* and *Streptomyces*) have evolved their own telomere-resolution systems.

### Replication in the Context of Chromatin

In eukaryotes, the fork must pass through nucleosomes, and the epigenetic information they carry must be reestablished on both daughter strands.

- **Parental histone recycling.** Parental H3–H4 histones are displaced ahead of the fork and redeposited on the nascent strands. The MCM2 subunit of the helicase binds H3–H4, and the Pol ε subunits Dpb3–Dpb4 and Pol α contribute to histone transfer to the leading and lagging strands respectively. The exact mechanisms are under active study.
- **New histone deposition.** The histone chaperone **CAF-1** binds PCNA and deposits newly synthesized H3–H4 onto the new DNA, supported by chaperones such as ASF1. H2A–H2B dimers are also redeposited.
- **Sister chromatid cohesion.** Cohesion between sisters is established during S phase through factors such as Ctf18-RFC and the acetyltransferase Eco1 (ESCO1/ESCO2 in humans).
- **Replication timing.** Euchromatic, gene-rich regions generally replicate early and heterochromatic regions late, although this is a statistical tendency with many exceptions.

Bacteria have no nucleosomes. Their chromosome is compacted by nucleoid-associated proteins and supercoiling, and the replisome moves through this environment without a comparable histone-recycling problem.

### Regulation and Checkpoints

| Level | Bacteria | Eukaryotes |
| --- | --- | --- |
| Initiation control | DnaA-ATP levels; SeqA sequestration; growth-rate coupling | Licensing in G1 and firing in S; CDK, DDK; Cdt1 degradation; geminin |
| Origin usage | Single origin fires once per cycle | Origins fire in a temporal program across S phase; dormant origins backup |
| Damage and stress response | SOS response (LexA/RecA) induces translesion polymerases and other repair genes | **ATR–Chk1** (Mec1–Rad53 in yeast) S-phase checkpoint slows origin firing, stabilizes forks, and promotes dNTP supply |
| Nucleotide supply | Ribonucleotide reductase regulation | Ribonucleotide reductase regulation and checkpoint-induced upregulation of dNTP pools |

### Fork Stalling and Restart

Forks can stall at DNA lesions, tightly bound proteins, or secondary structures.

- **Bacteria.** The **PriA** protein, with PriB, DnaT, and PriC, recognizes stalled forks and reloads DnaB onto the lagging-strand template, restarting replication without the need for DnaA.
- **Eukaryotes.** ATR-dependent signaling stabilizes forks, and options include fork reversal, repriming by Pol α or PrimPol, translesion synthesis, template switching, and homologous recombination–based restart. Dormant origins provide additional backup.

### Archaeal and Viral Systems

**Archaea.** Most archaeal replication proteins resemble their eukaryotic counterparts rather than the bacterial ones. They typically use an Orc1/Cdc6-type initiator, an MCM helicase with GINS and a Cdc45-related protein, PCNA, RFC, FEN1, and a DNA primase, with B-family or D-family polymerases. They have one to a few origins. This is the basis for using archaea as simplified models of the eukaryotic core machinery.

**Viral models.** Viral replication systems have been central to dissecting machinery:

- **Bacteriophage T7** uses a gene 4 protein that combines helicase and primase, a gene 5 polymerase with host **thioredoxin** as a processivity factor, and gene 2.5 as an SSB.
- **Bacteriophage T4** uses gp41 (helicase), gp61 (primase), gp43 (polymerase), gp45 (clamp), gp44/62 (clamp loader), and gp32 (SSB), a system with clear parallels to the eukaryotic one.
- **SV40** uses its large T antigen as the origin-binding protein and helicase while recruiting the host's eukaryotic polymerases and accessory factors.

### Master Comparison Table

| Function | Bacteria (*E. coli*) | Eukaryotes |
| --- | --- | --- |
| Origin recognition | DnaA at *oriC* | ORC with Cdc6 |
| Helicase loader | DnaC | Cdc6 + Cdt1 |
| Replicative helicase | DnaB (5'→3', lagging template) | CMG (3'→5', leading template) |
| Helicase activation | DnaB released from DnaC; DnaA-dependent origin melting | DDK + CDK; Sld3/Sld2/Dpb11 (Treslin/MTBP, RecQL4, TopBP1) |
| SSB | SSB tetramer | RPA |
| Primase | DnaG | Pol α–primase |
| Clamp | β clamp | PCNA |
| Clamp loader | γ complex | RFC |
| Leading-strand polymerase | Pol III | Pol ε |
| Lagging-strand polymerase | Pol III | Pol δ |
| Primer removal | Pol I (5'→3' exonuclease), RNase H | FEN1, Dna2, RNase H2 |
| Ligase | LigA (NAD⁺) | LIG1 (ATP) |
| Topoisomerases | Gyrase, Topo IV | Top1, Top2 |
| Termination | Tus–Ter (some species); Topo IV; XerCD/FtsK | Converging forks; CMG ubiquitylation and p97 extraction; Top2 |
| Chromatin handling | Not applicable (no nucleosomes) | Histone recycling, CAF-1, ASF1; cohesion establishment |
| Cell-cycle control | DnaA activity, SeqA, growth-rate coupling | Licensing/firing, CDK, DDK, geminin, ATR checkpoint |

### Quantitative Perspective

If a genome of length $L$ (in base pairs) is replicated from $N$ origins firing simultaneously, with each origin producing two forks that move at speed $v$ (in nucleotides per second), the minimal time to copy the genome is:

$$t_{\min} = \frac{L}{2Nv}$$

This is a lower bound. Real replication takes longer because origins fire asynchronously throughout S phase, forks pause, and fork speed varies.

**Example**

```python
def min_replication_time(genome_bp, n_origins, fork_speed_nt_per_s):
    forks = 2 * n_origins
    return genome_bp / (forks * fork_speed_nt_per_s)

# Illustrative values (order-of-magnitude, not measured constants)
systems = {
    "E. coli (1 origin, ~1000 nt/s)": (4_640_000, 1, 1000),
    "S. cerevisiae (~400 origins, ~30 nt/s)": (12_100_000, 400, 30),
    "Human diploid (~50,000 origins, ~25 nt/s)": (6_400_000_000, 50_000, 25),
}

for name, (bp, n, v) in systems.items():
    t = min_replication_time(bp, n, v)
    print(f"{name}: {t:,.0f} s ({t / 60:.1f} min)")
```

**Output**

```plaintext
E. coli (1 origin, ~1000 nt/s): 2,320 s (38.7 min)
S. cerevisiae (~400 origins, ~30 nt/s): 504 s (8.4 min)
Human diploid (~50,000 origins, ~25 nt/s): 2,560 s (42.7 min)
```

The *E. coli* result is close to the roughly 40-minute chromosome replication time observed at 37 °C. For eukaryotes the calculated values are far shorter than the real S phase, which lasts about 20 to 40 minutes or more in yeast and typically several hours in human cells (often roughly 6–10 hours). This difference reflects the temporal program of origin firing, where origins are activated in waves rather than all at once. Origin numbers for human cells are estimates and vary with cell type and method.

### Experimental Approaches and Inhibitors

**Experimental approaches:**

- **Density-gradient labeling (Meselson–Stahl).** Heavy-isotope labeling and ultracentrifugation demonstrated semiconservative replication.
- **DNA fiber and molecular combing assays.** Cells are sequentially pulse-labeled with two thymidine analogs (such as CldU and IdU), and labeled tracts are visualized on single DNA molecules to measure fork speed, origin spacing, and fork asymmetry.
- **Nucleoside-analog labeling.** BrdU or EdU incorporation marks cells and genomic regions in S phase.
- **In vitro reconstitution.** Purified-protein systems have reconstituted bacterial replication from *oriC* and eukaryotic origin licensing and firing from yeast proteins, which allows each factor to be tested.
- **Structural biology.** X-ray crystallography and cryo-EM have resolved clamp–loader–clamp complexes, MCM double hexamers, CMG–polymerase assemblies, and polymerase ternary complexes.
- **Single-molecule imaging.** Fluorescence and optical or magnetic tweezers methods observe polymerase exchange, helicase stepping, and replisome dynamics in real time.
- **Genome-wide methods.** Origin-mapping and replication-timing methods (such as nascent-strand sequencing, Okazaki fragment sequencing, and sort-seq) locate origins and replication timing across genomes.

**Commonly used inhibitors:**

| Agent | Target | Effect |
| --- | --- | --- |
| Aphidicolin | B-family replicative polymerases (Pol α, δ, ε) | Blocks eukaryotic replication |
| Hydroxyurea | Ribonucleotide reductase | Depletes dNTP pools and slows forks |
| Fluoroquinolones (e.g., ciprofloxacin) | Bacterial gyrase and Topo IV | Trap cleavage complexes and cause lethal DNA breaks; used as antibiotics |
| Novobiocin | GyrB ATPase site | Inhibits gyrase |
| Camptothecin | Eukaryotic Top1 | Traps Top1–DNA complexes; basis for some anticancer drugs |
| Etoposide | Eukaryotic Top2 | Traps Top2–DNA complexes; used in chemotherapy |

### Common Misconceptions

- **"Bacteria and eukaryotes use the same polymerases."** They do not. Bacteria use Pol III for both strands, while eukaryotes use distinct polymerases for priming, leading, and lagging strands.
- **"Both replicative helicases move on the same strand."** DnaB encircles the lagging-strand template (5'→3'), while CMG encircles the leading-strand template (3'→5').
- **"Licensing means the helicase is active."** Loaded MCM2-7 double hexamers are inactive until activated by DDK and CDK during S phase and assembled into CMG.
- **"Replication always starts from one place."** This is true of most bacterial chromosomes but not of eukaryotes, where thousands of origins fire across S phase.
- **"Eukaryotic origins are defined by a sequence everywhere."** Budding yeast origins have a defined consensus, but metazoan origin selection is largely sequence-independent and is shaped by chromatin and other features.
- **"The leading strand needs no primer."** It needs at least one primer at the origin, and priming can recur after fork stalling.
- **"A single fixed number of polymerases operates at each fork."** Polymerase composition at forks is dynamic, with exchange and, in bacteria, the possibility of multiple cores per holoenzyme.

**Conclusion**

Prokaryotic and eukaryotic replication machineries solve the same set of problems with a shared architecture: a ring-shaped helicase that unwinds DNA, SSB or RPA that protects single strands, a primase that starts nascent strands, clamp-tethered high-processivity polymerases, and enzymes that resolve topology and complete termination. Bacteria accomplish this with a compact system centered on DnaA, DnaB, and the Pol III holoenzyme. Eukaryotes use a more elaborate system built around ORC, MCM2-7, CMG, and a division of labor among Pol α, Pol ε, and Pol δ, with additional layers for licensing, checkpoint control, chromatin duplication, and telomere maintenance. Understanding both systems explains how genomes are copied accurately, once per cell cycle, and how the same machinery is exploited by antibiotics and anticancer drugs.

**Related Topics**

- DnaA structure, *oriC* architecture, and bacterial replication initiation control
- MCM2-7 loading, ORC structure, and the licensing checkpoint
- CMG helicase structure and mechanism
- Pol III holoenzyme and trombone model dynamics
- Pol δ and Pol ε division of labor and mutational signatures
- Clamp loader mechanism of RFC and the γ complex
- Okazaki fragment maturation and DNA ligase
- Replication proofreading and fidelity
- Replication fork stalling, fork reversal, and restart
- S-phase checkpoint (ATR–Chk1) signaling
- Replication timing programs and origin mapping
- Chromatin replication and histone chaperones
- Telomere replication and telomerase
- Topoisomerases as drug targets
- Archaeal replication and viral replication models