## Plasmids

<syllabot_broad_topic/>

### Overview

A **plasmid** is an extrachromosomal DNA molecule that replicates autonomously, independent of the host chromosome's replication cycle, and is inherited by daughter cells. Most bacterial plasmids are double-stranded, covalently closed circles. Linear plasmids and plasmids of archaea and some eukaryotes (for example the yeast 2 µm plasmid) also exist. The term "plasmid" was introduced by Joshua Lederberg in 1952. Early landmarks include the discovery of the F (fertility) factor and bacterial conjugation in the 1940s and the identification of transferable multidrug-resistance (R) plasmids in *Shigella* in Japan in the 1950s.

Plasmids carry **accessory genes**, which are generally not required for growth under all conditions but can provide strong selective advantages in specific environments (antibiotic resistance, toxin production, metabolism of unusual substrates, symbiosis, virulence). Plasmids are major vehicles of **horizontal gene transfer (HGT)**, the movement of genetic material between cells by routes other than parent-to-offspring inheritance. They are also the most widely used platform for recombinant DNA technology.

**Key Points**

- Plasmids range from about 1 kb (small cryptic plasmids) to over 2 Mb (megaplasmids and chromids), and copy numbers range from 1 to several hundred per cell.
- A plasmid needs a **replicon** (an origin of replication plus its regulatory elements), and usually a **copy-number control** system, a **stable inheritance** system (multimer resolution, active partitioning, toxin–antitoxin "addiction"), and, for self-transmissible plasmids, a conjugation module.
- Plasmids are classified by **incompatibility (Inc) group**, **replicon type**, **mobility (MOB) relaxase family**, **mating-pair formation (MPF) type**, size, host range, and function.
- Conjugative plasmids are major spreaders of antibiotic resistance genes (for example *bla*CTX-M, *bla*KPC, *bla*NDM, *mcr-1*, *qnr*), often carried on transposons and integrons.
- Plasmid carriage imposes a **fitness cost** that is often reduced by compensatory evolution, so persistence depends on selection, transfer, and stable maintenance together.
- Engineered plasmids (cloning, expression, shuttle, CRISPR, and BAC vectors) are central to molecular biology and biotechnology.
- Numerical values (copy numbers, sizes, transfer rates) are representative and vary with species, strain, medium, temperature, and measurement method.

### Basic Properties

| Property | Typical values and notes |
| --- | --- |
| Size | ~1 kb to >2 Mb. Small cryptic plasmids carry little beyond replication genes; megaplasmids (for example *Sinorhizobium meliloti* pSymA ~1.35 Mb, pSymB ~1.68 Mb) approach the size of small chromosomes |
| Topology | Mostly circular; linear plasmids occur in *Borrelia* (hairpin telomeres), *Streptomyces* (terminal proteins), and phage-plasmids such as N15 |
| Copy number | Single-copy (F plasmid, ~1–2 per chromosome) through low (~5, pSC101), medium (~10–20), to high (several hundred, pUC derivatives) |
| GC content | Often differs from the host chromosome (frequently lower), a signature of horizontal acquisition |
| Host range | Narrow (restricted to related species, for example IncF in Enterobacterales) or broad (for example IncP-1 RK2/RP4, IncQ RSF1010, IncW) |
| Essentiality | Generally dispensable. *Chromids* (second replicons with essential genes and chromosome-like codon usage) are distinguished from true plasmids |

#### DNA Topological Forms

Closed-circular plasmid DNA is **supercoiled**. A refresher on the underlying topology: the **linking number** $Lk$ is the number of times one strand winds around the other in a closed circle. It cannot change without strand breakage, and it partitions into **twist** ($Tw$) and **writhe** ($Wr$):

$$Lk = Tw + Wr$$

Cellular plasmids are negatively supercoiled (underwound), with a superhelical density $\sigma = (Lk - Lk_0)/Lk_0$ typically around $-0.05$ to $-0.07$, where $Lk_0$ is the linking number of the relaxed molecule.

| Form | Description | Relative mobility in agarose (no intercalator) |
| --- | --- | --- |
| Supercoiled (covalently closed circular, CCC) | Compact, interwound; predominant form in fresh preps | Fastest |
| Linear | Double-strand break; also produced by a single-cut restriction digest | Intermediate |
| Open circular / nicked (OC) | Single-strand nick relaxes supercoils | Slowest |
| Multimers (dimers, trimers) | Head-to-tail concatemers formed by homologous recombination | Each multimer runs slower than the corresponding monomeric form |

Apparent mobilities depend on gel concentration, voltage, buffer, and the presence of ethidium bromide or other intercalators, so the order can change under some conditions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 380" width="520" height="380" role="img">
<title>Plasmid Forms on an Agarose Gel (svg_diagram)</title>
<rect width="520" height="380" fill="#ffffff" />
<text x="260" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Plasmid Forms on an Agarose Gel (svg_diagram)</text>
<rect x="60" y="50" width="400" height="270" fill="#263238" rx="4" />
<rect x="85" y="58" width="50" height="10" fill="#0d1519" />
<rect x="175" y="58" width="50" height="10" fill="#0d1519" />
<rect x="265" y="58" width="50" height="10" fill="#0d1519" />
<rect x="355" y="58" width="50" height="10" fill="#0d1519" />
<rect x="85" y="150" width="50" height="6" fill="#ffcc80" opacity="0.6" />
<rect x="85" y="262" width="50" height="9" fill="#ffe0b2" />
<rect x="175" y="204" width="50" height="8" fill="#ffe0b2" />
<rect x="265" y="150" width="50" height="6" fill="#ffcc80" opacity="0.6" />
<rect x="265" y="222" width="50" height="6" fill="#ffcc80" opacity="0.7" />
<rect x="265" y="262" width="50" height="8" fill="#ffe0b2" />
<rect x="355" y="100" width="50" height="4" fill="#b0bec5" />
<rect x="355" y="130" width="50" height="4" fill="#b0bec5" />
<rect x="355" y="165" width="50" height="4" fill="#b0bec5" />
<rect x="355" y="205" width="50" height="4" fill="#b0bec5" />
<rect x="355" y="245" width="50" height="4" fill="#b0bec5" />
<rect x="355" y="285" width="50" height="4" fill="#b0bec5" />
<text x="110" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Lane 1</text>
<text x="110" y="356" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Uncut prep</text>
<text x="200" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Lane 2</text>
<text x="200" y="356" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Single-cut digest</text>
<text x="290" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Lane 3</text>
<text x="290" y="356" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Prep with dimer</text>
<text x="380" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Lane 4</text>
<text x="380" y="356" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Marker</text>
<text x="52" y="157" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#444444">Open circular</text>
<text x="52" y="211" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#444444">Linear</text>
<text x="52" y="229" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#444444">Supercoiled dimer</text>
<text x="52" y="269" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#444444">Supercoiled monomer</text>
<text x="470" y="62" font-family="Arial, sans-serif" font-size="10" fill="#444444">Wells</text>
<text x="260" y="373" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#666666">Schematic; band positions are idealized and depend on gel conditions.</text>
</svg>

