## Transformation

<syllabot_broad_topic/>

### Overview

**Transformation** is the uptake of free (naked) extracellular DNA by a cell and its heritable establishment. Establishment happens either by recombination into the recipient chromosome or by re-circularization and replication of a plasmid. It is one of the three classical routes of bacterial horizontal gene transfer (HGT), alongside conjugation (cell-to-cell DNA transfer through a mating channel) and transduction (phage-mediated DNA transfer).

Two broad categories exist:

- **Natural transformation:** a physiological process in which cells in a genetically programmed state called **competence** actively import DNA using dedicated protein machinery.
- **Artificial transformation:** laboratory procedures (chemical treatment, electroporation, protoplast methods) that make cells permeable to DNA. The cells need not encode any competence machinery.

**Terminology note:** In bacterial genetics, "transformation" means DNA uptake. In animal cell biology, the same word means conversion of a normal cell to a cancerous state, and the introduction of DNA into animal cells is usually called **transfection**.

**Key Points**

- Transformation was the first demonstration that DNA is the genetic material (Griffith 1928; Avery, MacLeod, and McCarty 1944).
- More than 80 bacterial species are known to be naturally competent, spread across many phyla. Many more carry competence genes whose inducing conditions are unknown. Archaea also include naturally competent species.
- Natural transformation typically imports **single-stranded DNA (ssDNA)** through a type IV pilus or pseudopilus, a DNA-binding protein (ComEA), and an inner-membrane channel (ComEC). The ssDNA is then protected by DprA and handed to RecA for homologous recombination.
- Competence is tightly regulated and often transient. It is controlled by quorum-sensing peptides (pneumococci, *Bacillus*), nutrient or chitin signals (*Haemophilus*, *Vibrio*), or is constitutive (*Neisseria*, *Acinetobacter*).
- Transformation frequency rises with DNA concentration and then saturates. Linked markers can cotransform, which is the basis of classical transformation mapping.
- Artificial transformation of *Escherichia coli* is the foundation of molecular cloning. Typical efficiencies range from about $10^5$ to $10^{10}$ colony-forming units (CFU) per µg of plasmid DNA, depending on method and cell strain.
- Natural transformation drives capsule switching, antibiotic-resistance mosaic genes, and antigenic diversification in several pathogens.
- Numerical values below (efficiencies, rates, fragment sizes) are representative and vary with species, strain, growth conditions, and measurement method.

### Historical Background

| Year | Contributors | Contribution |
| --- | --- | --- |
| 1928 | Frederick Griffith | Mice injected with heat-killed virulent (smooth, S) *Streptococcus pneumoniae* plus living avirulent (rough, R) cells died and yielded living S cells, showing a heritable "transforming principle" |
| 1931–1932 | Dawson and Sia; Alloway | Transformation reproduced in vitro and with cell-free extracts |
| 1944 | Avery, MacLeod, McCarty | Purified transforming principle was DNA: activity was destroyed by DNase but not by protease or RNase |
| 1950s | Hotchkiss and others | Transformation of drug-resistance and other markers; linked markers cotransform; transformation used for genetic mapping |
| 1958 | Spizizen | Efficient natural transformation of *Bacillus subtilis*, giving a long-lived model system |
| 1970 | Mandel and Higa | CaCl~2~-treated *E. coli* take up bacteriophage λ DNA |
| 1972–1973 | Cohen, Chang, and coworkers | Plasmid transformation of CaCl~2~-treated *E. coli*; construction of recombinant plasmids |
| 1983 | Hanahan | Systematic optimization of competent-cell preparation |
| 1988 | Dower, Miller, Ragsdale | High-efficiency electroporation of *E. coli* |
| 1990 | Inoue and coworkers | High-efficiency chemical transformation protocol (the Inoue method) |
| 2000 | Datsenko and Wanner | λ Red recombineering of linear DNA in *E. coli* |
| 2014 | Dalia and coworkers | MuGENT (multiplex genome editing by natural transformation) in *Vibrio cholerae* |

Dates reflect primary reports; details are summarized.

### Comparison with Conjugation and Transduction

| Feature | Transformation | Conjugation | Transduction |
| --- | --- | --- | --- |
| DNA source | Free DNA in the environment (released by lysis, secretion, vesicles) | Donor cell, via a mating-pair channel | Phage particle |
| Cell-to-cell contact | Not required | Required | Not required (phage must adsorb) |
| Sensitivity to added DNase during transfer | Sensitive | Resistant (DNA is inside a cell channel) | Resistant (DNA is inside a capsid) |
| Recipient machinery | Competence proteins (natural) or physical or chemical permeabilization (artificial) | Mostly donor-encoded; recipient surface must permit mating | Phage receptor |
| Typical DNA size | Kilobase fragments (natural); plasmids or longer (artificial) | Plasmids to whole chromosomes | Limited by phage head capacity (roughly tens of kb) |
| Classic test | Transfer persists when cells are separated by a filter; abolished by DNase I | Abolished by physical separation (U-tube) | Abolished by anti-phage serum or by absence of phage |

### Natural Competence

**Competence** is a physiological state in which a cell can bind and import extracellular DNA. It can be **constitutive** (present throughout growth, as in *Neisseria gonorrhoeae* and *Acinetobacter baylyi*) or **regulated** (induced by a signal, as in *S. pneumoniae* and *B. subtilis*). In regulated systems, competence often occurs in only part of the population and lasts for a limited time (tens of minutes in many cases).

