## Lytic and Lysogenic Cycles


**Scope note:** The molecular detail below comes mainly from the temperate bacteriophage λ (lambda) infecting *Escherichia coli*, which is the best-characterized model for the lysis–lysogeny decision. Other temperate phages use different regulators, integration mechanisms, and decision inputs. Animal virus latency is described as a functional parallel, not as an identical process. Timings, burst sizes, and frequencies are approximate and depend on the strain, medium, temperature, and growth state.

---

### Learning Roadmap and Prerequisites

We need the following building blocks first, because the two cycles are two different answers to the same question: what should a viral genome do after it enters a cell? Each has a short refresher.

| Prerequisite | Concise refresher |
| --- | --- |
| **Virus, virion, bacteriophage** | A virus is an obligate intracellular parasite. The **virion** is the infectious particle (genome plus protein coat). A **bacteriophage** (phage) is a virus that infects bacteria. |
| **Host takeover** | Viruses use the host's ribosomes, nucleotides, amino acids, and energy. They redirect these to make viral components. |
| **Transcription control** | A **promoter** is where RNA polymerase starts. A **repressor** binds an **operator** DNA site and blocks transcription. An **activator** helps polymerase start. **Antitermination** lets polymerase read past a stop signal. |
| **Cooperative binding** | Two proteins bound next to each other can bind more tightly than either alone. This produces sharp, switch-like responses. |
| **Feedback and bistability** | **Positive feedback** (a product promotes its own production) and **mutual repression** (two products inhibit each other) can create two stable states, with a cell committed to one or the other. |
| **Site-specific recombination** | An enzyme cuts and rejoins DNA at short specific sequences (**attachment sites**), allowing a DNA element to insert into or leave a chromosome. |
| **SOS response** | After DNA damage, the protein **RecA** binds single-stranded DNA and becomes active (RecA*). RecA* stimulates self-cleavage of the repressor **LexA**, which switches on DNA repair genes. |
| **Counting infectious particles** | A **plaque** is a clear zone in a bacterial lawn made by phage killing. A **plaque-forming unit (PFU)** is one infectious particle. The **multiplicity of infection (MOI)** is the ratio of phage particles to cells. |
| **Retroviruses and latency (for animal viruses)** | **Reverse transcriptase** copies RNA into DNA. An **integrase** inserts that DNA into the host genome. **Latency** is a state in which a virus genome persists without producing virions. |

**Checkpoint (before continuing):** Can you explain how two proteins that repress each other's genes can lock a cell into one of two states? If not, reread the feedback and bistability row. This idea is the logic of the molecular switch described below.

---

### Concrete Starting Point: Clear Plaques and Turbid Plaques

Start with a specific observation, then extract principles.

**Example:** Phage T4 and phage λ are each plated on a lawn of *E. coli*.

- **T4 produces clear plaques.** Every infected cell lyses, and no cell inside the plaque survives.
- **λ produces turbid (cloudy) plaques.** The plaque center contains growing bacteria. When cells are picked from the turbid center and streaked, many colonies are found to be **immune** to λ. They also release λ phage spontaneously at low frequency, and can be induced to release large numbers of phage by DNA-damaging treatment.

**Observed result (historically established):** λ has two possible fates for an infected cell. In the **lytic cycle** the cell is destroyed and releases progeny. In the **lysogenic cycle** the phage genome persists quietly inside a surviving cell as a **prophage**. The surviving cell is called a **lysogen**, and the term "lysogeny" means "capacity to produce lysis." André Lwoff's work in the 1950s established this picture.

**Questions this raises:**

1. What does each cycle involve, step by step?
2. Where is the phage genome during lysogeny, and how is it copied?
3. What makes an infected cell choose lysis or lysogeny?
4. What flips a lysogen back to the lytic path?
5. Do animal viruses have equivalent states?
6. What does a prophage do to its host?

These questions organize the rest of this reference.

---

### Core Principle: Two Strategies, One Genome

**Key Points**

- **Lytic cycle:** The virus uses the host to make many progeny and then releases them, usually by destroying the cell.
- **Lysogenic cycle:** The viral genome is maintained in the host in a quiescent form (the **prophage**) and copied along with the host genome, with no progeny released.
- **Virulent phages** can only follow the lytic cycle. **Temperate phages** can follow either, and the choice is made after each infection.
- The lysogenic state is **reversible**. A prophage can be **induced** and switch to the lytic program.
- The two strategies are two ways of maximizing the number of copies of the viral genome over time:
  - Lysis produces many copies quickly, at the cost of the host.
  - Lysogeny produces copies at the rate of host division, and preserves the host as a resource for later.
- The decision responds to cell condition and infection conditions (for example how many phage genomes entered the cell and how well the cell is growing), and can be influenced by signaling molecules.
- Prophages often carry genes that change the host's properties (**lysogenic conversion**), including genes for toxins.
- Animal viruses show functionally similar persistence (herpesvirus latency, retroviral proviruses, hepatitis B virus cccDNA), but the molecular details and terms differ.

---

### The Lytic Cycle

#### Overview