### Classification of Plasmids

#### By Function

| Category | Examples | Typical accessory functions |
| --- | --- | --- |
| **Fertility (F) plasmids** | F factor (~100 kb, IncFI) | Conjugative transfer (*tra* genes), pilus, surface exclusion; integration into the chromosome gives Hfr strains |
| **Resistance (R) plasmids** | R1, R100, RP4/RK2, pKPC-type plasmids | Resistance to antibiotics, heavy metals, disinfectants; often carry integrons and transposons |
| **Col plasmids** | ColE1, ColIb | Bacteriocins (colicins) and immunity proteins; ColE1 is small, non-conjugative but mobilizable |
| **Virulence plasmids** | pXO1 and pXO2 (*Bacillus anthracis*), pYV (*Yersinia*), pINV (*Shigella*), Ti (*Agrobacterium*) | Toxins, capsule, type III secretion systems, tumor induction |
| **Degradative/catabolic plasmids** | TOL (pWW0, toluene/xylene), CAM (camphor), NAH (naphthalene) in *Pseudomonas* | Catabolism of aromatic and other organic compounds |
| **Symbiotic plasmids** | pSym of *Rhizobium* | Nodulation (*nod*) and nitrogen fixation (*nif*, *fix*) genes |
| **Cryptic plasmids** | Many small plasmids | No known phenotype |
| **Phage-plasmids** | P1, N15 | Temperate phages that persist as plasmids (P1 circular, N15 linear) |

#### By Transfer Capability

| Class | Genetic content | Example |
| --- | --- | --- |
| **Conjugative (self-transmissible)** | *oriT* + relaxase + type IV coupling protein (T4CP) + mating-pair formation (MPF) system | F, RP4, R388 |
| **Mobilizable** | *oriT* + relaxase (and often accessory proteins) but no complete MPF; transferred using the machinery of a co-resident conjugative plasmid | ColE1 (needs Mob proteins and a helper), RSF1010 |
| **Non-mobilizable** | No *oriT* or relaxase; may still transfer by transformation, transduction, or by cointegrate formation with a mobile element | Many small cryptic plasmids |

Genomic surveys commonly find that roughly a quarter of sequenced plasmids are conjugative and another sizable fraction mobilizable, but percentages depend on the database and annotation method.

#### By Relaxase (MOB) Family and MPF Type

A **relaxase** is the plasmid-encoded enzyme that nicks one DNA strand at *oriT* and remains covalently attached to the 5′ end (through a catalytic tyrosine). The **type IV secretion system (T4SS)** is a membrane-spanning, multi-protein secretion machine that exports DNA-protein complexes; in conjugation its pilus-forming and channel components are called the MPF system, and the **type IV coupling protein (T4CP)** links the relaxosome to the channel.

| MOB family | Prototype relaxase (plasmid) |
| --- | --- |
| MOB~F~ | TraI (F), TrwC (R388) |
| MOB~P~ | TraI (RP4), Mob (ColE1) |
| MOB~Q~ | MobA (RSF1010) |
| MOB~H~ | Relaxases of IncH plasmids |
| MOB~C~ | Relaxases of many *Clostridium* and related plasmids |
| MOB~V~ | MobM (pMV158) |

| MPF type | Typical examples |
| --- | --- |
| MPF~T~ | Ti plasmid VirB system, RP4, R388 |
| MPF~F~ | F and related IncF plasmids |
| MPF~I~ | IncI plasmids (for example R64, ColIb-P9) |
| MPF~G~, MPF~FA~, MPF~FATA~ | Types found in Bacteroidetes, Gram-positive bacteria (Firmicutes, Actinobacteria), and others |

#### By Incompatibility Group

**Incompatibility** is the inability of two related plasmids to be stably maintained in the same cell line. It arises because the plasmids share the same replication-control or partition components, so the cell cannot "count" or segregate them independently. Over generations, random segregation and replication drift leave one plasmid type per cell. The Inc scheme (classically defined by incompatibility tests, today often by sequence-based **PCR-based replicon typing, PBRT**) is the standard nomenclature.

| Inc group | Host range | Typical features |
| --- | --- | --- |
| IncF (FI, FII, FIB) | Enterobacterales (narrow) | ~45–200 kb; carry *bla*CTX-M, aminoglycoside resistance, virulence factors; multi-replicon structure common |
| IncI1 / IncI2 | Enterobacterales | ~60–100 kb; *bla*CTX-M, *bla*CMY; IncI2 frequently carries *mcr-1* |
| IncN, IncX | Enterobacterales (IncN broader) | IncN carry *qnr*, *bla*KPC variants; IncX4 frequently carries *mcr-1* |
| IncL/M | Enterobacterales | *bla*OXA-48 spread (pOXA-48 type) |
| IncA/C (IncC) | Broad within Gram-negatives | Large (~150 kb) multidrug-resistance plasmids; *bla*CMY, *bla*NDM |
| IncH (HI1, HI2) | Enterobacterales | Large (~200–300 kb); temperature-regulated transfer (more efficient at lower temperatures); metal and antibiotic resistance |
| IncP-1 (RK2/RP4) | Broad (many Gram-negative bacteria) | ~60 kb; used as a broad-host-range backbone |
| IncQ | Broad | Small (~8.7 kb), mobilizable; RSF1010 strand-displacement replication |
| IncW | Broad | R388, many resistance determinants |

