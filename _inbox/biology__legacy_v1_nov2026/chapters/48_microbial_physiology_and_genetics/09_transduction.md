## Transduction


### Overview

**Transduction** is the transfer of bacterial (or archaeal) DNA from one cell to another by a **bacteriophage** (a virus that infects bacteria) or a phage-like particle. Donor DNA is mistakenly packaged into a virion during a lytic cycle or induction of a prophage. The particle then injects that DNA into a recipient cell, where it may be established by homologous recombination, by integration, or (for plasmids) by re-circularization and replication.

Transduction is one of the three classical routes of bacterial horizontal gene transfer (HGT), alongside **transformation** (uptake of free DNA by a competent cell) and **conjugation** (cell-to-cell DNA transfer through a mating channel). It was discovered in 1951–1952 by Norton Zinder and Joshua Lederberg working with *Salmonella enterica* serovar Typhimurium and phage P22.

**Key Points**

- Transduction requires a phage particle as the carrier. DNA inside the capsid is protected from DNase, so transfer persists when free DNA is destroyed.
- **Generalized transduction** packages essentially random fragments of host DNA (by headful packaging of host DNA that resembles the phage packaging substrate). Any gene can be transferred, but each particular gene is transferred at low frequency (commonly about $10^{-8}$ to $10^{-5}$ transductants per plaque-forming unit (PFU), depending on phage, marker, and conditions).
- **Specialized (restricted) transduction** transfers only genes adjacent to the prophage integration site, because of imprecise excision of a temperate phage such as λ. The transducing particles carry both phage and host DNA.
- **Lateral transduction** is a mechanism in which a prophage initiates in situ replication before excision and packages very long stretches of adjacent host DNA (up to hundreds of kb) in successive headfuls, giving high-frequency transfer in some *Staphylococcus aureus* systems.
- **Gene transfer agents (GTAs)** are phage-like particles produced by some bacteria and archaea (for example *Rhodobacter capsulatus* RcGTA) that package small random host DNA fragments and are not self-propagating.
- **Pathogenicity islands** and antibiotic-resistance genes can move by transduction. Phage-inducible chromosomal islands (PICIs) such as the *S. aureus* pathogenicity islands (SaPIs) are mobilized by helper phages with high frequency.
- Transduction is a standard tool for **genetic mapping**, **strain construction** (moving alleles between strains), and **cotransduction** analysis in model bacteria (P1 in *E. coli*, P22 in *Salmonella*, SPP1 in *Bacillus subtilis*, Φ11 in *S. aureus*).
- Numerical values below (frequencies, sizes, titers) are representative and vary with phage, host, strain, and conditions.

### Historical Background

| Year | Contributors | Contribution |
| --- | --- | --- |
| 1917 | d'Herelle | Description of bacteriophages (Twort observed lysis of bacteria in 1915) |
| 1951 | Lederberg and Zinder | Recombination in *Salmonella* between auxotrophic strains separated by a sintered-glass filter, ruling out conjugation as the cause |
| 1952 | Zinder and Lederberg | Showed the filterable agent was phage P22 and named the process transduction |
| 1950s | Morse, Lederberg, Lederberg | Specialized transduction of the *gal* region by phage λ in *E. coli* K-12 |
| 1955 | Lennox | Generalized transduction in *E. coli* by phage P1 |
| 1965–1966 | Ikeda and Tomizawa; Streisinger and others | Headful packaging model (P1, T4) |
| 1970s | Ozeki, Ikeda and others | Characterization of transducing particles and high-frequency transducing (HFT) lysates |
| 1990 | Novick and coworkers | Phage-mediated mobilization of *S. aureus* pathogenicity islands (SaPI) |
| 1974–1990s | Marrs, Lang and others | GTA (RcGTA) discovery and characterization |
| 2018 | Chen and coworkers (Novick lab) | Lateral transduction described in *S. aureus* |

Dates reflect the primary reports and are summarized.

### Bacteriophage Biology Refresher

A **bacteriophage** consists of a protein capsid containing nucleic acid, usually double-stranded DNA (dsDNA) for transducing phages, and often a tail used for host attachment and DNA injection. Phages follow one of two life strategies.