(Cycle overview diagram follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img">
<title>Lytic and Lysogenic Cycles of a Temperate Phage (svg_diagram)</title>
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Lytic and Lysogenic Cycles of a Temperate Phage (svg_diagram)</text>
<rect x="360" y="44" width="180" height="36" rx="8" fill="#d8e8fb" stroke="#555555" />
<text x="450" y="67" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Free phage particle</text>
<line x1="450" y1="80" x2="450" y2="108" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<rect x="330" y="110" width="240" height="40" rx="8" fill="#d8e8fb" stroke="#555555" />
<text x="450" y="135" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Adsorption and DNA injection</text>
<line x1="450" y1="150" x2="450" y2="183" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<polygon points="450,185 570,240 450,295 330,240" fill="#fff3b0" stroke="#555555" stroke-width="2" />
<text x="450" y="236" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Lysis or lysogeny?</text>
<text x="450" y="254" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">decision</text>
<rect x="40" y="205" width="210" height="44" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="145" y="224" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Lytic: early genes,</text>
<text x="145" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">host takeover</text>
<rect x="40" y="275" width="210" height="44" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="145" y="294" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Genome replication,</text>
<text x="145" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">late gene expression</text>
<rect x="40" y="345" width="210" height="44" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="145" y="364" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Assembly and</text>
<text x="145" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DNA packaging</text>
<rect x="40" y="415" width="210" height="44" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="145" y="434" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Holin and endolysin: lysis,</text>
<text x="145" y="450" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">progeny released</text>
<rect x="650" y="205" width="210" height="44" rx="8" fill="#e3f3d9" stroke="#555555" />
<text x="755" y="224" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Lysogenic: repressor and</text>
<text x="755" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">integrase made</text>
<rect x="650" y="275" width="210" height="44" rx="8" fill="#e3f3d9" stroke="#555555" />
<text x="755" y="294" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Integration at attB:</text>
<text x="755" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">prophage formed</text>
<rect x="650" y="345" width="210" height="44" rx="8" fill="#e3f3d9" stroke="#555555" />
<text x="755" y="364" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Lysogen divides:</text>
<text x="755" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">prophage copied with host</text>
<rect x="650" y="415" width="210" height="44" rx="8" fill="#e3f3d9" stroke="#555555" />
<text x="755" y="434" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Induction: SOS, RecA*,</text>
<text x="755" y="450" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">repressor cleavage</text>
<line x1="330" y1="240" x2="252" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<text x="290" y="212" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Cro favored</text>
<line x1="570" y1="240" x2="648" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<text x="610" y="212" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">CI favored</text>
<line x1="145" y1="249" x2="145" y2="273" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<line x1="145" y1="319" x2="145" y2="343" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<line x1="145" y1="389" x2="145" y2="413" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<line x1="755" y1="249" x2="755" y2="273" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<line x1="755" y1="319" x2="755" y2="343" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<line x1="755" y1="389" x2="755" y2="413" stroke="#333333" stroke-width="2" marker-end="url(#cyc)" />
<path d="M650,437 L300,437 L300,297 L254,297" fill="none" stroke="#aa0000" stroke-width="2" marker-end="url(#cyc)" />
<text x="475" y="429" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#aa0000">excision, then lytic program resumes</text>
<text x="450" y="495" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Schematic: regulator names follow phage lambda; other temperate phages differ in detail.</text>
</svg>

#### Stages of the lytic cycle (phage)

| Stage | What happens | Key points |
| --- | --- | --- |
| **1. Adsorption** | The phage binds a specific receptor on the cell surface (outer membrane protein, lipopolysaccharide, pilus, flagellum, or wall component). | Binding is usually reversible at first and then irreversible. Receptor specificity sets the host range. |
| **2. Penetration** | The genome is delivered into the cytoplasm, while the capsid usually stays outside. | Tailed phages inject DNA through the tail. The pressure of tightly packaged DNA is thought to contribute. |
| **3. Early gene expression (host takeover)** | Early genes are transcribed by host RNA polymerase (sometimes modified by phage proteins). They encode regulators, replication proteins, and inhibitors of host defenses and host processes. | Many phages degrade host DNA, inhibit host RNA polymerase, or redirect nucleotide metabolism. |
| **4. Replication and late gene expression** | The genome is copied many times. Late genes encode structural proteins, packaging proteins, and lysis proteins. | A switch (for example an antiterminator in λ, or a new sigma factor in some phages) turns on late genes. |
| **5. Assembly and packaging** | Heads, tails, and fibers are assembled. An ATP-driven motor packages DNA into empty procapsids. | Head and tail often assemble separately and then join. |
| **6. Lysis and release** | A **holin** forms holes in the inner membrane at a genetically programmed time. An **endolysin** degrades peptidoglycan. In Gram-negative cells a **spanin** disrupts the outer membrane. | Lysis timing sets the **latent period**, and the number of progeny released is the **burst size**. |

**Key Points**

- The **eclipse period** is the time after infection during which no infectious particles can be recovered from artificially broken cells, because no complete virions have formed yet. The **latent period** is the time during which no free phage appears in the culture, because the cells are still intact.
- For λ the latent period is approximately 40 to 60 minutes at 37 °C in rich medium, and burst size is on the order of 100, but both depend strongly on conditions.
- Rapid lysis gives an earlier release with fewer progeny, and delayed lysis gives a larger burst but later release. [Inference] The timing is thought to be shaped by selection to suit host density and growth conditions.

#### The lytic cycle in animal viruses (functional parallel)

Many animal viruses follow a lytic or productive pattern, with these general stages:

1. **Attachment** to a receptor.
2. **Entry** by endocytosis or membrane fusion.
3. **Uncoating** of the genome.
4. **Genome replication and expression** (details depend on the genome type).
5. **Assembly** of new virions.
6. **Release** by cell lysis (common in non-enveloped viruses) or by **budding** (enveloped viruses, where the cell may survive for a while).

The visible damage to infected cells (rounding, detachment, membrane changes, death) is called the **cytopathic effect (CPE)**. Not all productive infections kill the cell, and some release virions slowly for a long time (**chronic infection**).

---

### The Lysogenic Cycle

#### Overview

In lysogeny the phage genome is maintained as a **prophage**. Three features define the state:

1. **Repression of lytic genes.** A phage-encoded repressor shuts off the genes needed for virion production.
2. **Stable maintenance.** The prophage is passed to daughter cells at division, either by integration into the chromosome or as a separately replicating plasmid.
3. **Reversibility.** Specific signals (especially DNA damage) can trigger induction.

#### Forms of prophage

| Form | Mechanism | Examples |
| --- | --- | --- |
| **Integrated into the chromosome (site-specific)** | A phage integrase catalyzes recombination between a phage attachment site (*attP*) and a bacterial site (*attB*). The prophage is flanked by hybrid sites (*attL* and *attR*). | λ (into the *E. coli* chromosome between the *gal* and *bio* regions), P22, many others |
| **Plasmid prophage** | The phage genome replicates as a low-copy extrachromosomal DNA with its own partitioning system. | P1 (circular), N15 (linear with hairpin ends) |
| **Integrated by transposition** | The phage genome inserts at many positions by transposition and replicates by repeated transposition during the lytic cycle. | Mu |
| **Integrated by host recombinases** | The phage uses host enzymes (for example XerC and XerD) to integrate. | CTXφ (a filamentous phage of *Vibrio cholerae*) |

**Integration with λ in detail:**

- The linear phage DNA has single-stranded "sticky" ends (**cos** sites) that anneal and circularize inside the cell.
- The phage integrase **Int** (a tyrosine recombinase) with the host protein **IHF** catalyzes recombination between *attP* and *attB*, which share a short identical core sequence.
- The prophage is therefore a linear insertion in the chromosome flanked by *attL* and *attR*.
- **Excision** reverses this. It requires Int together with the excisionase **Xis** (and the host protein Fis), and regenerates *attP* and *attB*.

#### Immunity

A lysogen is protected from superinfection by the same phage (and closely related ones). The prophage repressor, present in the cell, binds the operators of any incoming genome and blocks its lytic transcription. The specificity of this immunity depends on the operator sequence, so phages with different operator specificities (**heteroimmune** phages) can still infect.

---

### The Molecular Switch in Phage λ

#### Components

| Element | Type | Role |
| --- | --- | --- |
| **$P_L$ and $P_R$** | Early promoters | Drive leftward and rightward early transcription |
| **N** | Antitermination protein | Lets RNA polymerase read through transcription terminators downstream of $P_L$ and $P_R$ |
| **Cro** | Repressor (lytic regulator) | Represses $P_{RM}$ and, at higher levels, represses early transcription |
| **CI** | Repressor (lysogenic regulator) | Represses $P_L$ and $P_R$, and activates its own promoter $P_{RM}$ |
| **CII** | Transcriptional activator | Activates $P_{RE}$ (for CI synthesis), $P_I$ (for integrase), and $P_{aQ}$ (an antisense promoter that reduces Q) |
| **CIII** | Protector protein | Helps protect CII from degradation |
| **Q** | Antiterminator for late genes | Needed for expression of the late operon (head, tail, lysis genes) |
| **Int and Xis** | Recombination proteins | Integration and excision |
| **FtsH (also called HflB)** | Host protease | Degrades CII |
| **$O_R1$, $O_R2$, $O_R3$** | Right operator sites | Binding sites for CI and Cro that control $P_R$ and $P_{RM}$ |

#### Operator logic

The right operator region contains three adjacent binding sites ($O_R1$, $O_R2$, $O_R3$) that overlap the promoters $P_R$ and $P_{RM}$.

| Regulator | Order of affinity | Effect |
| --- | --- | --- |
| **CI dimer** | $O_R1 > O_R2 > O_R3$ | Binds $O_R1$ first and, through cooperative binding, fills $O_R2$ next. CI at $O_R1$ blocks $P_R$. CI at $O_R2$ helps RNA polymerase start at $P_{RM}$, so CI **activates its own gene** (positive autoregulation). At high concentration CI also occupies $O_R3$ and blocks $P_{RM}$ (negative autoregulation). |
| **Cro dimer** | $O_R3 > O_R2 > O_R1$ | Binds $O_R3$ first, which blocks $P_{RM}$ and **shuts off CI synthesis**. At higher concentration it occupies $O_R2$ and $O_R1$ and blocks $P_R$, which lowers early gene expression and favors the late (lytic) program. |

**Key idea:** CI and Cro bind the same operator in opposite order. Each blocks the other's gene. This is **mutual repression**, and it supports two stable states:

- **Lysogenic state:** high CI, low Cro. CI maintains itself through positive feedback.
- **Lytic state:** high Cro, low CI. Cro blocks CI synthesis, and late gene expression proceeds.

```mermaid
flowchart TD
    A["Injected lambda DNA circularizes"] --> B["Early transcription from PL and PR"]
    B --> C["N antitermination extends transcripts"]
    C --> D["Cro, CII, CIII, and replication proteins made"]
    D --> E{"CII stabilized or degraded by FtsH?"}
    E --> F["CII stable: PRE, PI, and PaQ activated"]
    E --> G["CII degraded: no PRE activation"]
    F --> H["CI made, Int made, Q reduced by antisense RNA"]
    H --> I["CI binds OR1 and OR2: PL and PR repressed, PRM activated"]
    I --> J["Integration by Int and IHF: stable lysogen"]
    G --> K["Cro accumulates, binds OR3: PRM and CI shut off"]
    K --> L["Q expressed: late genes on"]
    L --> M["Replication, assembly, packaging, lysis"]
```

#### The lysis–lysogeny decision (establishment)

After infection both CI and Cro synthesis start, and the outcome depends on whether **CII** survives long enough to activate $P_{RE}$.

- **CII is unstable**, because the host protease FtsH degrades it.
- **CIII** helps protect CII from degradation.
- **More phage genomes per cell** means more CII is made in total, and CII activity can overcome degradation, so a **high MOI favors lysogeny**.
- **Poor nutrition or slow growth** is associated with lower FtsH activity (and other changes), so starved or slow-growing cells tend to lysogenize more often. In rich medium and fast growth, lysis is more frequent.
- [Inference] The decision can be understood as the phage estimating whether many phages and few remaining hosts are present, which would make killing the host less profitable. The molecular inputs, rather than an intention to estimate, are the amount of CII and the activity of the host protease.

**Single-cell observations:** In single-cell studies the number of phage genomes that enter a cell affects the probability of lysogeny, and genetically identical cells infected by the same number of phages can still make different choices, which reflects noise in gene expression. [Unverified] The exact quantitative dependence on genome number and cell state differs between experiments and conditions.

#### Maintenance of lysogeny

- CI dimers bind $O_R1$ and $O_R2$ (and the corresponding sites at the left operator, $O_L$), which blocks $P_R$ and $P_L$.
- CI at $O_R2$ stimulates $P_{RM}$, so CI is made continuously at a steady level.
- At very high CI concentration, CI occupies $O_R3$ and decreases $P_{RM}$ activity. This negative feedback limits CI level.
- The prophage is therefore stable for many generations, and spontaneous switching to the lytic state is rare.

#### Induction

**Induction** converts a lysogen back to the lytic program.

1. A DNA-damaging event (for example UV light, mitomycin C, or other agents) produces single-stranded DNA.
2. **RecA** binds this DNA and forms RecA*, which activates the SOS response.
3. RecA* stimulates **self-cleavage of CI** (CI cleaves itself in the same way that LexA does). The cleaved CI cannot dimerize and bind operators.
4. $P_L$ and $P_R$ become active, Cro is made, and the lytic regulators are expressed.
5. Int and Xis excise the prophage, the genome replicates, late genes are expressed, and the cell lyses.

**Other points:**

- **Spontaneous induction** occurs at a low frequency (often cited on the order of $10^{-5}$ per cell per generation for λ, though the value depends on the strain and conditions). It is probably caused by random fluctuations in CI level or by spontaneous SOS activity.
- A **temperature-sensitive repressor allele (cI857)** is inactive at about 42 °C. Shifting a culture to 42 °C causes thermal induction without DNA damage, and this property is widely used as a research tool and in some expression systems.
- Induction is an irreversible commitment once it passes a threshold, and the cell lyses.

---

### Other Regulatory Strategies for the Decision

The CI–Cro circuit is one solution among many.

| Strategy | Description | Example |
| --- | --- | --- |
| **Repressor with proteolytic self-cleavage** | The repressor responds directly to the SOS signal | λ CI, many lambdoid phages |
| **Anti-repressor proteins** | A phage protein binds the repressor and inactivates it | P22 Ant, phages with anti-repressors induced by SOS |
| **Plasmid-prophage maintenance by partition and addiction systems** | The prophage persists as a plasmid, with a toxin–antitoxin-like system that kills cells that lose it | P1 |
| **Communication between phages (arbitrium)** | A small peptide made by infecting phages accumulates over successive infections and tilts the decision toward lysogeny | Reported for *Bacillus* phages of the SPbeta group (AimP peptide, AimR receptor) |
| **Interception of host signals** | A phage receptor responds to a bacterial signaling molecule | Reported for a *Vibrio* phage that responds to a host quorum-sensing signal |
| **Transposition-based lysogeny** | The prophage is not excised, and the repressor keeps lytic transcription off | Mu |

**Arbitrium in more detail (reported):** Phages of the SPbeta group produce a short peptide (AimP) during infection. The peptide is imported into cells, where it binds the receptor AimR. AimR is a transcription factor that otherwise activates a gene (*aimX*) that promotes the lytic path, and binding of the peptide to AimR switches this off. When many phages have recently infected a population, the peptide has accumulated, and later infections tend toward lysogeny. [Inference] This is interpreted as the phage "counting" previous infections to decide when few hosts remain.

---

### Lysogenic Conversion

A prophage can carry **accessory genes** (**morons** or cargo genes) that are expressed in the lysogen and change its properties. This is **lysogenic conversion**.

| Host | Converted trait | Prophage |
| --- | --- | --- |
| *Corynebacterium diphtheriae* | Diphtheria toxin | Corynephage β |
| *Vibrio cholerae* | Cholera toxin | CTXφ (a filamentous phage that integrates) |
| Shiga toxin-producing *E. coli* | Shiga toxin | Lambdoid prophages, where toxin genes are expressed during induction |
| *Staphylococcus aureus* | Panton–Valentine leukocidin, immune evasion proteins | Various prophages |
| *Clostridium botulinum* (some types) | Botulinum neurotoxin | Phage or phage-like elements in certain toxin types |
| *Salmonella* | Effector proteins and other virulence factors | Several prophages |
| Various bacteria | Superinfection exclusion, resistance to other phages | Many prophages |

**Key points:**

- Toxin production can be tied to the lytic program. For Shiga toxin phages the toxin gene lies in the late region and its expression and release increase on induction. [Unverified] Whether specific antibiotic treatments increase toxin release in patients is a clinical question that is still debated, so consult current clinical sources.
- Prophage-derived DNA can make up a substantial percentage of a bacterial genome, and many strains of the same species differ in their prophage content.
- Prophages can benefit their host (immunity to other phages, new metabolic or virulence traits), and some are lost or degraded and become **cryptic prophages** that can no longer make virions but may still carry functions.

---

### Beyond the Two Cycles: Other Infection Outcomes

| Outcome | Description | Examples |
| --- | --- | --- |
| **Acute productive infection (lytic)** | Rapid progeny production with cell death | T4, T7, many animal viruses |
| **Chronic (continuous release) infection** | Progeny are released without killing the cell, usually by budding or extrusion | Filamentous phage M13; some enveloped animal viruses |
| **Lysogeny** | Genome maintained as a prophage | λ, P22, P1 |
| **Pseudolysogeny** | The phage genome enters a host that is not growing well and persists without either integrating or replicating productively. Growth resumption can lead to lysis or lysogeny. | Reported in diverse environments with starving cells |
| **Carrier state** | A culture contains both infected and uninfected cells, with spreading kept in check | Described in cultures with resistant cells |
| **Abortive infection** | The infection fails, often because the cell dies or arrests as a defense | Abi systems |

**Key point:** "Lytic" and "lysogenic" are the two best-characterized endpoints, but many infections do not fit neatly into either.

---

### Latency and Persistence in Animal Viruses

Animal viruses do not undergo "lysogeny" (the term belongs to bacteria and phages), but several establish **latent** or **persistent** infections that are functionally similar.

| Virus | Latent or persistent state | Cell type | Genome form | Reactivation |
| --- | --- | --- | --- | --- |
| **Herpes simplex virus** | Latency | Sensory neurons | Circular episome with chromatin, with a few transcripts (latency-associated transcripts) | Stress, immune suppression, UV and other triggers can lead to reactivation and shedding. [Unverified] The exact triggers and mechanisms are not fully understood. |
| **Varicella-zoster virus** | Latency after chickenpox | Sensory ganglia | Episome | Reactivation as shingles, often with age or immune decline |
| **Epstein–Barr virus** | Latency programs (restricted gene expression) | B cells | Episome replicated by the host with the viral EBNA1 protein | Reactivation to a lytic cycle under some conditions |
| **Cytomegalovirus** | Latency | Myeloid lineage cells | Episome | Reactivation in immune suppression |
| **HIV-1 (retrovirus)** | **Integrated provirus** with a latent reservoir | Resting memory CD4+ T cells | Provirus integrated in the host genome | Cell activation can restart expression. Antiretroviral therapy does not remove the reservoir, and treatment interruption is generally followed by viral rebound. |
| **Hepatitis B virus** | Persistent nuclear **cccDNA** (covalently closed circular DNA) | Hepatocytes | Minichromosome in the nucleus | Persists under antiviral therapy and is a barrier to cure |
| **Human papillomavirus** | Episomal persistence in basal epithelial cells; integration in some cancers | Epithelial cells | Episome, sometimes integrated | Persistent infection with high-risk types is associated with cancer, and integration alters viral oncogene expression |

**Comparison between phage lysogeny and animal virus latency**

| Feature | Phage lysogeny | Animal virus latency or persistence |
| --- | --- | --- |
| Typical genome location | Integrated or plasmid | Integrated (retroviruses), or episomal (many DNA viruses) |
| Integration required? | Not for all phages (P1 is a plasmid) | Required for retroviruses, not for herpesviruses |
| Gene expression | Repressor and a few other genes | Restricted set of genes or noncoding RNAs |
| Trigger for reactivation | Often DNA damage (SOS) | Varied, often immune status, cell activation, or stress |
| Effect on host | Immunity to superinfection, conversion traits | Immune evasion, persistence, tumor risk in some cases |
| Terminology | Lysogeny, prophage, induction | Latency, provirus, reactivation |

**Key points:**

- Retroviral **integration is obligatory** for the life cycle, and an integrated provirus is therefore not necessarily "dormant." It can be transcribed in an active infection.
- Latency is a major obstacle to curing several chronic viral infections, because latent genomes are not targeted by drugs that act on replication.

---

### Lytic versus Lysogenic: Comparison

| Feature | Lytic cycle | Lysogenic cycle |
| --- | --- | --- |
| Fate of the host cell | Destroyed (lysed) | Survives and divides |
| Viral genome | Replicated independently, many copies | Prophage, copied with the host |
| Gene expression | Most or all viral genes | Mainly the repressor (and some other genes) |
| Progeny virions | Yes, many | None (unless induced) |
| Time scale | Minutes to an hour per cycle | Generations |
| Which viruses | Virulent and temperate phages | Temperate phages only |
| Effect on host properties | Cell death | Immunity, possible new traits (lysogenic conversion) |
| Reversibility | Not reversible once committed | Reversible by induction |
| Typical plaque | Clear | Turbid |
| Effect on population | Killing, release of nutrients | Spread of the viral genome with host growth, gene transfer |

---

### Ecology and Evolution

**Key Points**

- Many bacterial genomes contain one or more prophages, so lysogeny is common in nature.
- [Unverified] Estimates of the fraction of bacteria carrying prophages vary widely by group and sampling approach.
- **Spontaneous induction** produces a steady background of free phages in many environments, which can kill competing, non-immune strains. A lysogen can therefore use its prophage as a weapon (a "microbial warfare" model). This is the same mechanism by which a lysogen can be a "carrier" of phages that kill sensitive neighbors.
- A hypothesis called **piggyback-the-winner** proposes that lysogeny is favored when host cells are abundant and growing well, because the phage can spread with a successful host. This contrasts with the **kill-the-winner** model, in which lytic phages preferentially infect abundant hosts. [Unverified] The relative importance of these patterns in natural communities is still debated, so treat them as hypotheses.
- **Transduction** (phage-mediated transfer of host DNA) accompanies both cycles and contributes to horizontal gene transfer.
- Prophages can become **domesticated**, with their genes co-opted by the host for functions such as bacteriocins, gene transfer agents, or defense.
- Temperate phages can bring defense genes (for example anti-phage systems) to their hosts, so lysogeny can protect against other phages.

---

### Applications

| Application | Relevance of the cycle |
| --- | --- |
| **Phage therapy selection** | Strictly lytic (virulent) phages are generally preferred, because temperate phages can integrate, can carry toxin or resistance genes, and may not kill reliably. Genomic screening for integrase and repressor genes helps exclude temperate phages. [Inference] Sequence-based lifestyle prediction has an error rate, so experimental tests of lysogeny are still useful. |
| **Cloning vectors** | λ-based vectors use the packaging of DNA into phage heads in vitro to deliver large inserts efficiently. |
| **Regulated expression systems** | The thermosensitive cI857 repressor and the λ $P_L$ promoter provide temperature-inducible gene expression. |
| **Genetic engineering tools** | Phage integrases (for example from λ and other phages) are used for site-specific recombination in genome engineering. |
| **Gene therapy and biotechnology** | Retroviral and lentiviral vectors exploit integration, and AAV vectors mostly remain episomal. Choice of vector depends on whether persistent or transient expression is wanted. |
| **Antiviral strategies against latency** | Strategies to reduce latent reservoirs (for example, reactivate and kill, or block and lock) are subjects of research. [Unverified] Their clinical status changes, so check current literature. |
| **Food and industrial microbiology** | In dairy fermentation, lysogenic starter cultures can release phage on induction and infect other strains. Selecting strains without inducible prophages is a standard consideration. |

---

### Experimental Approaches

#### Identifying and characterizing lysogeny

| Method | Procedure | Readout |
| --- | --- | --- |
| **Plaque morphology** | Plate phage on a susceptible host lawn | Turbid plaques suggest lysogeny. Clear plaques suggest a lytic phage or a clear-plaque mutant. |
| **Isolation of putative lysogens** | Pick surviving cells from the center of a turbid plaque and purify by repeated streaking | Candidate lysogen clones |
| **Immunity test** | Spot the same phage on a lawn of the clone | Lysogens resist the phage that formed them |
| **Spontaneous release** | Test the culture supernatant for plaque-forming phage | Low-level phage release |
| **Induction** | Treat with mitomycin C, UV, or heat (for cI857 prophages) and measure phage titer or culture lysis | Large increase in free phage and a drop in culture density |
| **PCR across *attL* and *attR*** | Amplify junctions between prophage and host DNA | Confirmation of integration and site |
| **Genome sequencing** | Search for integrase and repressor genes and prophage regions | Prediction of prophages |
| **Curing** | Select for loss of the prophage (for example, using conditions or mutations that remove it) | Isolation of a non-lysogenic derivative |

**Historical genetic approach:** λ mutants that produce clear plaques (**clear mutants**, in genes *cI*, *cII*, and *cIII*) are unable to establish lysogeny, which showed that these genes are required for it. *cI* mutants cannot make repressor at all, and *cII* and *cIII* mutants are defective in establishment.

#### Lytic cycle measurements

| Method | Readout |
| --- | --- |
| **One-step growth curve** | Latent period and burst size |
| **Adsorption assay** | Rate of adsorption |
| **Plaque assay** | Phage titer in PFU/mL |
| **Time-lapse microscopy** | Single-cell lysis timing, and lysis versus lysogeny outcomes (using fluorescent reporters) |

#### Workflow: measuring the lysogenization frequency

1. Grow the host to mid-log phase and wash the cells.
2. Infect at a defined MOI (for example 5) for a fixed adsorption time, then dilute or add antiserum to stop further infection.
3. Plate on medium that selects lysogens (for example using a phage carrying an antibiotic resistance marker, or by testing survivors for immunity).
4. Count the total number of infected cells (calculated from the MOI and the Poisson distribution, or measured directly) and the number of lysogens.
5. Calculate the **lysogenization frequency** and repeat at different MOIs and growth conditions.

---

### Quantitative Tools

#### Poisson distribution of phages per cell

If phages adsorb at random, the number $k$ of phages per cell at MOI $m$ follows:

$$P(k)=\frac{m^{k}e^{-m}}{k!}$$

The fraction of cells receiving at least $k_{\min}$ phages is:

$$P(k\ge k_{\min})=1-\sum_{k=0}^{k_{\min}-1}\frac{m^{k}e^{-m}}{k!}$$

**Worked example ($m=1$):**

$$P(0)=e^{-1}\approx0.368,\quad P(1)\approx0.368,\quad P(\ge2)=1-0.736=0.264$$

**Worked example ($m=3$):**

$$P(\ge2)=1-e^{-3}(1+3)=1-4(0.0498)\approx0.801$$

**Output:** At $m=1$ about 26% of cells receive two or more phages, and at $m=3$ about 80% do. If lysogeny required more than one phage genome per cell (a simplifying assumption used to build intuition), the fraction of cells able to lysogenize would rise steeply with MOI. [Inference] The real λ decision depends on more than a fixed threshold, so this calculation illustrates a trend rather than a measured rule.

#### Lysogenization frequency

$$\text{LF}=\frac{N_{\text{lysogens}}}{N_{\text{infected}}}$$

**Worked example:** $10^{7}$ cells are infected at $m=5$. The fraction of cells receiving at least one phage is:

$$1-e^{-5}\approx0.993$$

so $N_{\text{infected}}\approx9.93\times10^{6}$. If $2.0\times10^{6}$ lysogens are counted:

$$\text{LF}=\frac{2.0\times10^{6}}{9.93\times10^{6}}\approx0.20$$

**Output:** About 20% of infected cells became lysogens under these (illustrative) conditions.

#### Spontaneous induction and free phage background

If each lysogen has a probability $p$ of spontaneous induction per generation and each induction releases $b$ phages, the number of phages released per cell generation is $pb$.

**Worked example:** $p=10^{-5}$, $b=100$, and a culture of $10^{9}$ cells/mL:

$$\text{phage released per mL per generation}=10^{9}\times10^{-5}\times100=10^{6}$$

**Output:** About $10^{6}$ PFU/mL are released per generation, before any loss by adsorption or decay. This is why lysogen cultures often contain measurable free phage.

#### A minimal model of the CI–Cro switch (mutual repression)

Let $x$ be the level of CI and $y$ the level of Cro (dimensionless). A generic toggle-switch model with mutual repression is:

$$\frac{dx}{dt}=\frac{\alpha}{1+y^{n}}-x,\qquad \frac{dy}{dt}=\frac{\alpha}{1+x^{n}}-y$$

where $\alpha$ is the maximal synthesis rate and $n$ is the cooperativity (Hill coefficient). Bistability requires strong enough repression ($\alpha$ and $n$ large enough, here $n>1$).

**Worked example ($\alpha=5$, $n=2$):** The symmetric fixed point satisfies $x(1+x^{2})=5$, so $x\approx1.52$, and it is unstable. Two asymmetric fixed points are stable. Starting at $x=4.9$:

$$y=\frac{5}{1+4.9^{2}}\approx0.20,\qquad x=\frac{5}{1+0.20^{2}}\approx4.81$$

and iterating gives approximately $(x,y)\approx(4.79,\,0.21)$ and its mirror $(0.21,\,4.79)$.

**Output:** The model has a high-CI/low-Cro state (lysogenic) and a low-CI/high-Cro state (lytic). Which one is reached depends on the starting condition. This illustrates how mutual repression produces two stable states. [Inference] The model is generic and is not fitted to λ, so it does not capture operator details, cooperative binding at $O_R1$ and $O_R2$, or CII-dependent establishment.

#### Python: Poisson fractions and toggle switch

```python
import math

def poisson(m, k):
    return math.exp(-m) * m**k / math.factorial(k)

def frac_at_least(m, kmin):
    return 1.0 - sum(poisson(m, k) for k in range(kmin))

def toggle(alpha=5.0, n=2.0, x0=2.0, y0=1.0, dt=0.01, t_end=50.0):
    x, y, t = x0, y0, 0.0
    while t < t_end:
        dx = alpha / (1.0 + y**n) - x
        dy = alpha / (1.0 + x**n) - y
        x += dx * dt
        y += dy * dt
        t += dt
    return round(x, 3), round(y, 3)

for m in (0.1, 1, 3, 5):
    print(f"MOI {m}: P(0)={poisson(m,0):.3f}, P(>=2)={frac_at_least(m,2):.3f}")

print("Start with more CI :", toggle(x0=2.0, y0=1.0))
print("Start with more Cro:", toggle(x0=1.0, y0=2.0))
```

[Inference] Based on the equations, the Poisson lines should show $P(\ge2)$ of about 0.005, 0.264, 0.801, and 0.960 for MOIs of 0.1, 1, 3, and 5, and the two toggle runs should settle near (4.79, 0.21) and (0.21, 4.79) respectively. The code has not been executed here.

---

### Common Misconceptions

- **"Lysogenic phages never kill the host."** A lysogen can be induced, which leads to lysis, and spontaneous induction kills a small fraction of cells continuously.
- **"A prophage is dormant and has no effect."** Prophage genes can be expressed and change host traits (toxins, immunity to other phages, metabolism).
- **"Temperate phages always lysogenize."** A temperate phage has a choice at each infection, and the lytic path is common, especially at low MOI in rich medium.
- **"Virulent phages can form prophages."** Virulent phages lack the machinery for lysogeny. (Pseudolysogeny describes a stalled infection rather than a true prophage.)
- **"All prophages are integrated."** Some are plasmids (P1, N15).
- **"Lysogeny is the same as latency in animal viruses."** The processes are functionally similar, but the term and mechanisms differ. Herpesvirus latency is episomal, and retroviral proviruses are integrated and are not always silent.
- **"The decision is random."** It depends on identifiable inputs (MOI, nutrition, signaling), although noise in gene expression also contributes.
- **"Induction only happens by UV."** Many DNA-damaging agents, some antibiotics, and, for certain repressor alleles, temperature can cause induction.
- **"Lysis always means a clear plaque."** Turbid plaques of temperate phages contain lysogens and resistant mutants, and plaque clarity alone does not prove the lifestyle.
- **"The lytic cycle always kills animal cells."** Many enveloped viruses release progeny by budding without immediately killing the cell, and chronic infections can last for long periods.

---

### Checkpoints

Try to answer before reading the answers.

1. What is the difference between a virulent and a temperate phage?
2. In λ, how do CI and Cro differ in their order of binding to the right operator, and what does this accomplish?
3. Why does a high MOI favor lysogeny in λ?
4. What is the sequence of events from DNA damage to lysis of a λ lysogen?
5. Give two ways a prophage can be maintained in a bacterial cell other than integration at a specific site by λ-type integrase.
6. How does HIV-1 differ from a phage lysogen in terms of integration?
7. For MOI $m=2$, what fraction of cells receives at least two phages?

**Checkpoint Answers**

1. A virulent phage can only follow the lytic cycle and always lyses the host. A temperate phage can follow either the lytic cycle or the lysogenic cycle.
2. CI binds $O_R1$ first (then $O_R2$), which blocks $P_R$ and activates $P_{RM}$, so CI maintains itself and represses lytic genes. Cro binds $O_R3$ first, which blocks $P_{RM}$ and shuts off CI synthesis, and later binds $O_R2$ and $O_R1$ to reduce early transcription. The opposite orders create mutual repression and two stable states.
3. More phage genomes per cell produce more CII in total. CII is degraded by the host protease FtsH, but a larger amount can overcome degradation and activate $P_{RE}$ and $P_{I}$ to make CI and integrase.
4. DNA damage produces single-stranded DNA, which activates RecA to RecA*. RecA* stimulates self-cleavage of CI, which relieves repression of $P_L$ and $P_R$. Cro and the lytic regulators are expressed, Int and Xis excise the prophage, the genome replicates, late genes are expressed, and holin, endolysin, and spanin lyse the cell.
5. The prophage can replicate as a plasmid (P1 as a circular plasmid, N15 as a linear plasmid with hairpin ends), or integrate at many sites by transposition (Mu).
6. Integration is an obligatory step in the HIV-1 life cycle, and the provirus may be silent (latent) or actively transcribed. A phage lysogen's prophage is maintained under repression by a phage repressor and has alternatives to integration (such as plasmid maintenance).
7. $P(\ge2)=1-e^{-2}(1+2)=1-3(0.1353)\approx0.594$, so about 59%.

---

**Conclusion**

The lytic and lysogenic cycles are two alternative outcomes of viral infection. In the lytic cycle, the virus takes over the host, replicates, assembles progeny, and releases them, usually by lysis. In the lysogenic cycle, a temperate phage represses its lytic genes and persists as a prophage, integrated or as a plasmid, copied along with the host and capable of conferring immunity and new traits through lysogenic conversion. In phage λ the decision is controlled by a regulatory circuit centered on the mutually repressing regulators CI and Cro, with the unstable activator CII and the host protease FtsH translating infection conditions (such as MOI and cell physiology) into a choice, and with induction by the SOS response (through RecA*-stimulated CI cleavage) returning the cell to the lytic path. Other phages use other repressors, anti-repressors, plasmid maintenance, or peptide-based communication. Animal viruses show functionally similar states, including herpesvirus latency, retroviral proviruses, and hepatitis B virus cccDNA, but the terminology and molecular details differ. Understanding both cycles explains phage ecology, gene transfer, toxin-encoding prophages, phage therapy design, and the persistence of chronic viral infections.

---

**Related Topics**

- Phage λ genetic switch and bistable gene circuits
- SOS response, RecA, and LexA autoproteolysis
- Site-specific recombination: integrases and excisionases
- Transduction and horizontal gene transfer by phages
- Prophage-encoded toxins and virulence factors
- Arbitrium and other phage communication systems
- Phage therapy and the exclusion of temperate phages
- Superinfection exclusion and bacterial anti-phage defense
- Herpesvirus latency and reactivation
- HIV-1 integration, the latent reservoir, and cure strategies
- Hepatitis B virus cccDNA and persistence
- Viral classification and the Baltimore scheme
- Bacteriophage structure, assembly, and DNA packaging
- Experimental evolution of phage–host interactions