### Plasmid Replication

Plasmids use host replication enzymes (DNA polymerase III, DnaB helicase, DnaG primase, and so on) but supply their own initiation machinery: an origin, often an initiator protein (Rep), and regulators.

#### Replication Modes

| Mode | Mechanism | Examples |
| --- | --- | --- |
| **Theta (θ) replication** | Origin melting, primer synthesis, then bidirectional (or unidirectional) semi-conservative replication of a circle through a θ-shaped intermediate | ColE1/pMB1, R1 (IncFII), F, RK2, pSC101, iteron plasmids |
| **Rolling-circle replication (RCR)** | Rep nicks the double-strand origin (*dso*), leaving a 3′-OH that primes leading-strand synthesis; the old strand is displaced as ssDNA and later converted to dsDNA from a single-strand origin (*sso*) | Many small Gram-positive plasmids (pT181, pC194, pMV158, pUB110) |
| **Strand-displacement replication** | Plasmid-encoded helicase and primase, with replication proceeding from each strand origin without a lagging-strand synthesis coupled to the leading strand | IncQ plasmid RSF1010 (RepA helicase, RepB′ primase, RepC initiator) |
| **Linear plasmid replication** | Hairpin telomeres (resolved by telomere resolvases such as ResT or phage TelN) or terminal-protein priming | *Borrelia* linear plasmids, N15, *Streptomyces* linear plasmids |

#### ColE1-Type Replication and RNA-Based Control

ColE1-type (pMB1, p15A) plasmids depend on an RNA primer and use antisense RNA to limit initiation. A refresher: an **antisense RNA** is a small RNA complementary to a target RNA; pairing prevents the target from folding or functioning correctly.

```mermaid
flowchart TD
    A["RNAII transcribed from promoter upstream of ori"] --> B["RNAII folds, forms stable RNA-DNA hybrid near ori"]
    B --> C["RNase H cleaves RNAII, exposing 3 prime OH primer"]
    C --> D["DNA Pol I extends primer, then replisome (Pol III) takes over"]
    D --> E["Unidirectional theta replication of plasmid"]
    F["RNAI: about 108 nt antisense RNA, encoded on opposite strand"] --> G["RNAI pairs with RNAII; Rop protein stabilizes the duplex"]
    G -. "inhibits" .-> B
```

- Higher plasmid copy number means more RNAI per cell. This produces more RNAI–RNAII pairing and fewer successful primers, which reduces the initiation rate and holds copy number near a set point.
- RNAI is unstable, so RNAI concentration tracks plasmid copy number and responds quickly to changes.
- The accessory protein **Rop (Rom)** accelerates RNAI–RNAII pairing, so deleting *rop* modestly increases copy number.
- In **pUC** plasmids (derived from pBR322), a point mutation in the RNAII/RNAI region together with loss of *rop* weakens the control system. The result is a copy number of several hundred (commonly cited as ~500–700 at 37 °C in rich medium, but variable), which is why pUC derivatives give high DNA yields.

#### Antisense Control in IncFII Plasmids (R1)

In plasmid R1, the antisense RNA **CopA** (~90 nt) base-pairs with the leader region of the *repA* mRNA (target **CopT**). This prevents translation of a leader peptide (*tap*) that is translationally coupled to *repA* and so blocks synthesis of the initiator protein RepA. The transcriptional repressor CopB further decreases *repA* transcription at high copy number.

#### Iteron-Based Control

Plasmids such as RK2 (TrfA), R6K (π), P1 (RepA), and F (RepE) have origins containing repeated sequences called **iterons** to which the plasmid initiator protein binds. Two models describe how copy number is controlled:

- **Titration:** iterons on the plasmid copies bind the limiting initiator, so more plasmid copies sequester more Rep protein and reduce the free Rep concentration.
- **Handcuffing (coupling):** Rep bound to iterons on two different plasmid molecules associates, forming a pair that cannot initiate. Rep mutations that weaken dimerization or coupling typically produce a **copy-up** phenotype.

Rep also cooperates with host DnaA (which binds DnaA boxes in the origin) and with host proteins such as IHF to unwind the origin and load the DnaB helicase.

#### A Simple Model of Copy-Number Homeostasis

A minimal model for the average copy number $n$ per cell, with a per-plasmid initiation frequency $f(n)$ that decreases with $n$ and a specific growth (dilution) rate $\mu$, is

$$\frac{dn}{dt} = f(n)\,n - \mu\,n$$

If $f(n) = \dfrac{f_0}{1 + (n/K)^h}$ (a Hill-type negative feedback with half-saturation constant $K$ and cooperativity $h$), then the steady state satisfies $f(n^*) = \mu$:

$$n^* = K\left(\frac{f_0}{\mu} - 1\right)^{1/h}$$

This fixed point is stable because $f'(n^*) < 0$. The model is a simplification (it ignores replication timing within the cell cycle and discrete copy numbers) but it captures why copy number returns to a set point after a perturbation: an increase in $n$ lowers $f$, and a decrease raises it.

### Rolling-Circle Replication in Detail

1. The Rep protein binds the **double-strand origin (*dso*)** and introduces a nick in one strand, forming a covalent phosphotyrosine bond with the 5′ phosphate.
2. A host helicase (PcrA in Gram-positive bacteria) unwinds the DNA, and host DNA polymerase III extends the free 3′-OH, displacing the old (+) strand.
3. After one round, Rep catalyzes cleavage and strand transfer at the regenerated *dso*, releasing a single-stranded circle (ssDNA intermediate).
4. The ssDNA circle is converted to double-stranded DNA by host enzymes, with RNA polymerase making primers at the **single-strand origin (*sso*)**.