- **Lytic (virulent) cycle:** The phage genome takes over the host, replicates, assembles progeny virions, and lyses the cell to release them.
- **Lysogenic (temperate) cycle:** The phage genome is maintained as a **prophage**, either integrated into the chromosome (λ at *attB*) or as an independent plasmid-like element (P1, N15). A **lysogen** is a cell carrying a prophage. Stress such as DNA damage induces the SOS response, inactivates the phage repressor (for example CI of λ, whose cleavage is promoted by RecA), and drives **induction** into the lytic cycle.

```mermaid
flowchart TD
    A["Phage adsorbs to host receptor"] --> B["Phage DNA injected into host"]
    B --> C{"Lytic or lysogenic decision"}
    C -- "Lytic" --> D["Phage DNA replicates, host DNA degraded or repurposed"]
    D --> E["Capsids assembled; DNA packaged"]
    E --> F["Cell lysis releases virions"]
    C -- "Lysogenic" --> G["Prophage integrates or is maintained as a plasmid"]
    G --> H["Repressor maintains lysogeny"]
    H -. "SOS response, repressor cleavage: induction" .-> D
    E -. "Packaging error" .-> I["Transducing particle with host DNA"]
```

### Comparison with Transformation and Conjugation

| Feature | Transduction | Transformation | Conjugation |
| --- | --- | --- | --- |
| Carrier | Phage particle | None (free DNA) | Mating channel (type IV secretion system) |
| Cell-to-cell contact | Not needed (phage must adsorb to recipient) | Not needed | Required |
| Sensitivity to DNase during transfer | Resistant (DNA inside capsid) | Sensitive | Resistant |
| Sensitivity to anti-phage serum or absence of receptor | Sensitive | Insensitive | Insensitive |
| Host range of transfer | Limited by phage receptor specificity and by post-entry barriers | Limited by competence and homology | Limited by plasmid host range and mating-pair formation |
| DNA size | Limited by capsid capacity (about 40–100 kb for common transducing phages; larger for lateral transduction) | Kilobase fragments to plasmids | Plasmids to whole chromosomes |
| Classic test | Transfer persists when free DNA is destroyed by DNase; abolished by anti-phage antibody | Abolished by DNase | Abolished by physical separation (U-tube) |

### Generalized Transduction

In generalized transduction, a **transducing particle** is a phage capsid that contains host DNA instead of (or sometimes in addition to) phage DNA. Phages known for generalized transduction include P1 and P22 (headful packagers), T4, SPP1, and Φ11 (*S. aureus*).

#### Packaging Mechanisms

A **pac-type** (headful) phage recognizes a specific **pac** site on a concatemer (a long, multi-genome DNA molecule produced by rolling-circle replication). A terminase enzyme cuts at *pac*, packages DNA into the procapsid until the head is full (about 100–110% of a genome length), then cuts again nonspecifically. Packaging proceeds from that end along the concatemer for several further rounds. A **cos-type** phage (such as λ) packages a defined length between *cos* sites and transfers host DNA rarely.

| Packaging type | Example | Initiation | Termination | Consequence for host DNA |
| --- | --- | --- | --- | --- |
| **Headful (pac)** | P1, P22, SPP1, T4 | Cut at *pac* site | Headful volume (about 102–110% of genome) | Host DNA containing pac-like sequences can be packaged; successive headfuls give a series of overlapping fragments; circularly permuted genomes |
| **cos (defined-ends)** | λ, HK97 | Cut at *cos* | Next *cos* | Rare generalized transduction; defined ends limit mispackaging |
| **Phage-specific ends** | φ29 (protein-primed) | Terminal protein | Genome ends | Not normally transducing |

```mermaid
flowchart TD
    A["Lytic infection by headful-packaging phage"] --> B["Phage nucleases fragment host chromosome"]
    B --> C["Terminase recognizes host DNA site resembling pac"]
    C --> D["Host fragment packaged until head is full"]
    D --> E["Particle released at lysis: generalized transducing particle"]
    E --> F["Particle adsorbs to recipient and injects host DNA"]
    F --> G{"Fate of donor DNA in recipient"}
    G -- "Homologous recombination" --> H["Complete transduction: stable transductant"]
    G -- "No integration, no replication" --> I["Abortive transduction: DNA persists, transcribed, not replicated"]
    G -- "Plasmid DNA recircularized" --> J["Plasmid transduction"]
```