| Organism | Competence pattern | Inducing signal and regulators | DNA uptake specificity | Notable features |
| --- | --- | --- | --- | --- |
| *Streptococcus pneumoniae* | Transient; most cells in a culture respond | Competence-stimulating peptide (CSP, encoded by *comC*) sensed by ComD/ComE; alternative sigma factor ComX | None (non-specific) | Fratricide (killing of non-competent neighbors) releases DNA; extensive recombination |
| *Streptococcus mutans* and *S. thermophilus* | Regulated | ComS-derived peptide (XIP) sensed by ComR, which activates *comX* | None | Competence linked to biofilm and bacteriocin production |
| *Bacillus subtilis* | Stationary-phase subpopulation (roughly 10–20% of cells) | ComK master regulator, ComS, quorum signals (ComX pheromone via ComP/ComA), nutrient limitation | None | Cells in the "K-state" stop dividing |
| *Haemophilus influenzae* | Induced by nutrient depletion | Sxy (TfoX) and CRP-cAMP | Uptake signal sequence (USS), a ~9 bp motif | Genome has roughly 1,500 USS copies |
| *Neisseria gonorrhoeae*, *N. meningitidis* | Constitutive | Type IV pilus (PilE major pilin, ComP minor pilin) | DNA uptake sequence (DUS), a ~10–12 bp motif | Pilin antigenic variation; gonococcal genetic island type IV secretion system releases ssDNA |
| *Vibrio cholerae* | Induced on chitin surfaces | TfoX, HapR (quorum sensing), QstR, CRP-cAMP | None | Extracellular nuclease Dns limits uptake; MuGENT engineering platform |
| *Acinetobacter baylyi* ADP1 | Constitutive in growing cells | Type IV pilus, ComEA, ComEC | None | Efficient, widely used engineering model |
| *Helicobacter pylori* | Broad, strain-variable | ComB complex (a type IV secretion-like uptake system) | None | High recombination rates and genome diversity |
| *Thermus thermophilus* | Constitutive | Type IV pilus, PilQ, ComEA, ComEC | None | Efficient transformation at high temperature |
| *Deinococcus radiodurans*, *Campylobacter jejuni* | Regulated or conditional | Species-specific | Generally none | Part of a broad distribution across phyla |
| *Methanococcus maripaludis* (archaeon) | Natural competence reported | Species-specific | Not defined | Shows that competence exists outside Bacteria |

*E. coli* is not considered naturally competent under standard laboratory conditions. Low-level natural transformation of *E. coli* under specific conditions has been reported, but its physiological importance remains debated [Inference].

### Regulation of Competence

#### *Streptococcus pneumoniae*: ComCDE Quorum Circuit

A **quorum-sensing** system links gene expression to cell density through a secreted signal. In pneumococci the signal is a peptide pheromone that triggers a feed-forward loop.

```mermaid
flowchart LR
    A["comC: pre-CSP peptide"] --> B["ComAB transporter processes and exports CSP"]
    B --> C["CSP binds histidine kinase ComD"]
    C --> D["ComD phosphorylates response regulator ComE"]
    D --> E["ComE-P activates comAB, comCDE, comX, comW"]
    E --> B
    E --> F["ComX (sigma X) with ComW"]
    F --> G["Late genes: comG operon, comEA, comEC, comFA, dprA, ssbB, recA, cbpD"]
    G --> H["DNA binding, uptake, protection, recombination"]
    G --> I["Fratricide: CbpD, LytA, LytC lyse non-competent cells"]
    I -. "releases DNA" .-> H
    G --> J["DprA binds ComE-P: competence shut-off"]
```

- **Early genes** (*comAB*, *comCDE*, *comX*, *comW*) respond directly to phosphorylated ComE, which creates positive feedback and rapid, synchronous induction.
- **Late genes** are controlled by the alternative sigma factor ComX. A **sigma factor** is the RNA polymerase subunit that selects which promoters are transcribed. The competence regulon changes expression of on the order of 100 genes, including the uptake and recombination machinery.
- **Shut-off:** DprA, which also protects incoming DNA, interacts with phosphorylated ComE to end the competence window.
- **Fratricide** (competence-induced killing of non-competent siblings or neighbors) provides homologous DNA and is considered a way to link DNA release to DNA uptake.

#### *Bacillus subtilis*: ComK and Bistability

```mermaid
flowchart TD
    A["High cell density: ComX pheromone accumulates"] --> B["ComP kinase phosphorylates ComA"]
    C["Nutrient limitation and stationary-phase regulators: Spo0A, AbrB, CodY"] --> D["srfA operon expression"]
    B --> D
    D --> E["ComS (encoded within srfA)"]
    E --> F["ComS titrates MecA: ComK escapes degradation by ClpCP"]
    F --> G["ComK accumulates and activates its own promoter: positive feedback"]
    G --> H["Late genes: comG, comE, comF, nucA, recA, addAB, dprA"]
    G --> I["Bistable switch: a minority of cells enters the K-state"]
    I --> J["K-state cells arrest growth during competence"]
```

**Bistability** means a population splits into two stable phenotypic states (competent and non-competent) under identical conditions. In *B. subtilis*, this arises from the positive autoregulation of *comK* combined with noise. Competence in the *B. subtilis* model is classically produced by a two-step growth protocol: growth in minimal medium to stationary-phase onset, followed by dilution into starvation medium.

#### *Vibrio cholerae*: Chitin Induction

Chitin, a polymer of N-acetylglucosamine and the main component of crustacean exoskeletons, is an abundant surface in aquatic habitats. In *V. cholerae*, chitin oligosaccharides induce the regulator **TfoX**. TfoX acts together with the quorum-sensing regulator **HapR** (active at high cell density) and **QstR**, with carbon-catabolite signaling through CRP-cAMP also required. This coordinates competence with growth on chitin at high cell density. HapR also represses the extracellular nuclease Dns, which would otherwise degrade DNA before uptake.

#### Other Triggers

| Signal | Example | Notes |
| --- | --- | --- |
| Nutrient starvation | *H. influenzae* (nucleotide pool depletion), *B. subtilis* | Competence may also help acquire DNA as a nutrient source |
| Quorum-sensing peptides | Pneumococcal CSP, streptococcal XIP, *Bacillus* ComX | Synchronize responses of a population |
| Surface or substrate | *V. cholerae* on chitin | Links DNA exchange to colonizing an environment |
| DNA damage and some antibiotics | Reported in *H. pylori*, *Legionella*, and *S. pneumoniae* under some conditions | Findings vary by species and compound [Inference on generality] |
| Constitutive | *Neisseria*, *Acinetobacter*, *Thermus* | Expression of uptake machinery throughout growth |

### Molecular Mechanism of Natural Transformation