Rolling-circle plasmids are notably accumulated as ssDNA during replication and can be detected by single-strand-specific probing or S1 nuclease sensitivity. They are often small (<10 kb) and broad-host-range in Gram-positive bacteria.

### Plasmid Maintenance and Stability

A plasmid that is not beneficial in the current environment will be lost unless it keeps up with host division. Multiple layers of stability systems prevent loss.

```mermaid
flowchart LR
    A["Replication initiation"] --> B["Copy-number control: antisense RNA or iterons"]
    B --> C["Multimer resolution: Xer-cer, Cre-loxP, resolvases"]
    C --> D["Active partition: ParABS, ParMRC, TubZRC"]
    D --> E["Both daughters inherit plasmid"]
    D -. "failure" .-> F["Plasmid-free daughter cell"]
    F --> G["Post-segregational killing: stable toxin outlasts labile antitoxin"]
```

#### Random Segregation and Loss

If $N$ plasmid copies are distributed independently and at random to the two daughter cells at division, the probability that a specific daughter receives none is $2^{-N}$. The probability that a division yields at least one plasmid-free daughter is therefore

$$P_{\text{loss}} = 2 \cdot 2^{-N} = 2^{1-N}$$

for $N \geq 1$. This assumption of free random distribution is an idealization (clustering, handcuffing, and partition systems change real distributions), but it shows why high-copy plasmids tolerate no partition system while low-copy plasmids require one.

**Example**

```python
for N in (1, 2, 5, 10, 20, 50):
    p = 2 ** (1 - N)
    print(f"N = {N:>2}: P(plasmid-free daughter per division) = {p:.3e}")
```

**Output**



```
N =  1: P(plasmid-free daughter per division) = 1.000e+00
N =  2: P(plasmid-free daughter per division) = 5.000e-01
N =  5: P(plasmid-free daughter per division) = 6.250e-02
N = 10: P(plasmid-free daughter per division) = 1.953e-03
N = 20: P(plasmid-free daughter per division) = 1.907e-06
N = 50: P(plasmid-free daughter per division) = 1.776e-15
```

Loss probability falls by roughly half for each additional copy. A single-copy plasmid such as F would be lost at essentially every division without active partitioning, which is why F has a robust partition system.

#### Multimer Resolution

Homologous recombination between plasmid copies can create **plasmid multimers** (dimers and higher). Multimers reduce the number of independently segregating units, the so-called "dimer catastrophe", and increase the loss rate. Plasmids encode site-specific recombination systems that resolve multimers to monomers:

| System | Plasmid | Components |
| --- | --- | --- |
| *cer* site | ColE1 | Host XerC/XerD tyrosine recombinases, with host accessory proteins (ArgR, PepA) |
| *loxP*/Cre | P1 | Plasmid-encoded Cre recombinase |
| *rfsF*/ResD | F | Plasmid-encoded ResD recombinase |
| *mrs*/resolvase (serine recombinase) | RK2 | Plasmid-encoded resolvase |

#### Active Partition Systems

A partition (*par*) system generally has three elements: a **centromere-like site**, a **centromere-binding protein**, and a **motor NTPase** that moves the plasmid copies to opposite cell halves before division.

| Type | NTPase | Adaptor | Centromere | Mechanism | Examples |
| --- | --- | --- | --- | --- | --- |
| **Type I (ParA/Walker-type)** | Walker-type ATPase (ParA, SopA) | ParB (or SopB) | *parS* (*sopC*) | ParA bound non-specifically to the nucleoid drives movement of ParB–centromere complexes; ParB can spread on DNA | P1 ParABS, F SopABC, many chromosomal systems |
| **Type II (actin-like)** | Actin-like ParM | ParR | *parC* | ParM filaments undergo dynamic instability; filaments capped by ParR–*parC* push plasmids apart | R1 ParMRC |
| **Type III (tubulin-like)** | Tubulin-like TubZ | TubR | *tubC* | TubZ filaments treadmill and move plasmids | *Bacillus thuringiensis* pBtoxin, *B. anthracis* pXO1 |
| **Type IV** | None | Single protein (for example StbA of R388) | Centromere | Proposed to act without a dedicated NTPase [Inference] | R388 |

#### Toxin–Antitoxin Systems and Post-Segregational Killing

A **toxin–antitoxin (TA) system** encodes a stable toxin and an unstable antitoxin. Plasmid-containing cells constantly make antitoxin, but when a daughter cell loses the plasmid, the labile antitoxin decays and the stable toxin kills the cell or arrests its growth (**post-segregational killing, PSK**, or "plasmid addiction").

| Type | Antitoxin | Toxin action | Example |
| --- | --- | --- | --- |
| **I** | Antisense RNA that blocks toxin mRNA translation | Membrane-damaging peptide | *hok/sok* (R1) |
| **II** | Protein antitoxin that binds and neutralizes the toxin; degraded by host proteases such as Lon | Varied (gyrase poison, mRNA endoribonuclease) | *ccdAB* (F; CcdB poisons gyrase), *relBE*, *parDE* |
| **III** | RNA antitoxin that binds the toxin protein | Endoribonuclease | *toxIN* |

Types IV–VI exist, in which the antitoxin counteracts a target of the toxin or acts as a proteolytic adaptor or enzyme. Many TA systems are also found on chromosomes, where their physiological role (stress response, defense against phage, persistence) is debated, and plasmid-borne TA systems may also contribute to defense and competition between plasmids.

Plasmids additionally encode **restriction–modification** systems that act similarly as addiction modules, and anti-restriction and anti-CRISPR genes in some cases.

### Conjugation

**Conjugation** is the unidirectional transfer of DNA from a donor to a recipient cell through direct contact, mediated by a T4SS. It is the principal mechanism of plasmid dissemination.