#### Characteristics of Generalized Transduction

- The transducing particle contains only host DNA in most cases and cannot propagate in the recipient because it lacks phage genes. It is replication-defective, so recipients are not killed by that particle.
- Any marker can be transduced, with frequency depending on the distance of the marker from *pac*-like sites and on the packaging efficiency in that region.
- A typical lysate in which a phage grows on a donor strain contains about 0.1–1% of particles as transducing particles for a given marker region, though values differ widely by phage. The number of particles carrying a particular marker per PFU is often about $10^{-6}$–$10^{-8}$.
- Because each particle carries a fragment (about 2% of the *E. coli* chromosome for P1, roughly 90–100 kb), two markers that lie close together can be **cotransduced** on one fragment.

**Comparison of common generalized transducing phages:**

| Phage | Host | Genome (approx.) | Packaging | Fragment carried | Notes |
| --- | --- | --- | --- | --- | --- |
| **P1** | *E. coli* and relatives | ~94 kb (as a plasmid prophage) | Headful, *pac* site | ~90–100 kb (about 2% of the chromosome) | Contains *loxP*/Cre; common for strain construction; requires Ca²⁺ for adsorption |
| **P22** | *Salmonella* Typhimurium | ~41.7 kb | Headful, *pac* site | ~44 kb | Used for mapping and strain building; HT mutants (high-transduction) produce more transducing particles |
| **T4** | *E. coli* | ~169 kb | Headful, with hydroxymethylcytosine DNA | ~170 kb | Degrades host DNA, so generalized transduction is inefficient; used in classical experiments |
| **SPP1** | *B. subtilis* | ~44 kb | Headful | ~45 kb | Generalized transduction in Gram-positive; molecular biology of packaging |
| **Φ11, 80α** | *S. aureus* | ~44–45 kb | Headful | ~45 kb | Transfer of resistance and virulence genes, including SaPIs |
| **PBS1** | *B. subtilis* | ~ 270 kb (large genome) | Headful | Large fragments | Uracil-containing DNA; used for early mapping |

### Cotransduction and Genetic Mapping

If a transducing fragment has length $L$ and two markers are separated by distance $d$ (both in kb or as a fraction of the chromosome), the cotransduction frequency decreases with distance. For fragments positioned at random along the chromosome, the probability of cotransduction of two markers is approximately

$$P_{\text{co}} = \max\left(0,\ 1 - \frac{d}{L}\right)$$

This assumes a fixed fragment length, uniform random position, and equal recombination efficiency along the fragment. A well-known empirical relationship by Wu (1966) for P1 transduction of *E. coli* relates cotransduction frequency $c$ to distance $d$ (in minutes of the standard *E. coli* map, where the chromosome is 100 minutes and P1 fragments span about 2 minutes) through

$$c = \left(1 - \frac{d}{L}\right)^{3}$$

where $L$ is the length of the transduced fragment in the same units (about 2 minutes for P1). The cubic dependence arises because the donor fragment must integrate at both ends: two crossovers must be formed on either side of the markers, and the formulas capture how integration probability drops near fragment ends. Solving for $d$ gives

$$d = L\left(1 - c^{1/3}\right)$$

**Example**

```python
L = 2.0   # minutes (P1 fragment size on the E. coli map, approximate)

print("cotransduction  distance d (min)")
for c in (0.9, 0.7, 0.5, 0.3, 0.1, 0.02):
    d = L * (1 - c ** (1/3))
    print(f"{c:>14.2f}  {d:>16.3f}")
```

**Output**



```
cotransduction  distance d (min)
          0.90             0.068
          0.70             0.222
          0.50             0.413
          0.30             0.661
          0.10             1.072
          0.02             1.456
```

Because Wu's relation is empirical and depends on the phage and the fragment length, results are interpreted as approximate. Cotransduction mapping with P1 is accurate over short distances (roughly up to 1–1.5 minutes).

#### Three-Factor Cross Analysis

To determine gene order, a three-factor transduction cross is used, with a donor carrying markers $a^+$, $b^+$, $c^+$ and a recipient $a^-$, $b^-$, $c^-$. Selection is for one marker, and the unselected markers are scored. The order that requires the fewest crossovers to produce the rarest class of recombinants is taken as the correct gene order.

**Example: Cotransduction of nutritional markers**