Most competent bacteria share a conserved core: a type IV pilus-like structure that captures double-stranded DNA (dsDNA), a DNA-binding protein, degradation of one strand, import of the other strand through a membrane channel, and RecA-dependent integration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img">
<title>Gram-Negative Natural Transformation Pathway (svg_diagram)</title>
<rect width="760" height="520" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#222222">Gram-Negative Natural Transformation Pathway (svg_diagram)</text>
<rect x="40" y="50" width="480" height="80" fill="#fffde7" stroke="#e0e0e0" />
<rect x="40" y="146" width="480" height="104" fill="#e3f2fd" stroke="#e0e0e0" />
<rect x="40" y="266" width="480" height="190" fill="#f1f8e9" stroke="#e0e0e0" />
<rect x="40" y="130" width="210" height="16" fill="#ffcc80" stroke="#e65100" />
<rect x="290" y="130" width="230" height="16" fill="#ffcc80" stroke="#e65100" />
<rect x="246" y="124" width="6" height="28" fill="#8d6e63" />
<rect x="288" y="124" width="6" height="28" fill="#8d6e63" />
<line x1="40" y1="166" x2="520" y2="166" stroke="#a1887f" stroke-width="2" stroke-dasharray="6 3" />
<rect x="40" y="250" width="210" height="16" fill="#ce93d8" stroke="#6a1b9a" />
<rect x="290" y="250" width="230" height="16" fill="#ce93d8" stroke="#6a1b9a" />
<rect x="246" y="244" width="6" height="28" fill="#4a148c" />
<rect x="288" y="244" width="6" height="28" fill="#4a148c" />
<text x="48" y="124" font-family="Arial, sans-serif" font-size="10" fill="#666666">Extracellular space</text>
<text x="48" y="142" font-family="Arial, sans-serif" font-size="9" fill="#4e342e">Outer membrane</text>
<text x="298" y="142" font-family="Arial, sans-serif" font-size="9" fill="#4e342e">PilQ secretin</text>
<text x="48" y="162" font-family="Arial, sans-serif" font-size="9" fill="#6d4c41">Peptidoglycan</text>
<text x="48" y="242" font-family="Arial, sans-serif" font-size="10" fill="#666666">Periplasm</text>
<text x="48" y="262" font-family="Arial, sans-serif" font-size="9" fill="#4a148c">Inner membrane</text>
<text x="298" y="262" font-family="Arial, sans-serif" font-size="9" fill="#4a148c">ComEC channel</text>
<text x="48" y="448" font-family="Arial, sans-serif" font-size="10" fill="#666666">Cytoplasm</text>
<path d="M 100 74 Q 112 60 124 74 T 148 74 T 172 74 T 196 74 T 220 74 T 244 74 T 268 74" fill="none" stroke="#c62828" stroke-width="2" />
<path d="M 100 74 Q 112 88 124 74 T 148 74 T 172 74 T 196 74 T 220 74 T 244 74 T 268 74" fill="none" stroke="#1565c0" stroke-width="2" />
<text x="172" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1565c0">free dsDNA</text>
<line x1="270" y1="132" x2="270" y2="66" stroke="#6d4c41" stroke-width="4" />
<circle cx="270" cy="62" r="5" fill="#6d4c41" />
<path d="M 270 150 Q 262 160 270 170 T 270 190 T 270 210 T 270 230" fill="none" stroke="#c62828" stroke-width="2" />
<path d="M 270 150 Q 278 160 270 170 T 270 190 T 270 210 T 270 230" fill="none" stroke="#1565c0" stroke-width="2" />
<ellipse cx="236" cy="200" rx="17" ry="10" fill="#fff59d" stroke="#f9a825" />
<text x="236" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#333333">ComEA</text>
<ellipse cx="304" cy="184" rx="17" ry="10" fill="#fff59d" stroke="#f9a825" />
<text x="304" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#333333">ComEA</text>
<path d="M 296 228 l 10 -4 M 312 232 l 10 4 M 328 226 l 10 -3" stroke="#1565c0" stroke-width="2" stroke-dasharray="3 3" fill="none" />
<line x1="270" y1="230" x2="270" y2="272" stroke="#c62828" stroke-width="2" />
<path d="M 270 272 C 262 305 288 330 303 364" fill="none" stroke="#c62828" stroke-width="2" />
<circle cx="268" cy="282" r="4" fill="#ef5350" stroke="#b71c1c" />
<circle cx="269" cy="294" r="4" fill="#ef5350" stroke="#b71c1c" />
<circle cx="277" cy="314" r="4" fill="#ef5350" stroke="#b71c1c" />
<circle cx="290" cy="336" r="4" fill="#ef5350" stroke="#b71c1c" />
<circle cx="340" cy="395" r="48" fill="none" stroke="#455a64" stroke-width="3" />
<path d="M 300.7 367.4 A 48 48 0 0 1 331.7 347.7" fill="none" stroke="#c62828" stroke-width="5" opacity="0.8" />
<text x="340" y="399" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#37474f">Chromosome</text>
<circle cx="294" cy="62" r="11" fill="#263238" />
<text x="294" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">1</text>
<circle cx="240" cy="112" r="11" fill="#263238" />
<text x="240" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">2</text>
<circle cx="344" cy="184" r="11" fill="#263238" />
<text x="344" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">3</text>
<circle cx="232" cy="288" r="11" fill="#263238" />
<text x="232" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">4</text>
<circle cx="354" cy="230" r="11" fill="#263238" />
<text x="354" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">5</text>
<circle cx="236" cy="326" r="11" fill="#263238" />
<text x="236" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">6</text>
<circle cx="412" cy="395" r="11" fill="#263238" />
<text x="412" y="399" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">7</text>
<text x="540" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Steps</text>
<circle cx="552" cy="88" r="10" fill="#263238" />
<text x="552" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">1</text>
<text x="570" y="92" font-family="Arial, sans-serif" font-size="11" fill="#222222">dsDNA binds type IV pilus tip</text>
<circle cx="552" cy="126" r="10" fill="#263238" />
<text x="552" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">2</text>
<text x="570" y="130" font-family="Arial, sans-serif" font-size="11" fill="#222222">Pilus retraction (PilT) pulls</text>
<text x="570" y="144" font-family="Arial, sans-serif" font-size="11" fill="#222222">DNA through PilQ secretin</text>
<circle cx="552" cy="176" r="10" fill="#263238" />
<text x="552" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">3</text>
<text x="570" y="180" font-family="Arial, sans-serif" font-size="11" fill="#222222">ComEA binds periplasmic dsDNA</text>
<circle cx="552" cy="214" r="10" fill="#263238" />
<text x="552" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">4</text>
<text x="570" y="218" font-family="Arial, sans-serif" font-size="11" fill="#222222">ComEC channel imports one</text>
<text x="570" y="232" font-family="Arial, sans-serif" font-size="11" fill="#222222">strand into the cytoplasm</text>
<circle cx="552" cy="264" r="10" fill="#263238" />
<text x="552" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">5</text>
<text x="570" y="268" font-family="Arial, sans-serif" font-size="11" fill="#222222">Non-imported strand is degraded</text>
<circle cx="552" cy="302" r="10" fill="#263238" />
<text x="552" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">6</text>
<text x="570" y="306" font-family="Arial, sans-serif" font-size="11" fill="#222222">DprA loads RecA onto the</text>
<text x="570" y="320" font-family="Arial, sans-serif" font-size="11" fill="#222222">imported ssDNA</text>
<circle cx="552" cy="352" r="10" fill="#263238" />
<text x="552" y="356" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">7</text>
<text x="570" y="356" font-family="Arial, sans-serif" font-size="11" fill="#222222">RecA-mediated recombination</text>
<text x="570" y="370" font-family="Arial, sans-serif" font-size="11" fill="#222222">forms a heteroduplex; DNA</text>
<text x="570" y="384" font-family="Arial, sans-serif" font-size="11" fill="#222222">replication segregates alleles</text>
<line x1="548" y1="418" x2="568" y2="418" stroke="#c62828" stroke-width="3" />
<text x="574" y="422" font-family="Arial, sans-serif" font-size="11" fill="#222222">Imported strand</text>
<line x1="548" y1="438" x2="568" y2="438" stroke="#1565c0" stroke-width="3" />
<text x="574" y="442" font-family="Arial, sans-serif" font-size="11" fill="#222222">Degraded strand</text>
<text x="380" y="490" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#666666">Schematic only. Gram-positive species use a ComG pseudopilus, ComEA, ComEC and the nuclease EndA or NucA.</text>
<text x="380" y="505" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#666666">Layer thicknesses and component sizes are not to scale.</text>
</svg>