```mermaid
flowchart TD
    A["Donor carries conjugative plasmid; recipient is plasmid-free"] --> B["Pilus (MPF system) contacts recipient; mating pair forms"]
    B --> C["Relaxosome assembles at oriT; relaxase nicks nic site"]
    C --> D["Relaxase-ssDNA complex recruited by T4CP"]
    D --> E["T4SS exports ssDNA with covalently attached relaxase"]
    E --> F["Donor: rolling-circle replication regenerates plasmid"]
    E --> G["Recipient: complementary strand synthesized, relaxase recircularizes DNA"]
    F --> H["Both cells carry the plasmid: transconjugant"]
    G --> H
```

#### Genetic Modules of the Conjugative F Plasmid

| Component | Function |
| --- | --- |
| ***oriT*** | Origin of transfer; contains the *nic* site where the relaxase cuts |
| **Relaxase (TraI, with helicase activity)** | Nicks *oriT*, remains covalently bound to the 5′ end, and unwinds DNA for transfer |
| **Relaxosome accessory proteins (TraY, TraM, host IHF)** | Assemble the nucleoprotein complex at *oriT* |
| **TraD (T4CP)** | Couples the relaxosome to the T4SS and pumps ssDNA |
| **MPF genes (*traA*, *traB*, and others)** | Assemble the F pilus (pilin TraA) and transport channel |
| **Mating-pair stabilization (TraN) and entry/surface exclusion (TraS, TraT)** | Stabilize contacts; prevent redundant transfer between cells that already carry the plasmid |
| **Regulation (TraJ, FinOP)** | Control *tra* operon expression (FinOP is an antisense RNA/protein repression system) |

The F plasmid *tra* region spans roughly 33 kb. Typical conjugation frequencies span orders of magnitude (from 10^-8 to near 1 transconjugant per donor) depending on the plasmid, host pair, mating conditions (liquid versus surface), temperature, and derepression state.

#### Related Phenomena

- **Hfr strains:** F integrated into the chromosome by recombination between insertion sequences (IS) or homologous regions. It transfers chromosomal genes starting at the integrated *oriT* and is used for chromosome mapping by interrupted mating.
- **F′ plasmids:** F excised imprecisely from the chromosome, carrying a chromosomal segment.
- **Pheromone-responsive plasmids (for example pCF10 of *Enterococcus faecalis*):** Recipient cells secrete peptide pheromones that induce donor aggregation substance and conjugation.
- **Streptomyces plasmid transfer:** Transfer of dsDNA through a single FtsK-like protein (TraB) that works with a spreading mechanism through mycelium.
- **Integrative conjugative elements (ICEs):** Chromosomally integrated elements that use plasmid-like conjugation machinery. They are related to plasmids and often treated alongside them in mobile-genetic-element studies.

#### Plasmids and Other Transfer Routes

Plasmids also move by:

- **Natural transformation** in competent species (for example *Streptococcus pneumoniae*, *Acinetobacter baylyi*), although plasmid establishment is limited by the need to reconstitute a circle from the single strand taken up (multimers or recombination help).
- **Transduction** (generalized transduction packaging plasmids into phage heads, or phage-plasmids).
- **Artificial** methods: CaCl~2~ heat-shock transformation and **electroporation**.

### Accessory Genes and Mobile Genetic Elements

Plasmids are a major platform for assembling and spreading adaptive gene cassettes through other mobile elements:

- **Insertion sequences (IS):** Small transposable elements encoding only a transposase.
- **Transposons:** Larger elements such as Tn3-family members (Tn3, Tn21) and composite transposons (flanking IS copies). For example, Tn4401 carries *bla*KPC.
- **Integrons:** Genetic platforms with an integrase (IntI) and an *attI* site that capture gene cassettes as free circular elements via site-specific recombination, assembling arrays of resistance genes expressed from a common promoter (Pc).

| Resistance | Selected determinants frequently plasmid-borne |
| --- | --- |
| β-lactams | *bla*TEM, *bla*SHV, *bla*CTX-M (extended-spectrum β-lactamases), *bla*KPC, *bla*NDM, *bla*OXA-48 (carbapenemases), *bla*CMY (AmpC) |
| Aminoglycosides | Aminoglycoside-modifying enzymes (*aac*, *aph*, *ant*), 16S rRNA methyltransferases (*rmtB*, *armA*) |
| Quinolones | *qnr* (pentapeptide repeat proteins protecting gyrase), *aac(6′)-Ib-cr* |
| Polymyxins | *mcr-1* and variants (phosphoethanolamine transferases) |
| Tetracyclines, sulfonamides, trimethoprim, chloramphenicol | *tet*, *sul*, *dfr*, *cat* |
| Metals/biocides | Mercury (*mer* operon), copper, silver, arsenic, quaternary ammonium efflux (*qac*) |

Some well-characterized virulence and symbiosis plasmids illustrate non-resistance roles:

- ***Agrobacterium tumefaciens* Ti plasmid (~200 kb):** The *vir* genes encode a T4SS that exports the T-DNA into plant cells, where it integrates and drives opine synthesis and tumor formation. The plasmid also carries opine catabolism genes and conjugative transfer genes regulated by quorum sensing and opines.
- ***Bacillus anthracis* pXO1 (~182 kb) and pXO2 (~96 kb):** pXO1 carries the toxin genes (*pagA*, *lef*, *cya*) and pXO2 carries capsule biosynthesis genes (*capBCADE*).
- ***Rhizobium* pSym:** Contains *nod*, *nif*, and *fix* genes for nodulation and nitrogen fixation.

### Plasmid Ecology and Evolution

#### Fitness Cost and Compensation

Carrying a plasmid usually costs the host energy and resources (DNA replication, expression of plasmid genes, membrane burden from conjugative machinery, gene dosage imbalance). Reported costs are often modest (from near zero to around 10% growth-rate reduction) but vary widely between plasmid–host pairs. Costs can be reduced by **compensatory evolution**, with mutations on the plasmid or the chromosome (for example in regulators or helicases that dampen plasmid gene expression). The relative importance of chromosomal versus plasmid compensatory mutations differs between systems [Inference].