A P1 lysate grown on a prototrophic *E. coli* strain is used to transduce an auxotroph. Selecting for *leu*⁺ on minimal medium, 200 colonies appear; 140 of them are also *azi*^R (the *azi* gene lies near *leu*, as defined in the genetic map). Cotransduction frequency is 140/200 = 0.70, which corresponds to a distance of about 0.22 minutes from the table above [illustrative values].

### Transduction Experiment and Calculations

#### Standard Protocol: P1 Transduction of *E. coli*

1. **Prepare the lysate:** Grow the donor strain in LB with CaCl~2~ (about 5 mM) and glucose (to support adsorption and lysis). Infect with P1 at low multiplicity of infection (MOI) and incubate until lysis (about 3 hours at 37 °C in broth, or use plate lysates). Add a few drops of chloroform to kill residual cells and clarify by centrifugation.
2. **Titer the lysate:** Perform serial dilutions and plaque assays on a sensitive indicator strain to determine PFU/mL.
3. **Transduce the recipient:** Grow the recipient to late exponential phase, resuspend in MC buffer (CaCl~2~/MgSO~4~), and mix with phage at a controlled MOI (commonly about 0.1–1).
4. **Stop further infection:** After adsorption (about 15–30 minutes), add sodium citrate (chelates Ca²⁺ and blocks further adsorption and phage reinfection) and wash.
5. **Phenotypic expression:** Incubate in rich medium with citrate for about 1 hour to allow the selectable gene to be expressed.
6. **Select:** Plate on selective medium containing citrate and incubate. Include controls: recipient only (spontaneous mutation rate), lysate only (sterility), and a no-lysate control.

#### Calculating Transduction Frequency

**Transduction frequency** is the number of transductants per PFU (or per recipient cell). If $T$ is the number of transductants obtained, $N_{\text{PFU}}$ is the number of phage particles used (titer × volume), and $N_{\text{cells}}$ the number of recipient cells:

$$f_{\text{PFU}} = \frac{T}{N_{\text{PFU}}} \qquad f_{\text{cell}} = \frac{T}{N_{\text{cells}}}$$

**Example**

```python
titer = 2.0e9          # PFU/mL of the P1 lysate
vol_ml = 0.1           # volume of lysate used (mL)
cells = 1.0e9          # recipient cells in the mixture
transductants = 450    # colonies on selective plates (after correcting for plated fraction)

pfu = titer * vol_ml
moi = pfu / cells
f_pfu = transductants / pfu
f_cell = transductants / cells

print(f"Phage particles used : {pfu:.2e} PFU")
print(f"MOI                  : {moi:.2f}")
print(f"Transductants/PFU    : {f_pfu:.2e}")
print(f"Transductants/cell   : {f_cell:.2e}")
```

**Output**



```
Phage particles used : 2.00e+08 PFU
MOI                  : 0.20
Transductants/PFU    : 2.25e-06
Transductants/cell   : 4.50e-07
```

#### Multiplicity of Infection and Adsorption

The number of phages adsorbing per cell follows a Poisson distribution when infection events are independent. The probability that a cell receives $k$ phages at a mean MOI of $m$ is

$$P(k) = \frac{m^{k}\,e^{-m}}{k!}$$

The fraction of cells that remain uninfected is $e^{-m}$. A low MOI (about 0.1 or lower in many protocols) reduces the chance that a recipient receives both a transducing particle and a lytic phage, which would kill the cell and lower the yield of transductants.

**Example**

```python
import math

for m in (0.1, 0.5, 1.0, 5.0):
    p0 = math.exp(-m)
    p1 = m * math.exp(-m)
    p2plus = 1 - p0 - p1
    print(f"MOI {m:>4}: P(0) = {p0:.3f}  P(1) = {p1:.3f}  P(>=2) = {p2plus:.3f}")
```

**Output**



```
MOI  0.1: P(0) = 0.905  P(1) = 0.090  P(>=2) = 0.005
MOI  0.5: P(0) = 0.607  P(1) = 0.303  P(>=2) = 0.090
MOI  1.0: P(0) = 0.368  P(1) = 0.368  P(>=2) = 0.264
MOI  5.0: P(0) = 0.007  P(1) = 0.034  P(>=2) = 0.875
```

