## Bacteriophages


**Scope note:** The mechanisms below are well established for the classic model phages (T4, T7, λ, M13, ΦX174, MS2, φ6) and for common host bacteria such as *Escherichia coli*. Phage biology is extremely diverse, so receptor use, burst size, timing, and regulation vary by phage, host, strain, temperature, and growth medium. Numerical values are approximate unless stated otherwise. Statements about clinical use, regulatory status, and the number of known defense systems change quickly, and those are labeled where they are uncertain.

---

### Learning Roadmap and Prerequisites

We need the following building blocks first, because a phage infection is a story about a virus meeting the bacterial cell envelope, hijacking bacterial machinery, and being countered by bacterial defenses. Each has a short refresher.

| Prerequisite | Concise refresher |
| --- | --- |
| **Bacterial cell envelope** | Gram-negative bacteria have an inner membrane, a thin **peptidoglycan** layer, and an **outer membrane** carrying **lipopolysaccharide (LPS)** and porins. Gram-positive bacteria lack an outer membrane but have a thick peptidoglycan wall with **teichoic acids**. Some bacteria add a polysaccharide **capsule**. |
| **Surface appendages** | **Pili** (thin protein filaments, for example the F pilus used in conjugation) and **flagella** (rotating filaments for swimming) project from the cell and can serve as phage receptors. |
| **Gene expression machinery** | RNA polymerase with a **sigma factor** finds promoters and transcribes genes. Ribosomes translate mRNA. Phages use the host's ribosomes and amino acids and often modify host RNA polymerase. |
| **Virion structure** | A **virion** is the infectious particle: a protein **capsid** enclosing the genome. A phage is a virus that infects bacteria (or archaea). |
| **Baltimore classes** | A scheme that groups viruses by how the genome becomes mRNA. Class I is dsDNA, Class II ssDNA, Class III dsRNA, and Class IV (+)ssRNA. These four classes include phages. |
| **Restriction–modification (R-M)** | Bacteria carry **restriction endonucleases** that cut DNA at specific sequences and **methyltransferases** that methylate the host's own sites to protect them. Unmethylated foreign DNA is cut. |
| **Recombination and horizontal gene transfer** | DNA can move between cells without reproduction (transformation, conjugation, **transduction**). Recombination joins DNA segments, including at specific **attachment (att) sites**. |
| **Repressors and operons** | A **repressor** protein binds DNA to block transcription of a gene set. Regulatory proteins can bind cooperatively and switch between stable states. |
| **Counting infectious particles** | A **plaque** is a clear zone in a bacterial lawn created by phage killing. A **plaque-forming unit (PFU)** is one infectious particle that produces a plaque. **Multiplicity of infection (MOI)** is the ratio of phage particles to bacterial cells. |

**Checkpoint (before continuing):** Can you explain why a phage needs a *specific receptor* on the bacterial surface and what the consequence is for its host range? If not, reread the envelope and appendage rows. The specificity of this first step shapes ecology, therapy, and the evolutionary arms race described below.

---

### Concrete Starting Point: A Plaque on a Lawn

Start with a specific experiment, then extract principles.

**Example:** *E. coli* is mixed with molten soft agar (about 0.5% agar) and poured over a plate of nutrient agar. The cells grow into a uniform cloudy **lawn**. A few microliters of a dilution of phage T4 are spotted onto it or mixed in before pouring. After overnight incubation, small clear circular zones (**plaques**) appear in the lawn.

**Observed result (historically established):** Each plaque comes from a single infectious phage. That phage infects one cell, produces progeny, lyses the cell, and the progeny infect neighboring cells. After many rounds, a visible hole forms. Counting plaques therefore counts infectious particles.

**Questions this raises:**

1. How does a phage recognize and enter one bacterial cell and not another?
2. What does a phage do inside the cell, and how does it get out?
3. Why do some phages make clear plaques while others make turbid ones? (Some cells survive by carrying the phage as a dormant **prophage**.)
4. How do bacteria resist, and how do phages counter-resist?
5. How can phages be used as tools or medicines?

These questions organize the rest of this reference.

---

### Core Principle: Phages as Bacterial Predators and Gene Vectors

**Key Points**

- **Bacteriophages** ("phages") are viruses that infect bacteria. They are generally considered among the most abundant biological entities on Earth, with estimates of the global population in the range of $10^{30}$ to $10^{31}$ particles. [Unverified] Such global numbers are extrapolations from sampling and should be treated as order-of-magnitude estimates.
- Phages were discovered independently by Frederick Twort (1915) and Félix d'Hérelle (1917), who named them "bacteriophages" ("bacteria eaters").
- Phages have two broad life strategies:
  - **Virulent (lytic) phages** always kill the host after producing progeny.
  - **Temperate phages** can either kill the host (lytic cycle) or establish **lysogeny**, in which the genome persists as a **prophage** and is copied with the host chromosome.
- Phages shape bacterial populations through killing, and they shape bacterial genomes by transferring genes (**transduction**) and by delivering new traits through prophages (**lysogenic conversion**).
- Phages have been central to molecular biology (the Hershey–Chase experiment, the genetic code, gene regulation, recombinant DNA tools), and they now underpin phage therapy, phage display, and CRISPR research.
- Phages and bacteria are locked in a constant **evolutionary arms race**, producing an enormous variety of bacterial defense systems and phage counter-defenses.

---

### Historical Milestones

| Year | Milestone |
| --- | --- |
| 1915 / 1917 | Twort and d'Hérelle describe the agent that kills bacteria. d'Hérelle coins "bacteriophage" and begins using phages to treat infections. |
| 1943 | Luria and Delbrück use phage resistance in *E. coli* to show that mutations arise spontaneously before selection (the fluctuation test). |
| 1940s onward | The "Phage Group" led by Max Delbrück, Salvador Luria, and Alfred Hershey establishes phage genetics as a model system. |
| 1950s | André Lwoff elucidates **lysogeny**. |
| 1952 | **Hershey–Chase experiment:** phage T2 with protein labeled by ³⁵S and DNA labeled by ³²P shows that DNA, not protein, enters the cell and carries the genetic information. |
| 1950s–60s | Seymour Benzer maps the fine structure of the T4 *rII* gene. Crick, Brenner and colleagues use T4 *rII* mutants to show that the genetic code is read in triplets. |
| 1976 / 1977 | Phage MS2 provides the first complete RNA genome sequence, and phage ΦX174 provides the first complete DNA genome sequence. |
| 1985 | George Smith introduces **phage display** on filamentous phage. (Smith and Gregory Winter shared a share of the 2018 Nobel Prize in Chemistry for phage display work.) |
| 2007 | Barrangou and colleagues show that **CRISPR–Cas** acts as adaptive immunity against phages in *Streptococcus thermophilus*. |

---

### Phage Structure and Morphology

#### Tailed phages (class *Caudoviricetes*)

Most known phages are **tailed** with an icosahedral (or elongated) head enclosing linear dsDNA. The head is built on the same logic as other icosahedral capsids: many copies of a major capsid protein arranged with a triangulation number $T$, with 12 pentamers and $10(T-1)$ hexamers. One of the 12 vertices is occupied by a **portal** (a 12-subunit ring) through which DNA is packaged and later ejected.