#### A Simple Model of Plasmid Persistence

Consider the fraction $p$ of plasmid-bearing cells with a fitness cost $s$, segregational loss rate $\mu$, and an effective conjugation term $\gamma$ (rate of infection of plasmid-free cells by plasmid-bearing cells, scaled by the plasmid-bearing population):

$$\frac{dp}{dt} = -s\,p(1-p) - \mu\,p + \gamma\,p(1-p)$$

Plasmid-bearing cells can increase when initially rare if $\gamma - s - \mu > 0$ (that is, if the conjugative transfer rate exceeds the combined cost and loss rates). This highlights the **plasmid paradox**: plasmids can persist without positive selection only if the transfer rate is high enough, the cost is low enough or compensated, or selection (for example antibiotics, metals) intermittently favors the plasmid. This is a simplified, well-mixed model that ignores spatial structure, biofilms, and the diversity of plasmid–host interactions.

#### Evolutionary Dynamics

- **Modularity:** Plasmids are mosaics of backbone modules (replication, stability, transfer) and variable accessory regions, so they recombine and evolve rapidly.
- **Host range evolution:** Adaptation of narrow-host-range plasmids to new hosts can occur through mutations in the replication initiator or regulators.
- **Co-selection:** Heavy metals, biocides, and antibiotics can co-select for plasmids carrying linked resistance genes.
- **Plasmid-borne anti-defense:** Anti-restriction, anti-CRISPR, and entry exclusion genes help plasmids persist against host defenses.
- **Defense by hosts:** CRISPR-Cas, restriction–modification, and other systems can target plasmids, and some host-encoded systems specifically restrict incoming plasmids.

### Plasmids in Archaea and Eukaryotes

| Group | Notes |
| --- | --- |
| Archaea | Plasmids occur in many lineages (for example *Sulfolobus* conjugative plasmids such as pNOB8, and small cryptic plasmids of halophiles and methanogens); some encode viral-like or conjugation-like systems, and archaeal plasmids often use rolling-circle or θ replication |
| Yeast | The 2 µm plasmid of *Saccharomyces cerevisiae* is a ~6.3 kb selfish element with its own partition (Rep1/Rep2, *STB*) and Flp recombinase amplification system; many yeast vectors are derived from it (YEp) |
| Mitochondria and plastids of some fungi and plants | Linear and circular plasmids and plasmid-like DNAs |

### Laboratory Methods

#### Plasmid Isolation: Alkaline Lysis

The Birnboim–Doly alkaline lysis method (the basis of most miniprep kits) exploits the fact that covalently closed circular plasmid DNA renatures after denaturation, while large chromosomal DNA does not.

1. **Resuspension (Solution I):** Tris, EDTA (chelates divalent cations that stabilize membranes and inhibit DNases), and RNase A (removes RNA).
2. **Lysis (Solution II):** NaOH and SDS. SDS solubilizes membranes and proteins, and high pH (~12) denatures DNA, including chromosomal DNA. The two strands of a closed plasmid remain topologically interlinked.
3. **Neutralization (Solution III):** Acidic potassium acetate. Plasmid strands rapidly renature, whereas the long chromosomal DNA tangles into an insoluble network. SDS precipitates with potassium as potassium dodecyl sulfate, carrying proteins and chromosomal DNA into the pellet.
4. **Clearing and binding/precipitation:** Centrifugation yields a supernatant containing plasmid DNA, which is then bound to a silica membrane (in kits in the presence of chaotropic salts) or precipitated with isopropanol or ethanol.

Over-vigorous mixing shears chromosomal DNA into fragments that can contaminate the plasmid prep, and prolonged exposure to alkali irreversibly denatures plasmid DNA ("denatured plasmid" runs as a fast band).

#### Characterization

| Method | Information |
| --- | --- |
| Agarose gel electrophoresis | Plasmid size (after linearization), forms, multimers |
| Restriction mapping | Sites, size, rearrangements; fingerprinting |
| **S1-PFGE** (S1 nuclease linearization followed by pulsed-field gel electrophoresis) | Number and size of large plasmids in a strain |
| **PBRT** (PCR-based replicon typing), PlasmidFinder | Inc group and replicon detection from sequence or PCR |
| Whole-genome sequencing, especially long-read (Oxford Nanopore, PacBio) and hybrid assembly | Complete plasmid sequences; short-read assemblies often fragment plasmids because of repeats (IS, transposons) |
| Plasmid assemblers and classifiers (for example plasmidSPAdes, Unicycler, MOB-suite, Platon, COPLA, gplas) | Recovering and typing plasmid contigs; tool performance and database content change over time |
| Hi-C / proximity ligation | Linking plasmids to their host cells in complex communities |
| Conjugation assays (filter or liquid matings with selective plating) | Transfer frequency (transconjugants per donor or per recipient) |
| qPCR / digital PCR | Plasmid copy number per chromosome |

#### Plasmid Curing

Plasmid loss can be induced with agents that interfere with replication or increase segregational loss (acridine orange, ethidium bromide, SDS, elevated growth temperature, novobiocin at sublethal doses), by **incompatibility curing** (introducing a compatible-incompatible plasmid with a counter-selectable marker, for example *sacB* in sucrose), or by CRISPR-Cas targeting of the plasmid. Efficiency depends on the plasmid and host.

#### Quantitative Examples

**Example: Plasmid copy number by qPCR**

Using a single-copy chromosomal gene as a reference, relative plasmid copy number per chromosome is estimated by

$$n = E^{\,Ct_{\text{chr}} - Ct_{\text{plasmid}}}$$

where $E$ is the amplification efficiency per cycle (2.0 for perfect doubling) and $Ct$ is the threshold cycle. This assumes both amplicons have similar efficiency and that the chromosomal reference is at one copy per genome equivalent (cells in fast growth contain more copies near the origin; choose the reference locus accordingly).