#### Stages

| Stage | Event | Key components |
| --- | --- | --- |
| 1. DNA availability | DNA is released by lysis, active secretion, fratricide, or vesicles | Extracellular DNA (eDNA), phage-mediated lysis, competence-induced killing |
| 2. Binding | dsDNA binds a type IV pilus (Gram-negative) or a ComG pseudopilus (Gram-positive) | PilA/PilE pilins; ComGC pilin; minor pilins such as ComP (DUS receptor in *Neisseria*) |
| 3. Crossing the outer layers | In Gram-negatives, pilus retraction pulls DNA through the outer membrane; in Gram-positives, DNA passes the cell wall | PilT retraction ATPase, PilQ secretin; ComGA-GB assembly proteins |
| 4. Periplasmic or surface capture | DNA is bound near the inner membrane | ComEA (a dsDNA-binding protein) |
| 5. Strand degradation and translocation | One strand is degraded; the other crosses the inner membrane as ssDNA | EndA (*S. pneumoniae*), NucA (*B. subtilis*), other nucleases; ComEC channel; ComFA ATPase in some species |
| 6. Protection | ssDNA is bound to prevent degradation | DprA, SsbA/SsbB (single-strand binding proteins) |
| 7. Integration | RecA polymerizes on ssDNA, searches for homology, and invades the chromosome, forming a **heteroduplex** (a double helix in which the two strands originate from different molecules) | DprA, RecA, ComM helicase (several Gram-negative species) |
| 8. Segregation and expression | Mismatch repair may correct the heteroduplex; replication separates donor and recipient alleles | MutS/MutL homologs (HexA/HexB in pneumococci); phenotypic lag until protein turnover |

```mermaid
flowchart TD
    A["Competence induced: signal sensed by regulatory circuit"] --> B["Machinery built: pilus or pseudopilus, ComEA, ComEC, DprA"]
    B --> C["Extracellular dsDNA binds the cell surface"]
    C --> D["DNA is pulled across the envelope"]
    D --> E["One strand degraded, the other imported through ComEC"]
    E --> F["ssDNA protected by DprA and single-strand binding proteins"]
    F --> G["DprA loads RecA, which searches for homology"]
    G --> H{"Sufficient homology?"}
    H -- "Yes" --> I["Strand invasion and heteroduplex formation"]
    H -- "Plasmid DNA" --> J["Re-circularization needs overlapping fragments or multimers"]
    H -- "No" --> K["ssDNA degraded"]
    I --> L{"Mismatch repair acts?"}
    L -- "Yes, restores recipient allele" --> M["No transformant"]
    L -- "No or incomplete" --> N["Replication segregates donor and recipient alleles"]
    N --> O["Stable transformant"]
    J --> O
```

#### Comparison of Gram-Positive and Gram-Negative Pathways

| Function | Gram-positive (*S. pneumoniae*, *B. subtilis*) | Gram-negative (*Vibrio*, *Neisseria*, *Acinetobacter*) |
| --- | --- | --- |
| DNA-capturing structure | ComG pseudopilus (ComGC pilin; ComGA and ComGB assembly proteins) | Type IV pilus (PilA or PilE) |
| Outer membrane passage | Not applicable | PilQ secretin; retraction by PilT |
| DNA-binding protein | ComEA, membrane-anchored | ComEA, soluble in the periplasm |
| Strand degradation | Surface nuclease (EndA, NucA) | Periplasmic nuclease activity (identity varies by species) |
| Inner-membrane channel | ComEC, with ComFA ATPase | ComEC |
| Cytoplasmic protection and recombination | DprA, SsbA/SsbB, RecA | DprA, RecA, ComM |
| Surface effect of competence | Often accompanied by lysis of neighbors (pneumococcal fratricide) | Often coupled to surface colonization (*Vibrio* on chitin) |

**Notes on mechanism:**