| Component | Function |
| --- | --- |
| **Head (capsid)** | Protects the genome and stores it under high pressure |
| **Portal** | DNA entry during packaging and exit during infection |
| **Neck / collar** | Connects head and tail, with a "stopper" that retains DNA |
| **Tail tube** | Channel for DNA passage |
| **Sheath** (in contractile tails) | Contracts to drive the tube through the cell envelope |
| **Baseplate** | Assembly of proteins that senses attachment and triggers tail activation |
| **Tail fibers and spikes** | Recognize receptors, with fibers typically giving reversible binding |

(Contractile-tail phage diagram follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 620" width="800" height="620" role="img">
<title>Contractile-Tail Bacteriophage Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="620" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Contractile-Tail Bacteriophage Architecture (svg_diagram)</text>
<polygon points="250,50 320,90 320,170 250,210 180,170 180,90" fill="#d8e8fb" stroke="#1a5fb4" stroke-width="3" />
<circle cx="250" cy="130" r="42" fill="#fde8d0" stroke="#aa5500" stroke-width="2" />
<text x="250" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">dsDNA</text>
<rect x="235" y="210" width="30" height="14" fill="#cccccc" stroke="#555555" />
<rect x="232" y="224" width="36" height="180" fill="#e3f3d9" stroke="#2f8f2f" stroke-width="2" />
<line x1="232" y1="238" x2="268" y2="238" stroke="#2f8f2f" />
<line x1="232" y1="252" x2="268" y2="252" stroke="#2f8f2f" />
<line x1="232" y1="266" x2="268" y2="266" stroke="#2f8f2f" />
<line x1="232" y1="280" x2="268" y2="280" stroke="#2f8f2f" />
<line x1="232" y1="294" x2="268" y2="294" stroke="#2f8f2f" />
<line x1="232" y1="308" x2="268" y2="308" stroke="#2f8f2f" />
<line x1="232" y1="322" x2="268" y2="322" stroke="#2f8f2f" />
<line x1="232" y1="336" x2="268" y2="336" stroke="#2f8f2f" />
<line x1="232" y1="350" x2="268" y2="350" stroke="#2f8f2f" />
<line x1="232" y1="364" x2="268" y2="364" stroke="#2f8f2f" />
<line x1="232" y1="378" x2="268" y2="378" stroke="#2f8f2f" />
<line x1="232" y1="392" x2="268" y2="392" stroke="#2f8f2f" />
<rect x="244" y="404" width="12" height="30" fill="#bbbbbb" stroke="#555555" />
<polygon points="205,434 295,434 285,456 215,456" fill="#f2d0d0" stroke="#aa0000" stroke-width="2" />
<line x1="250" y1="456" x2="250" y2="486" stroke="#555555" stroke-width="3" />
<line x1="210" y1="445" x2="150" y2="505" stroke="#555555" stroke-width="2.5" />
<line x1="150" y1="505" x2="170" y2="540" stroke="#555555" stroke-width="2.5" />
<line x1="290" y1="445" x2="350" y2="505" stroke="#555555" stroke-width="2.5" />
<line x1="350" y1="505" x2="330" y2="540" stroke="#555555" stroke-width="2.5" />
<line x1="320" y1="120" x2="440" y2="120" stroke="#888888" />
<text x="450" y="124" font-family="sans-serif" font-size="13" fill="#111111">Head (capsid) with packaged dsDNA</text>
<line x1="265" y1="217" x2="440" y2="217" stroke="#888888" />
<text x="450" y="221" font-family="sans-serif" font-size="13" fill="#111111">Portal and collar (neck)</text>
<line x1="268" y1="310" x2="440" y2="310" stroke="#888888" />
<text x="450" y="314" font-family="sans-serif" font-size="13" fill="#111111">Contractile sheath (contracts on infection)</text>
<line x1="256" y1="419" x2="440" y2="419" stroke="#888888" />
<text x="450" y="423" font-family="sans-serif" font-size="13" fill="#111111">Inner tail tube (DNA channel)</text>
<line x1="293" y1="445" x2="440" y2="460" stroke="#888888" />
<text x="450" y="464" font-family="sans-serif" font-size="13" fill="#111111">Baseplate (triggers contraction)</text>
<line x1="350" y1="505" x2="440" y2="505" stroke="#888888" />
<text x="450" y="509" font-family="sans-serif" font-size="13" fill="#111111">Long tail fibers (receptor binding)</text>
<text x="400" y="590" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Schematic only; proportions and component details differ between phages.</text>
</svg>

#### Tail types (traditional morphotypes)

| Tail type | Traditional family name | Tail features | Examples |
| --- | --- | --- | --- |
| **Contractile** | *Myoviridae* | Rigid tube inside a contractile sheath | T4, Mu, P1, φKZ |
| **Long, non-contractile, flexible** | *Siphoviridae* | Long flexible tail, often with a tail-tip protein | λ, T5, T1 |
| **Short, non-contractile** | *Podoviridae* | Very short tail, often with tail spikes | T7, P22, φ29 |

**Taxonomy note:** These three family names were widely used for decades based on tail morphology. ICTV later abolished them as formal taxa and placed tailed phages in the class *Caudoviricetes* (realm *Duplodnaviria*), because tail shape does not reliably reflect evolutionary relationships. The morphology-based names remain common in the literature and are used here as descriptive terms ("myovirus-like," "siphovirus-like," "podovirus-like").

#### Non-tailed phages

| Phage group | Genome | Particle | Example | Lifestyle notes |
| --- | --- | --- | --- | --- |
| ***Microviridae*** | Circular ssDNA (~5 kb) | Small icosahedron (~27 nm) with spikes | ΦX174 | Lytic, lysis by a host-enzyme inhibitor (see below) |
| ***Inoviridae*** | Circular ssDNA (~6–7 kb) | Long filament (~6–7 nm × ~900 nm) | M13, f1, fd | Chronic infection, particles are extruded without lysing the cell |
| ***Leviviridae*** | (+)ssRNA (~3.5–4 kb) | Small icosahedron (~26 nm) | MS2, Qβ | Infect via F pilus, lytic |
| ***Cystoviridae*** | Segmented dsRNA (3 segments) | Enveloped, multilayered | φ6 | Infects *Pseudomonas*, has a lipid envelope |
| ***Tectiviridae*** | dsDNA (~15 kb) | Icosahedral capsid with internal membrane | PRD1 | Tail-like tube formed from internal membrane during infection |
| ***Corticoviridae*** | Circular dsDNA | Icosahedral with lipid inside capsid | PM2 | Infects marine *Pseudoalteromonas* |
| ***Plasmaviridae*** | Circular dsDNA | Enveloped, pleomorphic, no capsid | L2 | Infects *Acholeplasma* (wall-less bacteria) |

#### Genome classes across phages

| Baltimore class | Genome | Phage examples |
| --- | --- | --- |
| **I** | dsDNA | T4, T7, λ, P1, Mu, φ29, P22, PRD1 |
| **II** | ssDNA | ΦX174, M13 |
| **III** | dsRNA | φ6 |
| **IV** | (+)ssRNA | MS2, Qβ |

#### Model phages at a glance

| Phage | Genome (approx.) | Size | Lifestyle | Notable for |
| --- | --- | --- | --- | --- |
| T4 | dsDNA, ~169 kb | Large | Virulent | Hydroxymethylcytosine genome, *rII* genetics, lysis inhibition |
| T7 | dsDNA, ~40 kb | Medium | Virulent | Own single-subunit RNA polymerase, widely used expression system |
| λ | dsDNA, ~48.5 kb | Medium | Temperate | Genetic switch, site-specific integration |
| P1 | dsDNA, ~94 kb | Large | Temperate (plasmid prophage) | Generalized transduction, Cre–*lox* system |
| Mu | dsDNA, ~37 kb | Medium | Temperate | Replicates by transposition |
| P22 | dsDNA, ~42 kb | Medium | Temperate | Generalized transduction in *Salmonella*, headful packaging |
| φ29 | dsDNA, ~19 kb | Small | Virulent | Protein-primed DNA replication, packaging motor |
| ΦX174 | ssDNA, ~5.4 kb | Small | Virulent | First DNA genome sequenced, overlapping genes |
| M13 | ssDNA, ~6.4 kb | Filament | Chronic | Phage display, cloning vectors |
| MS2 | (+)ssRNA, ~3.6 kb | Small | Virulent | First RNA genome sequenced, translational control |
| φ6 | dsRNA, ~13.4 kb (3 segments) | Enveloped | Virulent | Model for dsRNA virus replication |
| φKZ | dsDNA, ~280 kb | Jumbo | Virulent | Nucleus-like compartment |

**Jumbo phages** (genomes over about 200 kb) are a distinct group. Some (for example φKZ) build a **protein shell that resembles a nucleus** inside the infected cell, compartmentalizing DNA replication and transcription away from the cytoplasm where translation occurs. This appears to shield phage DNA from DNA-targeting host defenses such as some restriction enzymes and CRISPR nucleases.

---

### The Lytic Cycle

#### Overview

```mermaid
flowchart TD
    A["Adsorption: reversible, then irreversible receptor binding"] --> B["Penetration: DNA injected through envelope"]
    B --> C["Host takeover: early genes shut down host functions"]
    C --> D["Genome replication and late gene expression"]
    D --> E["Morphogenesis: heads, tails, fibers assemble"]
    E --> F["DNA packaging into proheads"]
    F --> G["Lysis: holin, endolysin, spanin"]
    G --> H["Progeny released"]
```

#### Step 1: Adsorption

Adsorption occurs in two stages:

1. **Reversible binding:** Tail fibers (or other attachment structures) touch the receptor and can dissociate.
2. **Irreversible binding:** Baseplate or tail-tip proteins engage a secondary receptor and trigger conformational changes.

**Examples of receptors:**

| Receptor class | Examples |
| --- | --- |
| **Outer membrane proteins** | OmpC (T4 uses it with LPS), LamB maltoporin (λ), FhuA (T1, T5), BtuB, TonB-dependent transporters |
| **LPS or its sugar chains (O-antigen, core)** | T4 (core), T7 (rough LPS), many *Salmonella* phages (P22 binds O-antigen) |
| **Pili** | F pilus (M13, MS2, Qβ), type IV pili (many *Pseudomonas* phages) |
| **Flagella** | Phage χ (binds flagellar filament) |
| **Capsule polysaccharides** | Phages with depolymerase tail spikes that digest capsule |
| **Gram-positive wall components** | Teichoic acids, cell wall polysaccharides, membrane proteins |

**Key points:**

- Receptor specificity determines **host range**, so many phages infect only one species or even particular strains.
- Some tail spikes carry **depolymerase** enzymes that degrade capsular polysaccharide to expose the receptor beneath.
- Divalent cations (Mg²⁺, Ca²⁺) and cofactors (tryptophan for some T4 fiber states) can influence binding.
- Because the pilus must be present, F-specific phages infect only cells carrying the F plasmid and expressing pili.

#### Step 2: Penetration (genome delivery)

The phage must move its genome across the outer membrane, the peptidoglycan, and the inner membrane (in Gram-negative bacteria).

- **Contractile phages (T4):** Receptor binding triggers the baseplate to rearrange, the sheath contracts, and the rigid inner tube is driven through the outer membrane. A lysozyme-like domain at the tube tip locally digests peptidoglycan. DNA exits through the tube into the cell, with the injection supported by the pressure of the packaged genome and by cellular events. [Inference] The relative contribution of stored pressure versus other forces probably differs among phages.
- **Podoviruses (T7):** Short tails cannot span the envelope, so the phage **ejects internal head proteins** that assemble a channel across the cell envelope, and the DNA is then pulled in partly by host RNA polymerase transcription.
- **Siphoviruses (λ):** A long flexible tail connects to the inner membrane, and DNA is injected through a channel that involves host proteins (the mannose permease complex for λ).
- **Filamentous phages (M13):** Bind the tip of the F pilus and the coat proteins are left in the inner membrane as the genome enters the cell.
- **Enveloped phage φ6:** The envelope fuses with the outer membrane, and the capsid is delivered to the periplasm and enters the cytoplasm.

Only the genome (and sometimes a few attached proteins) enters most tailed phages. The empty capsid ("ghost") remains outside. This is the basis of the Hershey–Chase result.

#### Step 3: Host takeover and early gene expression

Phages commonly regulate expression in **temporal classes**: early, middle, and late genes.

**T4 example:** Early genes encode proteins that shut down host transcription and degrade host DNA. T4 DNA contains **hydroxymethylcytosine (HMC)** instead of cytosine, and the HMC is **glucosylated**, which protects it from many host restriction enzymes. T4 encodes enzymes to make HMC-dCTP and to destroy normal dCTP, and a nuclease that degrades cytosine-containing host DNA.

**T7 example:** T7 early genes include its own **single-subunit RNA polymerase**, which transcribes the remaining T7 genes from T7-specific promoters. Other early proteins inhibit host RNA polymerase and block host restriction (Ocr mimics DNA and inhibits Type I restriction enzymes).

**General mechanisms of host takeover:**

| Mechanism | Example |
| --- | --- |
| **Sigma factor replacement** | Phage-encoded sigma factors redirect host RNA polymerase to phage promoters (T4 gp55 for late genes) |
| **Inhibition of host RNA polymerase** | T7 Gp2 inhibits the host enzyme |
| **Phage-encoded RNA polymerase** | T7, N4 |
| **Antitermination** | λ N and Q proteins allow transcription to read through terminators |
| **Degradation of host DNA** | T4 nucleases |
| **Translation control** | MS2 coat protein represses replicase translation |
| **Nucleotide metabolism takeover** | T4 encodes enzymes that supply nucleotides for phage DNA |

#### Step 4: Genome replication

- **Linear dsDNA phages** often use **recombination-dependent replication** and form long concatemers (head-to-tail repeats of the genome).
- **T7** replicates with its own DNA polymerase and helicase-primase.
- **φ29** uses **protein-primed replication:** a terminal protein serves as primer for its DNA polymerase, which has strong strand-displacement activity.
- **ssDNA phages (ΦX174)** use host DNA polymerase to make a dsDNA replicative form, then **rolling-circle replication** to produce ssDNA genomes.
- **RNA phages (MS2)** use a phage-encoded RdRp (together with host factors) to copy the (+) strand into a (−) strand and back.
- **Mu** replicates by repeated **transposition** into the host genome.

#### Step 5: Assembly (morphogenesis)

Assembly follows an ordered pathway, often with independent sub-assembly of heads, tails, and fibers.

1. **Prohead formation:** Major capsid protein, scaffolding protein, and portal assemble into an empty prohead (procapsid).
2. **DNA packaging:** An ATP-driven motor (terminase and portal) pumps DNA into the prohead, expelling scaffolding proteins.
3. **Maturation:** The capsid expands and stabilizes.
4. **Tail attachment:** Separately assembled tails join the filled head.
5. **Fiber attachment:** Tail fibers are added last in many phages (T4).

**Packaging modes:**

| Mode | Description | Examples |
| --- | --- | --- |
| **Cohesive ends (cos)** | Terminase cuts at defined *cos* sites in a concatemer, producing genome-length pieces with sticky ends | λ |
| **Headful (*pac*)** | Terminase cuts at a *pac* site and then packages until the head is full, then cuts non-specifically; produces genomes slightly longer than one genome length (terminally redundant and circularly permuted) | T4, P22, P1 |
| **Defined ends (direct terminal repeats)** | Cuts at defined sites to produce genomes with fixed terminal repeats | T7 |
| **Protein-primed ends** | Terminal proteins attached to the genome ends | φ29 |

**Pressure inside the head:** DNA is packaged at very high density, generating internal pressure on the order of several megapascals (tens of atmospheres). This stored energy is thought to assist DNA ejection during infection.

#### Step 6: Lysis (release)

Most dsDNA phages release progeny by lysing the cell with a coordinated set of proteins.

| Component | Function |
| --- | --- |
| **Holin** | Small membrane protein that accumulates in the inner membrane until, at a genetically programmed time, it forms holes ("triggering"), acting as a **lysis clock** |
| **Endolysin** | Muralytic enzyme that degrades peptidoglycan once it reaches the periplasm or cell wall (via holin holes or, for some, secretion by the host secretion pathway with signal-arrest-release sequences) |
| **Spanin** (for example λ Rz/Rz1) | Spans the periplasm and disrupts the outer membrane in Gram-negative hosts |

**Alternative mechanisms:**

- **Single-gene lysis (ssRNA and ssDNA phages):** MS2 lysis protein L and ΦX174 protein E cause lysis without a holin–endolysin pair. ΦX174 protein E inhibits **MraY**, a host enzyme in peptidoglycan precursor synthesis, so cells lyse during growth when the wall cannot be built. (The same principle underlies how some antibiotics act.)
- **Chronic release (filamentous phages):** M13 progeny are extruded through the cell envelope without lysis, and the infected cell continues to grow, though more slowly.
- **Lysis inhibition (T4):** When T4 infects a culture already infected by other T4 (superinfection), lysis is delayed, which increases burst size. This is triggered by the *rI* gene products and results in a larger plaque phenotype when the gene is mutated (*r* mutants, "rapid lysis").
- **Lysis timing is selected:** Early lysis gives rapid but small bursts, late lysis gives larger bursts but delays the next infection. [Inference] The optimal timing depends on host density and growth rate, and phage lysis time is often described as evolving to match ecological conditions.

#### Life cycle timing: the one-step growth curve

A **one-step growth experiment** synchronizes infection (by adsorbing phages briefly at low MOI and then diluting out unadsorbed phage). Samples are plated over time for free PFU.

| Phase | Observation |
| --- | --- |
| **Eclipse period** | No infectious particles can be recovered from artificially lysed cells, because mature phages have not yet formed |
| **Latent period** | No free phage in the culture, as the cells are intact; ends at the start of lysis |
| **Rise period** | PFU count increases sharply as cells lyse |
| **Plateau** | All infected cells have lysed |

The **burst size** is the average number of progeny phages released per infected cell. For T4 in rich medium at 37 °C, the latent period is typically reported as around 20 to 30 minutes and burst sizes in the range of about 100 to 200, but these vary strongly with conditions.

---

### Lysogeny and Temperate Phages

#### Concept

A **temperate phage** can choose between the lytic cycle and **lysogeny**. In lysogeny the phage genome persists as a **prophage** that is replicated with the host and passed to daughter cells. The cell is then a **lysogen**. The prophage can later be induced to enter the lytic cycle.

**Forms of prophage:**

| State | Description | Examples |
| --- | --- | --- |
| **Integrated** | Inserted into the host chromosome by site-specific recombination | λ, P22 (integrates), many others |
| **Plasmid-like** | Maintained as a low-copy extrachromosomal element | P1, N15 (linear plasmid) |
| **Transposing** | Integrates randomly, replicates by transposition | Mu |
| **Pseudolysogeny** | Phage genome persists without replicating or integrating, usually under poor growth conditions | Reported in diverse hosts |
| **Chronic infection** | Continuous extrusion of progeny without killing | Filamentous phages |

#### Phage λ: the model for the lysis–lysogeny decision

**Background:** λ is a temperate dsDNA siphovirus of *E. coli* with a ~48.5 kb genome. After injection, the linear DNA with cohesive ends circularizes.

**Early transcription:** Two early promoters, $P_L$ and $P_R$, express **N** (leftward) and **Cro** (rightward). The antitermination protein N lets RNA polymerase transcribe through terminators to reach further genes, including **cII**, **cIII**, **int**, and **xis** (leftward and rightward operons) and, later, the late-gene activator **Q**.

**The two outcomes depend on a balance between two regulators:**

| Regulator | Effect |
| --- | --- |
| **CI (λ repressor)** | Represses $P_L$ and $P_R$ by binding operator sites in the right operator ($O_R$) and left operator ($O_L$), and positively autoregulates its own promoter $P_{RM}$ |
| **Cro** | Represses $P_{RM}$ by binding $O_R3$ and at high levels also represses early transcription, favoring the lytic path |

**Deciding step (lysogeny):** The CII protein activates promoters that drive production of CI ($P_{RE}$) and Int ($P_I$) and an antisense RNA that reduces Q expression. CII is unstable because it is degraded by the host protease **FtsH (HflB)**. **CIII** helps protect CII from degradation. Conditions that stabilize CII (high MOI, since more phage genomes make more CII; starvation or slow growth, which reduce protease activity) favor lysogeny. Conditions that keep CII low favor the lytic path.

**Establishment:** Int and the host protein IHF catalyze recombination between the phage attachment site **attP** and the bacterial site **attB**, integrating the prophage flanked by **attL** and **attR**.

**Maintenance:** Once enough CI is made, CI represses $P_L$ and $P_R$ and keeps its own gene on through $P_{RM}$. The lysogen is **immune** to superinfection by λ because CI from the prophage also represses incoming λ genomes.

**Induction:** DNA damage triggers the host **SOS response**. **RecA*** (activated RecA bound to single-stranded DNA) stimulates **autocleavage of CI**, which lifts repression. Cro and later genes are expressed, **Xis** and Int excise the prophage, and the lytic cycle proceeds.

```mermaid
flowchart TD
    A["lambda DNA injected and circularizes"] --> B["Early transcription from PL and PR: N, Cro, then CII and CIII"]
    B --> C{"CII level stays high?"}
    C --> D["High CII: CI and Int made"]
    C --> E["Low CII: Cro accumulates, Q expressed"]
    D --> F["Integration at attB and CI-mediated repression"]
    F --> G["Lysogen: prophage replicates with host, immune to superinfection"]
    G --> H["DNA damage activates SOS and RecA*"]
    H --> I["CI autocleaves, repression lifted"]
    I --> E
    E --> J["Lytic growth, assembly, and lysis"]
```

**Why this matters beyond λ:** The λ switch is the classic example of a **bistable genetic circuit**. Two stable states (lysogenic and lytic) are maintained by mutual repression and positive feedback. It is a foundational model for how cells make decisions from gene regulatory networks.

#### Lysogenic conversion: prophages that change the host

Prophages can carry **accessory genes** that are expressed in the lysogen and alter its traits. This is called **lysogenic conversion**.

| Host | Prophage-encoded trait | Notes |
| --- | --- | --- |
| *E. coli* O157:H7 and other Shiga toxin-producing *E. coli* | **Shiga toxin** (Stx) | Toxin genes are located within lambdoid prophages, and induction can increase toxin production |
| *Vibrio cholerae* | **Cholera toxin** | Encoded by the filamentous phage CTXφ |
| *Corynebacterium diphtheriae* | **Diphtheria toxin** | Encoded by corynephage β |
| *Staphylococcus aureus* | Panton–Valentine leukocidin, immune evasion factors | Carried by diverse prophages |
| *Clostridium botulinum* (some types) | Botulinum neurotoxin | Located on phage or phage-like elements in certain types |
| *Salmonella* | Effector proteins and other virulence factors | Located in Gifsy and other prophages |

**Consequence:** Many pathogenic bacteria owe key virulence traits to prophages, so phage-mediated gene transfer is a driver of pathogen evolution. Prophage-derived sequences make up a substantial portion of the genomes of many bacteria.

#### Superinfection exclusion and prophage-encoded protection

Prophages often express genes that protect their host lysogen against infection by other phages (**superinfection exclusion**, for example by blocking DNA injection, modifying receptors, or inhibiting replication). This gives a lysogen a selective advantage in the presence of competing phages.

---

### Phage-Mediated Gene Transfer

#### Transduction

**Transduction** is the transfer of bacterial DNA from one cell to another by a phage particle.

| Type | Mechanism | Examples |
| --- | --- | --- |
| **Generalized transduction** | During headful packaging, the terminase occasionally packages host DNA instead of phage DNA. Any region of the host chromosome can be transferred, and the particle injects the DNA into a new recipient, where it can recombine | P1 (*E. coli*), P22 (*Salmonella*), phage T4 |
| **Specialized transduction** | After induction, imprecise prophage excision carries adjacent bacterial genes into the phage genome. Only genes next to the integration site are transferred | λ (*gal* and *bio* genes), producing λdgal and λdbio |
| **Lateral transduction** | Prophage replication begins in situ before excision and packaging proceeds along the chromosome past the prophage, transferring large adjacent regions at high frequency | Described for *Staphylococcus aureus* phage 80α |

[Unverified] The importance of lateral transduction in natural populations is still being assessed, so treat claims about its ecological prevalence cautiously.

**Related elements:**

- **Phage-inducible chromosomal islands (PICIs; for example SaPIs in *S. aureus*):** Mobile genetic elements that are induced by a specific helper phage and then hijack its capsid components to package their own DNA, often in small capsids that reduce production of the helper phage.
- **Gene transfer agents (GTAs):** Phage-like particles encoded by some bacteria and archaea (for example in *Rhodobacter capsulatus*) that package random pieces of host DNA and transfer them, and are not infectious phages.

#### Why transduction matters

Transduction contributes to horizontal gene transfer, spread of virulence factors and antibiotic resistance genes (in some systems), and genetic mapping. Early bacterial genetics used P1 transduction to map genes, and it remains a laboratory tool.

---

### Bacterial Defenses Against Phages

Bacteria face constant phage pressure, and nearly every step of the infection cycle can be blocked.

| Stage targeted | Defense | Mechanism |
| --- | --- | --- |
| **Adsorption** | **Receptor mutation or loss** | Mutating, masking, or down-regulating the receptor (a common first line of resistance, often with a fitness cost) |
|  | **Phase variation** | Reversible on/off switching of receptor or surface structure expression |
|  | **Capsule and extracellular matrix** | Physical shielding of receptors |
|  | **Outer membrane vesicles** | Act as decoys that bind phages |
| **Injection** | **Superinfection exclusion (Sie)** | Prophage- or plasmid-encoded proteins that block DNA entry |
| **Nucleic acid degradation** | **Restriction–modification** | Cuts unmodified foreign DNA |
|  | **CRISPR–Cas** | RNA-guided adaptive immunity (see below) |
|  | **BREX, DISARM** | Systems that block phage DNA replication, with host-modified DNA protected |
| **Abortive infection (Abi)** | **Cell suicide or growth arrest** | Infected cell dies or stops growing, protecting the population at the cost of the individual cell |
| **Signaling-based defenses** | **CBASS**, **Thoeris**, and others | Phage detection triggers production of signaling molecules (for example cyclic oligonucleotides) that activate effector proteins causing abortive infection |
| **Other systems** | **Retrons, prokaryotic Argonautes, Gabija, Zorya, Septu, Lamassu, viperin-like proteins, bacterial gasdermins**, and many others | Diverse mechanisms still being characterized |

[Unverified] Dozens of distinct anti-phage defense systems have been described, mostly since the late 2010s, and the number continues to increase. Many cluster in "defense islands" in bacterial genomes, which has been used to find new systems. The exact count depends on how systems are defined and when the count is made.

#### Restriction–modification (R-M) in more detail

| Type | Features |
| --- | --- |
| **Type I** | Single complex with restriction, methylation, and specificity subunits, cuts at a distance from the recognition site |
| **Type II** | Separate restriction enzyme and methyltransferase, cuts at or near a defined palindromic site (the type used in molecular cloning) |
| **Type III** | Needs two inversely oriented sites, cuts a short distance away |
| **Type IV** | Cuts modified (for example methylated or hydroxymethylated) DNA specifically |

**Phage counter-strategies:** Avoiding recognition sites in the genome, modifying bases (T4 HMC glucosylation), encoding anti-restriction proteins (T7 Ocr), or acquiring the host methyltransferase's methylation pattern in a small fraction of progeny (a mechanism that allows occasional escape).

#### CRISPR–Cas: adaptive immunity

**CRISPR** (clustered regularly interspaced short palindromic repeats) arrays store short sequences (**spacers**) acquired from past invaders. **Cas** (CRISPR-associated) proteins carry out immunity.

1. **Adaptation:** After infection, Cas1 and Cas2 (and associated proteins) select a short fragment (**protospacer**) from the invader DNA, usually next to a short motif called the **PAM** (protospacer adjacent motif), and insert it as a new spacer at the leader end of the CRISPR array.
2. **Expression:** The array is transcribed into a long precursor RNA and processed into short **crRNAs**, each containing one spacer.
3. **Interference:** A crRNA directs a Cas effector complex to complementary sequences in an incoming phage genome (a PAM must be present for DNA targets), and the effector degrades the target. Examples: Cas9 (type II, with a tracrRNA) and Cascade with the Cas3 nuclease (type I).

```mermaid
flowchart TD
    A["Phage infection"] --> B["Adaptation: Cas1-Cas2 captures protospacer next to PAM"]
    B --> C["New spacer integrated at start of CRISPR array"]
    C --> D["Array transcribed and processed into crRNAs"]
    D --> E["crRNA loaded into Cas effector complex"]
    E --> F["Later infection: crRNA matches phage DNA"]
    F --> G["Cas nuclease cleaves phage genome"]
    G --> H["Infection blocked"]
```

**Phage escape and counter-defense:**

- Point mutations in the protospacer or PAM allow escape from CRISPR targeting.
- **Anti-CRISPR (Acr) proteins** inhibit Cas effectors by diverse mechanisms. Many Acr genes are carried by prophages and phages.
- Phages may encode their own CRISPR-like systems (reported in some phages), or anti-defense proteins that inhibit signaling systems.
- The jumbo-phage nucleus-like compartment can physically protect phage DNA from DNA-targeting nucleases.

**Applied significance:** The study of CRISPR immunity in phage-host systems led directly to the development of CRISPR-based genome editing. Spacers in a bacterial genome also form a record of past phage encounters.

#### The coevolutionary arms race

- Bacteria evolve resistance (receptor mutations, new defense systems), and phages evolve counter-adaptations (altered tail fibers, anti-defense genes, modified DNA).
- This dynamic is often described by the **Red Queen** model (continuous adaptation just to maintain fitness) or **arms race** dynamics (escalating traits) and **fluctuating selection** dynamics (frequencies of resistance and infectivity alleles cycle over time).
- Resistance often carries a **fitness cost** (for example loss of a nutrient uptake receptor, or reduced virulence in a pathogen).
- Defense systems can be mobile (carried on plasmids, prophages, integrative elements), which spreads defense across populations. [Inference] The large diversity of defense systems suggests strong and diverse selective pressures, and the relative importance of different systems probably varies between environments.

---

### Ecology and Evolution

**Key Points**

- **Abundance:** Seawater commonly contains on the order of $10^{7}$ virus-like particles per milliliter, often at about 10 times the bacterial count. These ratios vary widely by environment.
- **Marine nutrient cycling (the viral shunt):** Phage lysis converts living bacterial biomass into dissolved organic matter and nutrients that stay in the microbial loop, rather than moving up the food web. Phage-driven mortality is a substantial component of bacterial mortality in many aquatic systems. [Unverified] Quantitative estimates of the fraction of bacterial mortality due to phages vary considerably across studies and ecosystems.
- **Kill-the-winner dynamics:** A model in which phages preferentially infect the most abundant bacterial types, which can maintain diversity by preventing any one type from dominating.
- **Auxiliary metabolic genes (AMGs):** Some phages carry host-derived metabolic genes that are expressed during infection to support phage replication. A well-documented example is photosynthesis genes (for example *psbA* encoding a photosystem II protein) in cyanophages, which can maintain photosynthesis in the infected cell.
- **Human gut virome:** The human gut contains a large community of phages. A group called **crAss-like phages** (first discovered through metagenomic sequencing, with the prototype crAssphage having a ~97 kb genome) is among the most abundant in many human gut samples, although the functional significance remains under study.
- **Mosaicism:** Phage genomes are often **modular mosaics**, with gene modules (for example for head, tail, lysogeny control, and replication) that have been exchanged by recombination between different phages, so a phage genome can have regions with different evolutionary histories.
- **Mutation and evolution:** Phages evolve rapidly because of large population sizes, short generation times, and (for RNA phages) high mutation rates. Phages are used in experimental evolution studies.
- **SEA-PHAGES:** A large educational research program in which students isolate and sequence phages (especially those infecting *Mycobacterium smegmatis*), which has generated a very large collection of sequenced phage genomes organized into related **clusters** by sequence similarity.

---

### Phage Genomics

| Feature | Typical observation |
| --- | --- |
| **Genome organization** | Genes of related function are clustered (for example structural genes, lysis genes, replication genes, lysogeny control genes), and are often co-transcribed in operons |
| **Gene order** | Common arrangement: lysogeny or early regulation, replication, structural (head then tail), lysis |
| **Coding density** | Very high (often over 90%), with overlapping genes common in small genomes |
| **Unknown genes** | A large fraction of phage genes encode proteins with no recognized homologs or functions ("viral dark matter") |
| **tRNA genes** | Many large phages encode tRNAs, which can adjust translation to the phage's codon usage |
| **Base modifications** | Some phage genomes contain modified or non-canonical bases (for example HMC in T4 and more unusual bases in others), providing protection from host nucleases |

#### Simple classification of phage lifestyles from genomes

Genomic markers for **temperate** lifestyle include integrase and repressor genes, *att* sites, and partition systems. Marker genes for **virulent** lifestyle include the absence of those, though this is a prediction rather than proof. [Inference] Lifestyle predictions from sequence alone have some error rate, and experimental confirmation (for example induction of lysogens) is needed for firm conclusions.

---

### Applications

#### Phage therapy

**Concept:** Use phages to treat bacterial infections, particularly those that resist antibiotics.

**History:** d'Hérelle began using phages therapeutically in the 1910s–1920s. After antibiotics became widely available, phage therapy declined in most Western countries but continued in Georgia (the Eliava Institute in Tbilisi) and Poland and the former Soviet Union. Interest returned with rising antimicrobial resistance.

**Notable case reports:** Compassionate-use treatments in the 2010s included a patient with a multidrug-resistant *Acinetobacter baumannii* infection (San Diego, 2016) and a patient with a disseminated *Mycobacterium abscessus* infection treated with a cocktail that included genetically engineered phages (reported in 2019).

**Strategies:**

| Strategy | Description |
| --- | --- |
| **Fixed cocktail** | A defined mixture of phages with a broad host range |
| **Personalized (precision) therapy** | A phage or cocktail selected after testing against the patient's isolate |
| **Phage–antibiotic combination** | Sometimes called phage–antibiotic synergy, where sub-lethal antibiotic exposure can increase phage production or reduce resistance |
| **Engineered phages** | Modified to broaden host range, remove lysogeny genes, or deliver payloads |
| **Endolysins as drugs (enzybiotics)** | Purified phage lysins applied directly, mainly effective against Gram-positive bacteria from the outside, because Gram-negative bacteria have an outer membrane barrier |

**Advantages (in principle):** High specificity (sparing the microbiota), self-amplification at the infection site, activity against antibiotic-resistant strains, and distinct mechanisms from antibiotics.

**Challenges:**

- **Narrow host range** requires matching phage to strain.
- **Bacterial resistance** can emerge, so cocktails and monitoring are used.
- **Immune responses** can neutralize phages (especially with repeated or intravenous use).
- **Endotoxin release** by lysis of Gram-negative bacteria, and need to purify phage preparations.
- **Pharmacokinetics** are complex because phages replicate, so dose and exposure are not straightforward.
- **Regulation and standardization:** Frameworks differ among countries.

[Unverified] Controlled clinical trial evidence for phage therapy is still limited and results to date have been mixed, and regulatory status and trial results change over time. Check current clinical and regulatory sources before drawing conclusions about efficacy or availability.

#### Other biotechnological and practical uses

| Application | Description |
| --- | --- |
| **Phage display** | A peptide or protein is fused to a phage coat protein (for M13, commonly pIII or pVIII) so the phage displays it on its surface while carrying the encoding gene inside. Libraries of billions of variants are selected by repeated binding to a target ("panning") and amplification in bacteria. Used for antibody, peptide, and enzyme engineering. |
| **Food safety and agriculture** | Phage preparations applied to foods or crops to reduce specific pathogens (for example *Listeria*, *Salmonella*). [Unverified] Specific approved products and permitted uses differ by country and change over time. |
| **Phage typing** | Using a panel of phages to distinguish bacterial strains by susceptibility pattern, used historically in epidemiology (for example *Staphylococcus aureus*). Largely replaced by sequencing. |
| **Diagnostics and biosensors** | Reporter phages carrying luciferase or fluorescent protein genes can detect viable target bacteria (for example mycobacteria). |
| **Molecular biology tools** | T4 DNA ligase, T4 polynucleotide kinase, T7 RNA polymerase (used for *in vitro* transcription and protein expression systems), φ29 DNA polymerase (used for whole-genome and rolling-circle amplification), λ vectors and in vitro packaging extracts for cloning, Cre–*lox* recombination from P1, λ Red recombination for bacterial genome engineering, and integrase-based site-specific recombination systems. |
| **Dairy fermentation** | Phage infection of starter cultures (for example *Lactococcus*, *Streptococcus thermophilus*) is a recurring industrial problem. Selecting phage-resistant starter strains, including those with CRISPR spacers, is a standard countermeasure. |
| **Nanotechnology and materials** | Filamentous phage used as scaffolds for nanomaterials. |
| **Vaccine delivery** | Phage particles used to present antigens (research stage). |

---

### Experimental Approaches

#### Core assays

| Method | Procedure | Readout |
| --- | --- | --- |
| **Phage isolation (enrichment)** | Sample (sewage, soil, water) is filtered to remove cells, mixed with host culture and growth medium, incubated, then re-filtered and tested for lysis | Plaques on a host lawn |
| **Double-agar overlay plaque assay** | Dilute phage, mix with host in soft agar, pour onto a hard agar plate, incubate | PFU/mL |
| **Spot assay** | Spot dilutions of phage onto a lawn | Clearing zones, quick host range screens |
| **Efficiency of plating (EOP)** | Compare titer on a test strain with titer on the reference host | Relative infectivity |
| **Adsorption assay** | Mix phage and cells, remove cells at intervals by centrifugation, titrate free phage | Adsorption rate constant |
| **One-step growth curve** | Synchronize infection and measure PFU over time | Latent period, burst size |
| **Lysogen test** | Induce candidate lysogens (for example with mitomycin C or UV) and test supernatant for phage | Presence of inducible prophage |
| **Transduction assay** | Prepare lysate from a donor marked with an antibiotic resistance gene, infect recipient, select for the marker | Transduction frequency |
| **Phage purification** | Concentration by polyethylene glycol precipitation and purification by cesium chloride density gradient or other methods | Pure phage for sequencing, microscopy, or therapy |
| **Electron microscopy** | Negative stain TEM or cryo-EM | Morphology, structure |
| **Sequencing and annotation** | Extract phage DNA or RNA, sequence, assemble, predict genes | Genome, lifestyle prediction, relationship to known phages |
| **Host range testing** | Test phage against a panel of strains | Host range matrix |

#### Typical workflow: isolating and characterizing a new phage

1. **Sample and enrich:** Collect environmental sample, add to log-phase host and medium, incubate several hours to overnight.
2. **Clarify and sterilize:** Centrifuge and filter through a 0.22 µm filter to remove bacteria.
3. **Plaque assay:** Plate dilutions with the host, pick a single plaque, and re-plate repeatedly (**plaque purification**) to ensure a clonal stock.
4. **Amplify:** Grow a high-titer stock and determine titer.
5. **Characterize:** Host range, one-step growth, adsorption, stability, morphology by TEM, genome sequence.
6. **Assess lifestyle and safety:** Look for integrase or repressor genes, toxin or antibiotic resistance genes, and confirm by experiment.

---

### Quantitative Tools

#### Phage titer (PFU/mL)

$$\text{titer (PFU/mL)} = \frac{\text{plaques counted}}{d \times V}$$

where $d$ is the dilution factor of the plated sample (for example $10^{-6}$) and $V$ is the volume plated in mL.

**Worked example:** 47 plaques are counted on a plate that received 0.1 mL of a $10^{-6}$ dilution.

$$\text{titer} = \frac{47}{10^{-6} \times 0.1} = \frac{47}{10^{-7}} = 4.7\times10^{8}\ \text{PFU/mL}$$

**Output:** The stock contains about $4.7\times10^{8}$ PFU/mL. Plates with about 30 to 300 plaques are usually used for counting because counts outside this range are less reliable.

#### Multiplicity of infection and the Poisson distribution

The **MOI** $m$ is the ratio of phage particles to bacterial cells. If adsorption is random, the number of phages $k$ attached to a cell follows a **Poisson distribution**:

$$P(k) = \frac{m^{k} e^{-m}}{k!}$$

**Worked example ($m = 1$):**

$$P(0) = e^{-1} \approx 0.368,\quad P(1) = e^{-1} \approx 0.368,\quad P(\geq 2) = 1 - 0.736 = 0.264$$

**Output:** About 36.8% of cells are uninfected, 36.8% have one phage, and 26.4% have two or more.

**Worked example ($m = 5$):** The fraction of cells receiving no phage is $e^{-5} \approx 0.0067$, so about 99.3% of cells are infected. High MOI is therefore used when all cells must be infected (for example in synchronized one-step growth experiments, or to ensure lysis of a culture), and low MOI is used to ensure that each infected cell is infected by one phage.

#### Adsorption kinetics

If free phage ($P$) adsorb to bacteria ($B$) at a constant bacterial density with an adsorption rate constant $k$ (mL per minute per cell), the free phage decline exponentially:

$$P(t) = P_0\, e^{-kBt}$$

**Worked example:** $k = 2\times10^{-9}$ mL/min and $B = 10^{8}$ cells/mL give $kB = 0.2\ \text{min}^{-1}$.

$$t_{1/2} = \frac{\ln 2}{kB} = \frac{0.693}{0.2} \approx 3.5\ \text{min}$$

After 10 minutes: $P/P_0 = e^{-0.2\times10} = e^{-2} \approx 0.135$.

**Output:** Free phage half-life is about 3.5 minutes, and about 13.5% remain unadsorbed after 10 minutes. The rate constant depends on the phage and host and is measured experimentally.

#### Burst size from a one-step growth curve

$$B_{\text{burst}} = \frac{N_{\text{plateau}} - N_{\text{initial free}}}{C_{\text{infected}}}$$

where $N_{\text{plateau}}$ is the PFU/mL after lysis, $N_{\text{initial free}}$ is the free phage background just before lysis, and $C_{\text{infected}}$ is the number of infected cells (infective centers) per mL.

**Worked example:** There are $2.0\times10^{6}$ infective centers per mL and the plateau is $3.0\times10^{8}$ PFU/mL with a negligible free-phage background.

$$B_{\text{burst}} = \frac{3.0\times10^{8}}{2.0\times10^{6}} = 150$$

**Output:** Each infected cell released about 150 progeny on average.

#### Phage–bacteria population model and the proliferation threshold

A simple model (ignoring the latent period and many complications) is:

$$\frac{dB}{dt} = rB\left(1-\frac{B}{K}\right) - kBP$$



$$\frac{dP}{dt} = b\,kBP - mP$$

where $r$ is bacterial growth rate, $K$ is carrying capacity, $k$ is the adsorption rate constant, $b$ is burst size, and $m$ is the phage decay (loss) rate. Phages increase only if $\frac{dP}{dt} > 0$, which requires:

$$B > B_{t} = \frac{m}{bk}$$

**Worked example:** $m = 0.002\ \text{min}^{-1}$, $b = 100$, $k = 2\times10^{-9}$ mL/min.

$$B_{t} = \frac{0.002}{100 \times 2\times10^{-9}} = \frac{0.002}{2\times10^{-7}} = 10^{4}\ \text{cells/mL}$$

**Output:** Phages can amplify only when bacterial density exceeds about $10^{4}$ cells/mL. Below this proliferation threshold, phages decay faster than they replicate. [Inference] This density dependence is one reason that therapy designs distinguish between phages that actively amplify at the infection site and phages applied at doses high enough to kill without amplification, but real infections involve spatial structure, immune responses, and biofilms that this model ignores.

#### Python: titer and a minimal population simulation

```python
def titer_pfu_per_ml(plaques, dilution, volume_ml):
    return plaques / (dilution * volume_ml)

def poisson_fractions(moi):
    import math
    p0 = math.exp(-moi)
    p1 = moi * math.exp(-moi)
    return {"P0": p0, "P1": p1, "P_ge2": 1.0 - p0 - p1}

def simulate(B0=1e6, P0=1e4, r=0.02, K=1e9, k=2e-9, b=100.0, m=0.002,
             dt=0.1, t_end=1500.0):
    # Euler integration; time in minutes; B and P in cells/mL and PFU/mL
    B, P, t = B0, P0, 0.0
    out = []
    while t < t_end:
        dB = r * B * (1.0 - B / K) - k * B * P
        dP = b * k * B * P - m * P
        B = max(B + dB * dt, 0.0)
        P = max(P + dP * dt, 0.0)
        t += dt
        out.append((t, B, P))
    return out

print("Titer:", titer_pfu_per_ml(47, 1e-6, 0.1))
print("MOI 1:", poisson_fractions(1.0))
run = simulate()
print("Final B, P:", run[-1][1], run[-1][2])
```

[Inference] Based on the equations, the titer line should print $4.7\times10^{8}$, the MOI 1 line should give about 0.368, 0.368, and 0.264, and the simulation should show phage amplification followed by a decline in bacterial density, with outcomes depending on the parameters. The code has not been executed here. The model has no latent period, no resistance, and no spatial structure, so its output illustrates logic rather than predicting real dynamics.

#### Efficiency of plating

$$\text{EOP} = \frac{\text{titer on test strain}}{\text{titer on reference host}}$$

**Worked example:** A phage gives $5\times10^{9}$ PFU/mL on its reference host and $5\times10^{6}$ PFU/mL on a test strain, so EOP $= 10^{-3}$. This indicates the test strain is permissive at a much lower efficiency (for example due to partial defenses or poor receptor binding).

---

### Common Misconceptions

- **"Phages can infect human cells."** Phages infect bacteria (and archaea for archaeal viruses). They do not replicate in human cells, although they can interact with the immune system and be taken up by cells.
- **"All phages kill their host."** Temperate phages can enter lysogeny, and filamentous phages can replicate without killing the cell.
- **"Lysogeny is harmless to the host."** Prophages can carry toxin and virulence genes and can kill the host when induced.
- **"Phage therapy is a brand-new idea."** It dates to the 1910s and has been used continuously in some countries, with renewed interest because of antibiotic resistance.
- **"Phages are always highly specific."** Specificity ranges from a single strain to multiple species, depending on the phage and its receptor.
- **"Bacteria have only one defense, CRISPR."** Bacteria have a large and diverse set of defenses, and many cells carry several at once.
- **"Phage resistance is permanent."** Resistance often carries a fitness cost, can be reversible (phase variation), and phages can evolve to overcome it.
- **"The three traditional tail-morphology families are current formal taxa."** They have been abolished by ICTV in favor of a class-level grouping, though the terms remain in common descriptive use.
- **"A plaque proves that a phage kills all the cells."** Turbid plaques often contain lysogens or resistant mutants that survive within the zone.
- **"Phages that are good in the laboratory are good as medicines."** A therapeutic phage must also lack toxin and lysogeny genes, be stable and producible, and be active under infection conditions.

---

### Checkpoints

Try to answer before reading the answers.

1. What did the Hershey–Chase experiment show, and how did phage structure make it possible?
2. In phage λ, what determines whether an infected cell becomes a lysogen?
3. What is the difference between generalized and specialized transduction?
4. How does a holin–endolysin system lyse a Gram-negative cell, and what extra component is needed?
5. Why is CRISPR described as an adaptive immune system?
6. A plate receiving 0.1 mL of a $10^{-5}$ dilution has 120 plaques. What is the titer?
7. At an MOI of 2, what fraction of cells receive no phage?

**Checkpoint Answers**

1. It showed that DNA, not protein, is the genetic material. T2 phage protein was labeled with ³⁵S and DNA with ³²P. After infection and brief agitation (blending) to strip phage particles from cell surfaces, most ³²P was found with the cells and most ³⁵S in the removed phage "ghosts." This was possible because the phage injects its genome and leaves the protein coat outside.
2. The balance between CI (repressor) and Cro, tipped by the CII protein. High CII (stabilized by CIII and favored by high MOI and poor growth conditions) activates production of CI and integrase, leading to lysogeny. Low CII allows Cro and late gene expression, leading to lytic growth.
3. In generalized transduction, any host DNA can be mistakenly packaged into a phage head during headful packaging. In specialized transduction, imprecise excision of a prophage carries only the bacterial genes adjacent to the integration site.
4. The holin forms holes in the inner membrane at a programmed time, allowing the endolysin to reach and degrade peptidoglycan. In Gram-negative cells, a spanin complex is also required to disrupt the outer membrane.
5. Because it acquires new spacers from invaders during infection, stores them in the genome, and uses them to recognize and destroy the same invaders in the future, and the memory is heritable.
6. $\text{titer} = \dfrac{120}{10^{-5} \times 0.1} = \dfrac{120}{10^{-6}} = 1.2\times10^{8}\ \text{PFU/mL}$.
7. $P(0) = e^{-2} \approx 0.135$, so about 13.5% of cells receive no phage.

---

**Conclusion**

Bacteriophages are bacterial viruses that range from tiny RNA and ssDNA particles to jumbo-genome tailed phages. Their infection cycle runs from receptor-specific adsorption and genome injection, through host takeover, replication, assembly, and DNA packaging, to lysis (or chronic release). Temperate phages add lysogeny, an integrated or plasmid-like prophage state controlled by genetic switches such as the one in λ, and they transfer genes through transduction and lysogenic conversion. Bacteria counter phages with receptor changes, restriction–modification, CRISPR–Cas, abortive infection, and many other defense systems, and phages counter with modified genomes and anti-defense proteins, which drives a continuous evolutionary arms race. Phages shape microbial ecology and nutrient cycling, and they have provided tools and concepts for molecular biology, from the Hershey–Chase experiment to phage display, polymerases and ligases, and the CRISPR revolution. They are also being developed as therapeutics, food-safety agents, and diagnostics, with efficacy, standardization, and regulation still developing.

---

**Related Topics**

- Phage lambda genetic switch and bistable regulatory circuits
- Lysogeny, prophage induction, and the SOS response
- Transduction, mobile genetic elements, and horizontal gene transfer
- CRISPR–Cas systems: diversity, mechanism, and genome editing applications
- Restriction–modification systems and restriction enzymes in cloning
- Bacterial anti-phage defense systems and phage counter-defenses
- Phage therapy: clinical studies, pharmacology, and regulation
- Phage display and directed evolution
- Jumbo phages and the phage nucleus
- Phage ecology: the viral shunt and marine virology
- Human gut virome and crAss-like phages
- Virus structure and capsid symmetry
- Viral classification and the Baltimore scheme
- Archaeal viruses and their unusual morphologies