```python
ct_plasmid = 16.2
ct_chrom = 21.9

for E in (2.00, 1.95):
    n = E ** (ct_chrom - ct_plasmid)
    print(f"E = {E:.2f}: copies per chromosome = {n:.1f}")
```

**Output**



```
E = 2.00: copies per chromosome = 52.0
E = 1.95: copies per chromosome = 45.0
```

The difference of roughly 15% for a small efficiency change shows why efficiency should be measured with a standard curve rather than assumed.

**Example: Mass to molecule number**

An average base pair of double-stranded DNA has a mass of about 650 g/mol. For a 2,686 bp plasmid (pUC19):

```python
bp = 2686
mass_ng = 100
avogadro = 6.022e23

mw = bp * 650                      # g/mol
moles = mass_ng * 1e-9 / mw        # mol
pmol = moles * 1e12
copies = moles * avogadro

print(f"MW = {mw:,} g/mol")
print(f"{mass_ng} ng = {pmol:.4f} pmol = {copies:.3e} molecules")
```

**Output**



```
MW = 1,745,900 g/mol
100 ng = 0.0573 pmol = 3.449e+10 molecules
```

**Example: Transformation efficiency**

If 10 pg (1 × 10^-5 µg) of plasmid is used to transform competent cells, cells are recovered in 1,000 µL, 100 µL is plated, and 250 colonies grow:

$$\text{Efficiency} = \frac{250 \times (1000/100)}{1 \times 10^{-5}\ \mu\text{g}} = 2.5 \times 10^{8}\ \text{CFU}/\mu\text{g}$$

### Plasmids as Cloning and Expression Vectors

A **vector** is a plasmid engineered to carry and propagate foreign DNA. Essential components are an origin of replication, a selectable marker, a cloning site, and (for expression) regulatory sequences.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 500" width="620" height="500" role="img">
<title>Cloning Vector Map (svg_diagram)</title>
<rect width="620" height="500" fill="#ffffff" />
<text x="310" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#222222">Cloning Vector Map (svg_diagram)</text>
<circle cx="300" cy="260" r="150" fill="none" stroke="#bdbdbd" stroke-width="4" />
<path d="M 350.3 118.7 A 150 150 0 0 1 433.5 191.7" fill="none" stroke="#90caf9" stroke-width="24" />
<path d="M 420.0 169.9 A 150 150 0 0 1 431.0 187.0" fill="none" stroke="#1565c0" stroke-width="30" />
<path d="M 434.6 326.2 A 150 150 0 0 1 261.2 404.9" fill="none" stroke="#ffcc80" stroke-width="24" />
<path d="M 207.9 378.4 A 150 150 0 0 1 232.4 126.1" fill="none" stroke="#ef9a9a" stroke-width="24" />
<text x="300" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">pUC19-type vector</text>
<text x="300" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">2,686 bp (high copy)</text>
<text x="300" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Schematic; positions approximate</text>
<text x="440" y="116" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1565c0">lacZ-alpha</text>
<text x="440" y="132" font-family="Arial, sans-serif" font-size="11" fill="#444444">blue-white screening</text>
<text x="458" y="176" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0d47a1">MCS</text>
<text x="458" y="191" font-family="Arial, sans-serif" font-size="11" fill="#444444">multiple cloning site</text>
<text x="392" y="440" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#e65100">pMB1-type ori</text>
<text x="392" y="456" font-family="Arial, sans-serif" font-size="11" fill="#444444">high-copy origin</text>
<text x="100" y="236" text-anchor="end" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#b71c1c">AmpR (bla)</text>
<text x="100" y="252" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">beta-lactamase</text>
<text x="310" y="490" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#666666">Arcs show approximate relative positions of key elements.</text>
</svg>

#### Vector Components

| Element | Role | Examples |
| --- | --- | --- |
| **Origin of replication** | Determines copy number, host range, and compatibility | pMB1/ColE1 (pBR322 ~15–20 copies; pUC several hundred), p15A (pACYC, ~10), pSC101 (~5), R6K γ (requires π protein from the *pir* gene), RK2 *oriV* (broad host range) |
| **Selectable marker** | Allows selection of plasmid-bearing cells | *bla* (ampicillin/carbenicillin), *nptII* (kanamycin/neomycin), *cat* (chloramphenicol), *tet* (tetracycline), *aadA* (spectinomycin/streptomycin) |
| **Multiple cloning site (MCS)** | Cluster of unique restriction sites inside a screening gene | pUC19 MCS in *lacZα* |
| **Screening marker** | Distinguishes recombinant from non-recombinant clones | *lacZα* complements the host's *lacZΔM15* to give blue colonies on X-gal/IPTG; inserts disrupt it to give white colonies |
| **Promoter and regulatory elements** | Drive expression | T7 (pET; needs T7 RNA polymerase, for example in DE3 lysogens), *lac*, *tac*, *trc*, *araBAD* (arabinose-inducible), tetracycline-inducible |
| **Tags and fusion partners** | Purification and solubility | His~6~, GST, MBP, SUMO |
| **Counter-selectable markers** | Allow loss of the plasmid or selection for allelic exchange | *sacB* (sucrose sensitivity), *ccdB* (kills standard hosts, Gateway/Golden Gate "ccdB cassette"), *pheS* mutants |

#### Vector Classes