### Fates of Transduced DNA in the Recipient

| Outcome | Description | How it is detected |
| --- | --- | --- |
| **Complete transduction** | The donor fragment is integrated by RecA-dependent homologous recombination (double crossover); the allele is inherited by all progeny | Colonies on selective plates (stable) |
| **Abortive transduction** | The fragment is not integrated and not replicated; it persists in the cell, can be transcribed, and is passed on to only one daughter at each division, giving a linear lineage | Minute colonies on selective plates (microcolonies) because only one cell in a lineage carries the fragment; they are about 10–100 times more frequent than complete transductants in some systems |
| **Plasmid transduction** | A plasmid is packaged and then re-circularized by recombination, or a plasmid dimer or concatemer is transferred | Resistance-colony formation without chromosomal recombination |
| **Degradation or restriction** | The DNA is degraded by restriction–modification systems or exonucleases | No transductants |

**Abortive transduction** arises when the incoming fragment lacks an origin of replication and cannot be integrated, so it is a non-replicating entity that is partitioned unevenly. Each division gives the fragment to only one daughter cell, forming a growing lineage of cells with a single fragment-bearing cell at its tip.

### Specialized (Restricted) Transduction

**Specialized transduction** is mediated by a temperate phage that integrates at a particular chromosomal site. Imprecise excision produces defective phage genomes containing adjacent host genes.

#### Mechanism with Phage λ

Phage λ integrates at the *attB* site (between *gal* and *bio* genes of *E. coli*) through site-specific recombination between *attP* (on the phage) and *attB* (on the bacterial chromosome), catalyzed by the λ integrase (Int) with the host protein IHF. Normal excision regenerates the phage genome through the reverse reaction, which requires excisionase (Xis) as well. Rarely (about $10^{-6}$ per induced cell), excision occurs at a site outside the prophage ends, producing a hybrid DNA molecule.

```mermaid
flowchart TD
    A["Lysogen: lambda prophage integrated between gal and bio"] --> B["Induction by SOS response, CI repressor cleavage"]
    B --> C{"Excision"}
    C -- "Precise (most events)" --> D["Normal lambda genome released"]
    C -- "Imprecise (about 1 in a million)" --> E["Hybrid molecule: lambda DNA lost, host DNA gained"]
    E --> F["Lambda dgal (gal transduced, some phage genes missing)"]
    E --> G["Lambda dbio (bio transduced, some phage genes missing)"]
    F --> H["Packaged in lambda heads (cos-based, 78 to 105% of wild-type genome length)"]
    G --> H
    H --> I["Low-frequency transducing lysate (LFT): mostly normal phage plus few defective particles"]
    I --> J["Infection of recipient with the defective particle and a helper phage"]
    J --> K["High-frequency transducing lysate (HFT)"]
```

- λ*dgal* (defective in *gal*-transducing) lacks some phage genes (the *int–xis–red* region and genes essential for head or tail assembly), so it cannot form plaques alone. It requires a **helper phage** to supply the missing functions. A particle carrying *gal*⁺ can be used to transduce a *gal*⁻ recipient.
- λ*dbio* lacks the tail or other late genes, in contrast.
- Packaging into λ heads requires a genome length of about 78–105% of the wild type genome (about 37.7–51 kb), so an insert of host DNA must be balanced by deletion of a similar length of phage DNA.

#### LFT and HFT Lysates

| Lysate | Production | Composition | Use |
| --- | --- | --- | --- |
| **Low-frequency transducing (LFT)** | Induction of a normal lysogen | Mostly normal λ; transducing particles about $10^{-6}$ of the total | Isolation of defective transducing phage |
| **High-frequency transducing (HFT)** | Induction of a double lysogen (carrying both a normal helper λ and a defective transducing λ) | About 50% transducing particles | Efficient transduction of *gal* or *bio* genes |

Because the transduced region is limited to genes adjacent to the prophage, specialized transduction is **restricted** to a few genes (for λ, mainly *gal* and *bio*). Other temperate phages (for example φ80 transducing *trp*, P22 under some conditions) transduce regions next to their own attachment sites.

#### Engineering Applications