- **Pilus retraction** is considered the primary driving force for DNA entry into the Gram-negative periplasm. ComEA binding to periplasmic DNA is proposed to act as a Brownian ratchet that prevents DNA from sliding back out [Inference; the ratchet model is supported by experiments in *V. cholerae* but is still being refined].
- Import proceeds at an estimated tens to roughly 100 nucleotides per second, depending on species and measurement method.
- In pneumococci the imported ssDNA is bound by DprA and SsbB in a complex sometimes called the **eclipse complex**, because the DNA temporarily cannot be recovered as transforming DNA.
- **ComM** is a hexameric AAA+ helicase reported to promote branch migration after strand invasion in several Gram-negative species. This extends the heteroduplex and allows integration of long tracts.

#### Uptake Specificity: USS and DUS

Most competent species take up DNA of any origin. *Haemophilus* and *Pasteurellaceae* members favor DNA carrying the **uptake signal sequence (USS)** (core ~9 bp), and *Neisseria* favors DNA carrying the **DNA uptake sequence (DUS)** (~10–12 bp). Genomes of these species are enriched in thousands of copies of their own motif.

| Feature | *H. influenzae* | *N. gonorrhoeae* and *N. meningitidis* |
| --- | --- | --- |
| Motif | USS (core ~9 bp) | DUS (~10–12 bp) |
| Approximate genomic copies | ~1,500 | ~1,500–2,000 |
| Approximate spacing | One every ~1.2 kb | One every ~1 kb |
| Receptor | Debated; periplasmic and pilus components have been implicated [Inference] | ComP minor pilin binds DUS |

The motif bias favors uptake of DNA from related cells, which increases the chance of homologous integration and reduces uptake of foreign DNA that cannot be integrated.

#### Integration, Heteroduplex Formation, and Mismatch Repair

1. **Homology search:** The RecA nucleoprotein filament on the imported strand scans the recipient chromosome.
2. **Strand invasion:** The imported ssDNA pairs with the complementary recipient strand, displacing the other strand (a displacement loop, D-loop).
3. **Heteroduplex:** If the donor and recipient sequences differ, mismatches occur at the polymorphic sites.
4. **Mismatch repair:** Systems such as MutS/MutL homologs (HexA/HexB in pneumococci) can excise the donor sequence, restoring the recipient allele. Markers whose mismatches are efficiently recognized show low transformation efficiency ("low-efficiency markers"), and the difference largely vanishes in repair-deficient mutants.
5. **Segregation:** At the next replication, one daughter chromosome carries the donor allele and the other the recipient allele. The donor-allele cell founds the transformant clone.
6. **Phenotypic lag:** A new phenotype (for example antibiotic resistance) appears only after existing protein turns over or dilutes and the new gene product is made.

Recombination efficiency generally falls steeply as sequence divergence increases. It is often described as approximately exponential, $R(\delta) \approx R_0 e^{-\beta\delta}$, where $\delta$ is the fractional divergence and $\beta$ is a species-dependent constant. This sequence-divergence barrier limits gene exchange between distantly related species.

Heterologous DNA flanked by regions homologous to the chromosome can be integrated by a double crossover. This is the basis for gene replacement and deletion in naturally competent species.

#### Plasmid Transformation by the Natural Pathway

Because the imported DNA is single-stranded, a monomeric plasmid cannot simply re-form a circle. Natural plasmid transformation is therefore typically less efficient than chromosomal transformation and is helped by:

- plasmid **multimers**, in which overlapping complementary strands can anneal to regenerate a circle;
- **marker rescue**, in which the plasmid shares homology with a resident plasmid or chromosome;
- recombination between overlapping fragments in the same cell.

These details vary by species.

### Quantitative Aspects

**Transformation frequency** relates transformants to total viable cells:

$$f = \frac{\text{transformant CFU per mL}}{\text{total viable CFU per mL}}$$

For a single selected marker under optimized conditions, natural transformation frequencies commonly fall roughly between 0.1% and 10%, depending on species, marker, DNA concentration, and competence induction.

**Transformation efficiency** (usually for artificial transformation) relates transformants to the mass of DNA used:

$$\text{Efficiency} = \frac{\text{transformant CFU}}{\mu\text{g DNA used}}$$

#### DNA Concentration Dependence

At low DNA concentration, frequency rises roughly in proportion to DNA concentration. This is called one-hit kinetics, because one DNA molecule is enough to produce a transformant. At high concentration, frequency saturates as the uptake machinery and competent cells become limiting. A simple hyperbolic model with maximum frequency $f_{\max}$ and half-saturating DNA concentration $K$ is

$$f(D) = f_{\max}\,\frac{D}{K + D}$$

This is an idealization. Real systems may show additional effects, such as inhibition at very high DNA concentrations, competition from non-transforming DNA, and variation among cells.

**Example**

```python
f_max = 0.02   # maximal transformation frequency (illustrative)
K = 0.5        # DNA concentration (ug/mL) giving half-maximal frequency (illustrative)

print("DNA (ug/mL)  frequency   % of max")
for D in (0.01, 0.05, 0.1, 0.5, 1.0, 5.0):
    f = f_max * D / (K + D)
    print(f"{D:>11.2f}  {f:>9.3e}  {f / f_max:>8.1%}")
```

**Output**



```
DNA (ug/mL)  frequency   % of max
       0.01  3.922e-04      2.0%
       0.05  1.818e-03      9.1%
       0.10  3.333e-03     16.7%
       0.50  1.000e-02     50.0%
       1.00  1.333e-02     66.7%
       5.00  1.818e-02     90.9%
```

At $D \ll K$, frequency is nearly proportional to DNA concentration. At $D = K$, it is half of the maximum. At $D \gg K$, it approaches the plateau.

#### Linkage and Cotransformation

If two markers lie on the same imported DNA fragment, they can be transferred together (**cotransformation**). For randomly positioned fragments of fixed length $L$ containing one marker, the probability that a second marker at distance $d$ is on the same fragment is

$$P_{\text{co}} = \max\left(0,\ 1 - \frac{d}{L}\right)$$

This assumes uniformly random fragment positions, a fixed fragment length, and equal integration efficiency along the fragment. Real systems deviate because fragment lengths vary and integration is less efficient near fragment ends.

Two unlinked markers (far apart on the chromosome) can still be transferred together at a frequency above the product of their individual frequencies, because only the competent subpopulation can be transformed. This phenomenon is called **congression**. If $c$ is the competent fraction and the two markers are transformed independently within competent cells, then