| Class | Features |
| --- | --- |
| **Cloning vectors** | Small, high copy, with an MCS (pUC series, pBluescript) |
| **Expression vectors** | Inducible promoter, ribosome-binding site, tags (pET, pBAD, pGEX, pMAL) |
| **Shuttle vectors** | Replicate in two or more hosts (for example *E. coli* and yeast, *E. coli* and *Bacillus*, *E. coli* and mammalian cells), with two origins and markers |
| **Broad-host-range vectors** | Based on RSF1010, RK2, or pBBR1 for use in diverse Gram-negative bacteria |
| **Suicide (conditional) vectors** | Origin requires a host-supplied factor (for example R6K γ with π), so the plasmid cannot replicate in recipient hosts that lack it, which selects for chromosomal integration |
| **Binary vectors** | Used in *Agrobacterium* plant transformation; T-DNA borders on a small plasmid, *vir* genes on a helper Ti plasmid |
| **BAC (bacterial artificial chromosome)** | F plasmid-based, single-copy (inserts of ~100–300 kb); inducible high-copy variants (for example with RK2 *oriV* and TrfA induction) |
| **Fosmids** | F-based vectors with λ cos sites for ~40 kb inserts |
| **CRISPR/genome-editing plasmids** | Encode Cas nucleases, guide RNAs, and repair templates, frequently with temperature-sensitive (for example pSC101-ts) replicons for curing |
| **Eukaryotic expression and DNA vaccine plasmids** | Bacterial backbone for propagation plus a eukaryotic promoter (for example CMV) and polyadenylation signal |

#### Cloning Strategy Overview

1. Prepare vector and insert (restriction digest, PCR with overhangs, or synthesis).
2. Join them by ligation (T4 DNA ligase), homology-based assembly (Gibson, In-Fusion), Golden Gate (type IIS restriction enzymes), or recombination-based systems (Gateway).
3. Transform competent *E. coli*, select on antibiotic plates, and screen (blue-white, colony PCR, restriction digest).
4. Verify the construct by sequencing.

Antibiotic selection notes: ampicillin is degraded extracellularly by secreted β-lactamase, which can produce small "satellite" colonies around large colonies on prolonged incubation, so carbenicillin or fresh plates are sometimes preferred. Antibiotic-free maintenance strategies (complementation of an essential gene deletion, for example *infA* or *thyA*, or tRNA suppressors) are used in some industrial and clinical contexts.

### Clinical, Environmental, and Applied Relevance

- **Antimicrobial resistance (AMR):** Conjugative plasmids carrying carbapenemase and ESBL genes drive the spread of resistance among Enterobacterales and other pathogens. Surveillance increasingly relies on plasmid typing and long-read sequencing to track plasmid outbreaks in hospitals.
- **Virulence evolution:** Acquisition or loss of virulence plasmids changes pathogenic potential (for example *Shigella* pINV, *Yersinia* pYV).
- **Bioremediation:** Catabolic plasmids (TOL, NAH) allow degradation of toluene, naphthalene, and other pollutants; engineered strains and bioaugmentation applications use these.
- **Agriculture:** Ti plasmid-based vectors for plant genetic engineering; *Rhizobium* symbiotic plasmids for inoculants.
- **Biotechnology and medicine:** Recombinant protein and metabolite production, plasmid DNA vaccines, gene therapy vectors, and CRISPR delivery.
- **Anti-plasmid strategies:** Research approaches include CRISPR-Cas-based plasmid curing, conjugation inhibitors (for example certain fatty acids reported to inhibit conjugation in laboratory studies), and plasmid-targeting phages. Efficacy in clinical settings is still under investigation [Inference].
- **Biosafety:** Containment of engineered organisms, avoidance of clinically relevant resistance markers (for example carbapenem or broad-spectrum resistance genes) in vectors, and use of host strains with reduced ability to transfer or maintain plasmids follow institutional and regulatory guidance.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Plasmids are always small circular DNAs | Plasmids can be linear and can be megabases in size; the boundary with chromids and secondary chromosomes is blurred |
| Plasmids are only found in bacteria | They are also found in archaea and in eukaryotes (yeast 2 µm, fungal and plant organelle plasmids) |
| All plasmids are transferable | Only conjugative plasmids carry a complete transfer system; many are mobilizable or non-transferable |
| Plasmids always benefit their hosts | They usually impose a cost and are maintained by selection, transfer, and stability systems |
| High copy number plasmids need no stability systems | Many multicopy plasmids still require multimer resolution, and loss can occur if selection is removed or plasmid-free cells grow faster |
| Plasmid incompatibility means plasmids cannot be in the same cell | Incompatible plasmids can coexist transiently or under selection for both markers; incompatibility refers to long-term stable maintenance without selection |
| Supercoiled plasmid DNA runs slowest on a gel | Supercoiled DNA is compact and usually runs fastest, with nicked open circles slowest (under standard conditions) |
| Antibiotic resistance is caused by antibiotic exposure inducing plasmids | Antibiotics select for cells that already carry resistance genes; they do not direct the genetic changes that create them |

### Conclusion

Plasmids are autonomous replicons that serve simultaneously as selfish genetic elements, adaptive gene carriers, and engineered tools. Their persistence rests on replication-control systems (antisense RNAs and iterons), stability modules (multimer resolution, ParABS-type partitioning, toxin–antitoxin addiction), and, for conjugative plasmids, on efficient horizontal transfer through relaxases and T4SS machinery. Their modular structure, which combines backbone modules with accessory regions assembled through IS elements, transposons, and integrons, drives rapid evolution and the dissemination of traits such as antibiotic resistance and virulence. The same properties (defined origins, selectable markers, controllable copy number) make plasmids the foundation of modern molecular cloning and biotechnology. Quantitative parameters such as copy number, transfer frequency, and fitness cost are context dependent and must be measured for each plasmid–host pair.

**Related Topics**

- Horizontal gene transfer: conjugation, transformation, and transduction
- Transposons, insertion sequences, and integrons
- Type IV secretion systems and bacterial secretion
- Bacterial chromosome replication and the DnaA initiation cycle
- Toxin–antitoxin systems and bacterial persistence
- Antibiotic resistance mechanisms and surveillance of resistance genes
- Restriction–modification systems and CRISPR-Cas defense against mobile elements
- Bacteriophage biology, phage-plasmids, and transduction
- Recombinant DNA technology, cloning strategies, and synthetic biology
- Genome assembly of plasmids and long-read sequencing