λ derivatives were engineered into cloning vectors: insertion vectors and replacement vectors keep the essential phage functions and remove nonessential central genes to accommodate inserts of about 10–23 kb. **Cosmids** combine plasmid replication with *cos* sites so that large DNA fragments (about 35–45 kb) are packaged in λ particles *in vitro* and transduced into *E. coli*. This is a laboratory use of the phage packaging process rather than natural transduction.

### Lateral Transduction

**Lateral transduction** was described in *S. aureus* (2018) and later in other species. A temperate phage prophage initiates **in situ replication** after induction, before excision. Because replication proceeds bidirectionally from the prophage origin within the chromosome, it produces tandemly amplified copies of the prophage and adjacent host DNA. Packaging initiates at the prophage *pac* site and continues in a headful mode along the replicated chromosomal DNA, so successive heads contain host DNA of increasing distance from the prophage (several headfuls, each about 45 kb for Φ11-like phages).

| Feature | Generalized | Specialized | Lateral |
| --- | --- | --- | --- |
| Donor DNA | Random host fragments | Host DNA next to the attachment site | Host DNA downstream of the prophage (unidirectionally, up to about 300 kb or more) |
| Mechanism | Misrecognition of *pac*-like sequences on host DNA | Imprecise excision | In situ replication and headful packaging before excision |
| Frequency | Low per marker | Very low in LFT; high in HFT | High near the prophage (reported transfer frequencies of $10^{-3}$–$10^{-2}$ per PFU for adjacent genes; decreasing with distance) |
| Gene region | Whole chromosome | A few genes next to the attachment site | Genes downstream of the prophage integration site |
| Examples | P1, P22, Φ11 | λ | *S. aureus* Φ80α and Φ11 prophages; reported in *Salmonella* and *Streptococcus* |

Reported frequencies and ranges depend on the prophage, strain, and assay method. Lateral transduction is proposed to be a major driver of rapid bacterial evolution because it can move large regions of the chromosome, including operons and resistance determinants, at high frequency [Inference regarding evolutionary significance].

### Phage-Inducible Chromosomal Islands (PICIs) and Helper Phage Interference

**Phage-inducible chromosomal islands (PICIs)** are mobile genetic elements about 10–15 kb long that remain integrated in the host chromosome until a helper phage infects or is induced. They then excise, replicate, and are packaged into capsids made from helper phage proteins, often with **small capsids** to exclude the helper genome. SaPIs (*S. aureus* pathogenicity islands) are the best-known examples and encode toxins such as TSST-1.

| Mechanism of parasitism | Description |
| --- | --- |
| **Derepression by helper protein** | A helper phage protein binds the island repressor (Stl in SaPIs) and induces island excision |
| **Capsid remodeling** | The island encodes proteins (for example CpmA/CpmB in SaPI1) redirecting capsid assembly to smaller heads (about one-third the size) that cannot package the full helper genome |
| **Interference with helper reproduction** | Reduced helper phage titer; the island is transmitted at high frequency (for example $10^{-1}$–$10^{-2}$ transfer per PFU) |
| **Packaging** | The island *pac* site is recognized by the phage terminase small subunit, which the island may supply |

Related islands include the *Vibrio cholerae* PLE (phage-inducible chromosomal island-like element, which defends against phage ICP1) and the **EfCIV583** element in enterococci. PICIs significantly contribute to horizontal spread of virulence genes (toxins, superantigens) between strains and species.

### Gene Transfer Agents (GTAs)

**Gene transfer agents (GTAs)** are phage-like particles encoded by host chromosomal genes. They are produced in a subpopulation of cells and package fragments of the producing cell's DNA, with no preference for particular sequences. They do not contain a gene set that allows them to propagate as a phage.

| GTA | Producer | Particle and DNA | Notes |
| --- | --- | --- | --- |
| **RcGTA** | *Rhodobacter capsulatus* | Head about 30 nm, tail; packages about 4–5 kb random DNA fragments | Regulated by quorum sensing (GafA, CtrA phosphorelay); ~0.1–3% of the cells in the culture produce and release GTA through lysis; transfer frequencies of about $10^{-8}$–$10^{-6}$ per recipient |
| **DsGTA** | *Dinoroseobacter shibae* | ~ 4.2 kb | Alphaproteobacteria |
| **BaGTA** | *Bartonella* | ~ 14 kb (observed in some strains) | Linked to bacteriophage-derived gene clusters |
| **VSH-1** | *Brachyspira hyodysenteriae* | ~7.5 kb | Dysentery spirochete; packages random DNA fragments |
| **Methanococcus VTA** | *Methanococcus voltae* | ~4.4 kb | Archaeal example |