$$f_A = c\,a,\quad f_B = c\,b,\quad f_{AB} = c\,a\,b \quad\Rightarrow\quad c = \frac{f_A\,f_B}{f_{AB}}$$

**Example**

```python
# Competent fraction from congression of two unlinked markers
f_A, f_B, f_AB = 2.0e-3, 1.5e-3, 1.5e-5
c = f_A * f_B / f_AB
print(f"Estimated competent fraction c = {c:.2f}")

# Cotransfer probability of two linked markers (fixed fragment length L)
L = 15_000
for d in (1_000, 3_000, 5_000, 10_000, 15_000):
    p = max(0.0, 1 - d / L)
    print(f"d = {d/1000:>4.0f} kb: P(cotransfer) = {p:.3f}")
```

**Output**



```
Estimated competent fraction c = 0.20
d =    1 kb: P(cotransfer) = 0.933
d =    3 kb: P(cotransfer) = 0.800
d =    5 kb: P(cotransfer) = 0.667
d =   10 kb: P(cotransfer) = 0.333
d =   15 kb: P(cotransfer) = 0.000
```

Cotransformation frequencies decrease with physical distance, so they can be used to order and map closely spaced genes.

### Artificial Transformation

Artificial transformation makes non-competent species receptive to DNA. It is mainly used to introduce plasmids or linear DNA into *E. coli* and many other organisms.

| Method | Principle | Typical hosts | Typical efficiency for *E. coli* | Notes |
| --- | --- | --- | --- | --- |
| Chemical (CaCl~2~ with heat shock) | Divalent cations and cold incubation promote DNA association with the cell surface; a brief temperature jump permits entry | *E. coli* and other Enterobacteriaceae | ~$10^5$–$10^7$ CFU/µg (simple CaCl~2~) | Simple and inexpensive |
| Optimized chemical (Hanahan, Inoue) | Defined combinations of Mn²⁺, Ca²⁺, Rb⁺/K⁺, DMSO, reducing agents; low-temperature growth for Inoue | *E. coli* | ~$10^8$–$10^9$ CFU/µg | Higher-efficiency, widely used protocols; commercial competent cells are similar |
| Electroporation | A brief high-voltage pulse transiently permeabilizes the envelope | Most bacteria, yeast, many archaea | ~$10^9$–$10^{10}$ CFU/µg (commercial electrocompetent *E. coli*) | Requires low-ionic-strength cell suspensions and DNA |
| Protoplast transformation with PEG | Cell wall is removed (lysozyme), then polyethylene glycol promotes DNA uptake; cells must regenerate the wall | *Streptomyces*, some *Bacillus*, fungi, archaea (*Haloferax volcanii* spheroplasts) | Species-dependent | Labor-intensive; regeneration media needed |
| Lithium acetate with carrier DNA and PEG | Cation- and PEG-assisted uptake | *Saccharomyces cerevisiae* | Species- and protocol-dependent | Heat shock step also used |
| Particle bombardment | DNA-coated microparticles are shot into cells | Plants, some microbes | Variable | Used where other methods fail |
| Agrobacterium-mediated transfer | *Agrobacterium* transfers T-DNA through a type IV secretion system | Plants | Species-dependent | This is conjugation-like transfer; the term "transformation" is used for the plant outcome |
| Natural-transformation-based editing | Competence is induced and linear DNA with homology arms is supplied | *V. cholerae*, *A. baylyi*, *S. pneumoniae*, *B. subtilis* | Species-dependent | MuGENT enables multiple simultaneous edits |

Efficiencies are typical ranges only. Actual values depend on strain, protocol, DNA, and handling.

#### Mechanism of Chemical Transformation

The mechanism is not fully resolved. Common models propose that Ca²⁺ neutralizes electrostatic repulsion between the negatively charged DNA phosphate backbone and the negatively charged lipopolysaccharide (LPS) of the *E. coli* outer membrane, so DNA adsorbs to the cell surface at 0 °C. A brief heat shock then increases membrane permeability or creates a thermal gradient that allows DNA to cross the envelope. The exact entry route is uncertain [Inference].

#### Standard Heat-Shock Protocol (Chemically Competent *E. coli*)