GTA genes are widely distributed in Alphaproteobacteria, and their evolutionary role is debated. Proposed explanations include **DNA repair template**, **gene exchange**, and **kin selection** (the producing cell dies, but relatives gain DNA). The relative importance of these functions remains under investigation [Inference].

### Mechanism of DNA Injection and Establishment in the Recipient

1. **Adsorption:** The phage binds a specific receptor on the cell surface (for example, LPS for P22, outer membrane protein LamB for λ, glucosyl-LPS or other terminal sugars for P1; teichoic acids for many Gram-positive phages). Receptor specificity determines the **host range**.
2. **Injection:** A contractile or non-contractile tail (Myoviridae, Siphoviridae, Podoviridae) delivers the dsDNA through the envelope. The DNA is injected from the capsid by internal pressure and by cell-driven processes.
3. **Protection of incoming DNA:** Host exonucleases such as RecBCD can degrade linear DNA ends. Phage proteins such as the λ Gam protein inhibit RecBCD. Transducing particles do not carry phage anti-RecBCD proteins in all cases, so host DNA fragments introduced by generalized transduction may be degraded unless they carry modified ends or are processed by RecBCD to create recombinogenic ends with **Chi sites**, which promote RecA loading.
4. **Integration:** RecA-dependent homologous recombination integrates the fragment into the recipient chromosome by two crossovers. In a *recA* mutant, complete transduction does not occur, but abortive transduction can.
5. **Heteroduplex resolution:** If donor and recipient alleles differ, mismatch repair can correct the donor sequence to the recipient allele or vice versa. Replication then segregates the two alleles.
6. **Phenotypic expression:** As in other HGT, new phenotypes appear after existing gene product dilutes and new product accumulates (phenotypic lag).

### Barriers and Factors Affecting Transduction

| Factor | Effect |
| --- | --- |
| **Receptor availability** | Without the phage receptor, the recipient cannot adsorb the particle. Receptor expression can be regulated (for example λ receptor LamB is induced by maltose) |
| **Restriction–modification (R-M)** | Recipient restriction enzymes can cut unmodified donor DNA inside the particle. Donors that carry the same modification pattern as the recipient give higher efficiency |
| **CRISPR-Cas and other defenses** | Spacer-matched DNA is cleaved. Also abortive infection systems, BREX, DISARM and others can block phage and sometimes affect transduced DNA |
| **Sequence divergence** | Recombination efficiency falls as donor–recipient divergence increases |
| **Superinfection immunity or exclusion** | A lysogen resists infection by related phages. Phage-encoded immunity prevents superinfection. Many prophages encode exclusion systems |
| **Divalent cations** | Ca²⁺ is required for P1 adsorption; Mg²⁺ supports adsorption of others. Citrate chelates Ca²⁺ and stops further infection after adsorption |
| **MOI** | Low MOI reduces killing of the recipient |
| **Mutations in the phage** | HT (high transduction) mutants of P22 package host DNA at higher frequency |
| **Chloroform and UV** | UV irradiation of the lysate inactivates the phage genome (increasing the relative proportion of transducing particles), because host DNA fragments in transducing particles are more resistant than the intact phage genome to inactivation by dose |

### Ecological and Evolutionary Significance

- **Gene flow:** Transduction occurs in soil, marine and freshwater environments, wastewater, and the intestinal tract. Estimated viral abundance in oceans is around $10^{7}$ particles per mL, and this vast reservoir is a potential vehicle for gene transfer, though environmental rates are difficult to measure.
- **Mobility of virulence determinants:** Phage carry or mobilize toxin genes (cholera toxin in CTXφ, which is a filamentous phage that integrates and does not package host DNA by transduction in the classical sense, Shiga toxin genes in lambdoid phages, diphtheria toxin in corynephage β, botulinum neurotoxin in some *Clostridium botulinum* phages, SaPI-encoded toxins).
- **Antibiotic resistance:** Phage-mediated transfer of resistance genes (for example, *tet*, *erm*, *mec* determinants in *S. aureus*) has been shown in laboratory and some environmental studies. The relative role of transduction compared with conjugation for clinical resistance spread remains debated and likely varies by species and setting [Inference].
- **Phage–host coevolution:** Transduction may transfer phage-resistance genes, and temperate prophages can carry accessory genes (morons) that benefit hosts (lysogenic conversion).
- **Lysogenic conversion:** A prophage confers a new phenotype on its host (toxins, serum resistance, type III effectors) independent of transduction.

### Medical and Applied Relevance

| Area | Relevance |
| --- | --- |
| **Pathogen evolution** | Spread of virulence factors between *S. aureus* lineages (SaPIs, lateral transduction); toxin genes carried by prophages (for example Shiga toxin, diphtheria toxin) |
| **Antibiotic resistance surveillance** | Detection of resistance genes in phage fractions of clinical and environmental samples |
| **Phage therapy safety** | Therapeutic phage candidates are screened to avoid temperate phages and generalized transduction (carrying toxin or resistance genes). Strictly lytic phages that do not package host DNA are preferred |
| **Strain construction** | P1 transduction is used for moving chromosomal alleles (for example Keio collection kanamycin-resistance knockouts) into new *E. coli* backgrounds. P22 serves the same role in *Salmonella* |
| **Genetic mapping** | Cotransduction mapping of genes in *E. coli*, *Salmonella*, *B. subtilis*, *Pseudomonas*, and others |
| **Cloning technology** | λ-based vectors and cosmids, phagemids with *in vivo* packaging, phage display in filamentous phage M13 |
| **Biotechnology** | Phage-mediated delivery of CRISPR-Cas systems or other payloads in phagemid form, a developing area of research |

Handling of lysates and phage requires biosafety practices. Procedures follow institutional guidelines, including sterilization of phage-contaminated materials.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Transduction is just infection by a phage | Transduction requires that a particle carry host DNA to the next cell; ordinary infection delivers phage DNA only |
| Transducing particles can replicate as phages in the recipient | Generalized transducing particles lack phage genes and cannot propagate; specialized transducing particles are defective and need a helper |
| All phages perform generalized transduction | Only some phages package host DNA at appreciable frequency; many phages degrade host DNA and package only their own |
| Specialized transduction can move any gene | It moves only genes next to the prophage attachment site (with exceptions such as lateral transduction) |
| Transduction frequency is high | For any individual marker in generalized transduction, frequencies are often $10^{-8}$–$10^{-5}$ per PFU; lateral transduction of adjacent genes can be much higher |
| Abortive transduction results in a stable inherited gene | Abortive transductants maintain the fragment but pass it to only one daughter cell at each division |
| Transduction is the same as lysogenic conversion | In lysogenic conversion the prophage's own genes change the host phenotype; in transduction, host DNA is carried by the phage |
| DNase should block transduction | DNA inside the capsid is protected, so DNase does not stop transduction (it does stop transformation) |
| GTAs are defective prophages that can be induced like normal phages | GTAs are specialized particles encoded by host genes; they package random fragments of the host genome and are not infectious phages |

### Conclusion

Transduction is phage-mediated gene transfer in which a capsid delivers host DNA to a new cell. Generalized transduction (by headful packagers such as P1 and P22) moves random host fragments and supports cotransduction mapping and strain construction. Specialized transduction (by temperate phages such as λ) moves genes adjacent to the prophage attachment site through imprecise excision. Lateral transduction, PICIs, and GTAs extend the picture by showing that phages and phage-like particles can transfer large chromosomal regions, mobile islands, and random DNA fragments at significant frequencies. Outcomes in the recipient depend on receptor availability, restriction systems, RecA-dependent recombination, and sequence homology. Frequencies, fragment sizes, and mapping relationships in this reference are representative ranges and must be measured for each phage–host system.

**Related Topics**

- Bacteriophage structure, replication, and the lytic-lysogenic decision
- Lysogeny, prophage induction, and the SOS response
- Homologous recombination: RecA, RecBCD, and Chi sites
- Restriction–modification systems and CRISPR-Cas defense against phages
- Conjugation and transformation as alternative HGT routes
- Pathogenicity islands and mobile genetic elements
- Phage therapy and phage engineering
- Cloning vectors derived from phages: λ vectors, cosmids, phagemids
- Bacterial genetic mapping methods
- Viral ecology and the marine virome