1. Thaw competent cells (typically 25–100 µL) on ice.
2. Add 1–5 µL of plasmid DNA (about 1 pg–100 ng) or a ligation reaction, mix gently, and incubate on ice for about 30 minutes.
3. Heat shock at 42 °C for 30–60 seconds (follow the cell supplier's instructions; times differ among protocols and strains).
4. Return to ice for about 2 minutes.
5. Add about 950 µL of SOC medium (a rich medium containing glucose) and incubate at 37 °C with shaking for about 1 hour. This **recovery** allows expression of the resistance gene before selection.
6. Plate dilutions on selective agar and incubate overnight.

Recovery times may be shorter for ampicillin selection and are typically about 1 hour for kanamycin or chloramphenicol resistance. Follow the protocol for the specific strain and marker.

#### Electroporation

An **electroporator** discharges a capacitor through the cell suspension. The nominal time constant of a resistor–capacitor discharge is

$$\tau = RC$$

and the field strength across a cuvette with electrode gap $d$ at voltage $V$ is

$$E = \frac{V}{d}$$

**Example**

```python
V = 2500.0    # volts
d = 0.2       # cuvette gap, cm
R = 200.0     # ohms (parallel resistance setting)
C = 25e-6     # farads

E_field = V / d / 1000
tau_ms = R * C * 1000

print(f"Field strength : {E_field:.1f} kV/cm")
print(f"Time constant  : {tau_ms:.1f} ms")
```

**Output**



```
Field strength : 12.5 kV/cm
Time constant  : 5.0 ms
```

Typical settings are about 2.5 kV in a 0.2 cm cuvette (12.5 kV/cm) or about 1.8 kV in a 0.1 cm cuvette (18 kV/cm), with a time constant of roughly 4–5 ms. The actual time constant depends on the conductivity of the sample. Salt carryover from ligation reactions increases conductivity and can cause arcing (a very short time constant, often under about 3 ms), which kills cells and aborts the experiment. Electrocompetent cells are therefore washed in ice-cold water or 10% glycerol, and DNA should be desalted or diluted.

#### Preparation of Competent Cells

| Protocol | Key steps | Efficiency tendency |
| --- | --- | --- |
| Simple CaCl~2~ | Grow to early/mid log phase (OD~600~ about 0.3–0.4), chill, pellet, resuspend in ice-cold 0.1 M CaCl~2~, incubate on ice | Lower |
| Hanahan | Rb⁺ or K⁺ with Mn²⁺, Ca²⁺, DMSO, and hexamminecobalt chloride in defined buffers | High |
| Inoue | Growth at about 18–22 °C, then treatment in a buffer containing MnCl~2~, CaCl~2~, KCl, and PIPES | High |
| Electrocompetent | Grow to mid log, wash repeatedly in cold water or 10% glycerol, concentrate, aliquot, freeze at −80 °C | Highest |

Mid-log cells are used because competence for artificial transformation declines in stationary phase. Cells should be kept cold throughout.

#### Quantifying Efficiency

**Example**

A control transformation uses 100 pg of plasmid. After recovery the total volume is 1,000 µL. A 1:100 dilution is prepared, 100 µL of it is plated, and 87 colonies grow.

```python
dna_ug = 100e-6       # 100 pg of plasmid, expressed in micrograms
total_vol_ul = 1000   # final volume after recovery
plated_ul = 100       # volume plated
dilution = 100        # plated a 1:100 dilution
colonies = 87

total_cfu = colonies * (total_vol_ul / plated_ul) * dilution
efficiency = total_cfu / dna_ug

print(f"Total transformants : {total_cfu:,.0f}")
print(f"Efficiency          : {efficiency:.2e} CFU/ug")
```

**Output**



```
Total transformants : 87,000
Efficiency          : 8.70e+08 CFU/ug
```

The efficiency refers to the control plasmid under defined conditions. Ligation products, large plasmids, and low-quality DNA transform less efficiently.

#### Factors Affecting Efficiency

| Factor | Effect |
| --- | --- |
| DNA topology | Supercoiled plasmid transforms best; relaxed or nicked circles and linear DNA are less efficient |
| Plasmid size | Efficiency generally decreases as plasmid size increases; very large constructs (such as BACs) usually require electroporation |
| DNA amount | Efficiency is measured in the linear range; excess DNA saturates or inhibits uptake |
| DNA purity | Salts, ethanol, protein, and ligase buffer (especially for electroporation) lower efficiency |
| Cell growth phase | Mid-log harvest gives better results |
| Temperature handling | Cells must stay cold; avoid repeated freeze-thaw |
| Linear DNA in *E. coli* | Exonuclease V (RecBCD) degrades linear DNA, so recBC mutants, recD mutants, or the λ Gam protein are used |
| Restriction systems | Mcr and Mrr systems in some *E. coli* strains cut methylated DNA from other sources; hsdR mutants avoid restriction of unmethylated cloned DNA |

#### Common Host Genotypes for Cloning

| Gene or allele | Effect | Purpose |
| --- | --- | --- |
| *recA1* | Eliminates RecA-mediated recombination | Reduces plasmid rearrangement and multimerization |
| *endA1* | Eliminates nonspecific endonuclease I | Improves plasmid DNA quality in minipreps |
| *hsdR17* (or *hsdRMS* deletion) | Loss of type I restriction | Prevents degradation of unmethylated DNA |
| *mcrA*, *mcrBC*, *mrr* deletions | Loss of methylation-dependent restriction | Allows cloning of methylated genomic DNA |
| *lacZΔM15* | Defective β-galactosidase α-acceptor | α-Complementation for blue-white screening with *lacZα* vectors |
| F′ with *lacI*^q^ | Overproduces Lac repressor | Tighter repression for some expression vectors |
| *dam*, *dcm* mutations | Loss of Dam or Dcm methylation | Allows cutting by methylation-sensitive restriction enzymes |

Common host strains include DH5α, TOP10, DH10B, XL1-Blue, JM109, and Stbl3 (designed for unstable repeats). BL21(DE3) is used for protein expression rather than cloning.

#### Controls and Troubleshooting

| Control | Purpose |
| --- | --- |
| No-DNA control | Detects contamination or spontaneous resistance |
| Uncut-vector (supercoiled) control | Measures transformation efficiency of the cells |
| Cut-and-religated vector, no insert | Measures background from uncut or self-ligated vector |
| Ligation with insert | Measures the yield of recombinants |

| Symptom | Common causes |
| --- | --- |
| No colonies | Dead or low-efficiency cells, wrong antibiotic, inactive antibiotic, too little DNA, inadequate recovery, ligation failure |
| Colony lawn | Antibiotic degraded or at too low a concentration; contamination |
| Many colonies on vector-only control | Incomplete digestion, incomplete dephosphorylation, or self-ligation |
| Satellite colonies (ampicillin) | β-Lactamase secreted by transformants breaks down the antibiotic near the colony; use carbenicillin, fresh plates, and shorter incubation |
| Arcing during electroporation | Excess salt in the sample; desalt DNA or wash cells more thoroughly |
| Small or no colonies after electroporation | Cells not washed well, wrong settings, or too long without recovery medium |

#### Recombineering and Engineering

**λ Red recombineering** introduces linear DNA (often a PCR product with about 40–50 nt homology arms) into *E. coli* by electroporation. The cells express three phage proteins: **Gam** (inhibits RecBCD), **Exo** (5′→3′ exonuclease), and **Beta** (ssDNA annealing protein). This allows efficient gene replacement without cloning. The same strategy underlies many gene deletion and tagging workflows.

In naturally competent organisms, engineering usually combines competence induction with linear DNA carrying homology arms. In *V. cholerae*, **MuGENT** edits multiple loci in a single step by combining a selected marker with unselected edits, taking advantage of the cotransformation of multiple DNA fragments in competent cells.

### Ecology and Evolution

#### Sources of Transforming DNA

- Lysis of dead cells and phage-induced lysis.
- Active secretion (for example, the gonococcal genetic island type IV secretion system).
- Competence-induced fratricide and bacteriocin-mediated lysis.
- Extracellular DNA in biofilm matrices and membrane vesicles.
- DNA adsorbed to minerals or sediments, which can persist for extended periods in some environments (reported times vary widely).

Extracellular nucleases degrade eDNA, so DNA availability is time- and place-dependent.

#### Proposed Functions of Natural Transformation

| Hypothesis | Basis | Comments |
| --- | --- | --- |
| **Genetic diversification** (a sex-like function) | Recombination with DNA from relatives generates new allele combinations; USS/DUS bias targets relatives | Widely discussed; evidence is strong for effects, less direct for selection for transformation as such [Inference] |
| **DNA repair template** | Competence induced by DNA damage in some species; imported homologous DNA could repair damaged chromosomes | Species-dependent; not universal |
| **Nutrient acquisition** | DNA is a source of carbon, nitrogen, phosphorus; some species import DNA when starved | Explains nuclease and uptake coupling; the extent of nutritional contribution varies |
| **Selfish genetic elements** | Mobile elements and phage exploit competence to spread | Competence genes themselves are widely distributed |

These explanations are not mutually exclusive, and the relative importance may differ among species.

Recombination can contribute more to genetic diversification than point mutation in several naturally transformable pathogens. Estimates of the recombination-to-mutation ratio vary by lineage and method.

#### Barriers and Defenses

- Sequence divergence limits recombination.
- Mismatch repair, restriction–modification systems, and CRISPR-Cas systems reduce incorporation of foreign DNA.
- Nucleases degrade one strand and any DNA that is not protected after entry.
- Plasmid DNA establishment requires reconstitution of an intact circle.

### Medical and Applied Relevance

| Organism | Consequence of transformation |
| --- | --- |
| *S. pneumoniae* | Capsule serotype switching (including documented vaccine-escape events), acquisition of mosaic penicillin-binding protein genes conferring β-lactam resistance |
| *N. gonorrhoeae* | Mosaic *penA* alleles from commensal *Neisseria* linked to reduced cephalosporin susceptibility; antigenic variation of surface structures |
| *N. meningitidis* | Capsule and antigen exchange, recombination in outer-membrane proteins |
| *H. pylori* | Extensive recombination and strain diversity; resistance gene acquisition |
| *V. cholerae* | Chitin-induced uptake can exchange O-antigen and other genomic regions; links environmental survival to pathogen evolution |
| *Acinetobacter baumannii* | Natural transformation reported in some strains; potential route for resistance determinants [Inference on clinical importance] |
| *S. mutans* | DNA exchange in oral biofilms |

**Applications**

- Molecular cloning: propagation of recombinant plasmids, libraries, and expression constructs in *E. coli*.
- Genetic mapping and strain construction in naturally competent species.
- Allelic exchange and genome editing using natural competence or recombineering.
- Synthetic biology: assembly of DNA parts (Gibson, Golden Gate) is followed by transformation for propagation and verification.
- Biosafety: antibiotic-resistance cassettes on transformable DNA can spread; appropriate containment and waste inactivation procedures follow institutional guidelines.

### Experimental Design Notes

- **DNase test:** Adding DNase I to the DNA before it is mixed with cells abolishes transformation, which distinguishes it from conjugation and transduction.
- **Separation test:** Transformation does not require contact between donor and recipient cells, because purified DNA or cell-free lysate is sufficient.
- **Marker choice:** Use a selectable chromosomal marker (for example, an antibiotic resistance allele) and a defined donor DNA preparation to calculate frequency.
- **Competent-fraction control:** Congression of two unlinked markers estimates the proportion of cells that are competent.
- **Time course:** In regulated systems, sample at defined times after competence induction because the competent window is transient.
- **Expression time:** Allow phenotypic lag before applying selection.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Transformation just means bacteria "absorbing" DNA passively | Natural transformation is an active, energy-dependent process involving specialized proteins; artificial transformation depends on treatment of the cells |
| Natural transformation imports double-stranded DNA into the cytoplasm | In the standard model, dsDNA is captured at the surface or periplasm and one strand is degraded; ssDNA enters the cytoplasm |
| All bacteria are naturally competent | Only a subset of species have been shown to be naturally competent; many have not been shown to be competent under tested conditions |
| *E. coli* is naturally competent | Standard laboratory *E. coli* is not; competence is created artificially |
| Imported DNA always becomes part of the genome | Imported DNA may be degraded, may be repaired back to the recipient sequence by mismatch repair, or may lack sufficient homology |
| Competence is always induced in the whole population | In *B. subtilis* only a subpopulation becomes competent, whereas pneumococcal cultures respond more uniformly after CSP exposure |
| Higher DNA concentration always gives more transformants | Frequency saturates, and very high DNA can inhibit transformation |
| Antibiotic resistance genes are created by exposure to antibiotics during transformation | Selection recovers transformants that already carry the resistance gene; it does not create it |
| Transformation, transfection, and transduction are interchangeable | Transformation is DNA uptake by bacteria (and yeast); transfection is DNA introduction into animal cells; transduction is phage-mediated transfer |

### Conclusion

Transformation is the acquisition of free DNA by a cell, and it occurs by two broad routes. In natural transformation, regulated competence programs assemble a pilus-based capture system, a ComEA-type DNA-binding protein, and a ComEC channel that imports a single strand. DprA and RecA then integrate that strand into the chromosome by homologous recombination, and mismatch repair and replication determine whether donor alleles persist. In artificial transformation, chemical treatment or electroporation lets plasmids and engineered DNA enter organisms such as *E. coli*, which underlies cloning and synthetic biology. Frequencies and efficiencies depend on DNA concentration, DNA form, host genotype, and handling, and the values given here are representative ranges that must be measured for each system.

**Related Topics**

- Conjugation and bacterial type IV secretion systems
- Transduction and bacteriophage-mediated gene transfer
- Homologous recombination: RecA, RecBCD, and strand exchange
- DNA mismatch repair (MutS/MutL) and its role in limiting recombination
- Quorum sensing and two-component signal transduction
- Plasmid biology and cloning vector design
- Bacterial type IV pili, twitching motility, and DNA uptake
- Mobile genetic elements and the bacterial pangenome
- Genome engineering: recombineering, MuGENT, and CRISPR-Cas systems
- Antibiotic resistance evolution and capsule switching in pathogens