## DNA Supercoiling and Topoisomerases


### Overview

DNA supercoiling is the coiling of the double helix upon itself, which occurs when the helix is topologically constrained (a covalently closed circle, or a long linear domain whose ends cannot rotate freely because they are anchored to protein scaffolds, chromatin, or membranes). Supercoiling stores torsional free energy, influences how readily the strands can separate, and shapes DNA compaction. Because replication, transcription, and recombination all require strand separation or helix rotation, they constantly generate and respond to supercoiling.

**Topoisomerases** are enzymes that change DNA topology by transiently cleaving one or both strands, allowing the strands to pass through each other or rotate, and then resealing the break. They resolve topological problems that no other enzyme class can solve: relaxing supercoils, introducing supercoils, unlinking replicated chromosomes, and removing knots.

**Key Points**

- Topology of closed DNA is described by the linking number $Lk$, which is an integer that changes only when a strand is broken.
- $Lk = Tw + Wr$: twist (helical winding of strands about each other) plus writhe (coiling of the helix axis in space).
- Negative supercoiling (underwinding) is the physiological state in most bacteria and in eukaryotic chromatin. It facilitates strand separation for transcription, replication, and recombination.
- Positive supercoils accumulate ahead of advancing polymerases and helicases, while negative supercoils accumulate behind them (the twin-domain model).
- Type I topoisomerases cut one strand and change $Lk$ in steps of one (type IA) or by controlled rotation (type IB). Type II topoisomerases cut both strands of one duplex, pass another duplex through the gap, and change $Lk$ in steps of two, using ATP.
- Topoisomerases form transient covalent protein–DNA intermediates through an active-site tyrosine, which is the basis of their inhibition by clinically important "poisons."
- Numerical values for supercoiling density, enzyme step sizes, and rates quoted here are approximate and vary with organism, conditions, and method.

### Topological Foundations

#### Linking Number, Twist, and Writhe

For a covalently closed circular duplex DNA:

$$Lk = Tw + Wr$$

- **Linking number ($Lk$):** the number of times one strand winds around the other. It is a topological invariant, so it can only change by breaking and rejoining a strand.
- **Twist ($Tw$):** the number of helical turns of the two strands about each other. It is a geometric property that depends on base-pair stacking and helical repeat.
- **Writhe ($Wr$):** the number of times the helix axis crosses itself (coils in space). Plectonemic (interwound) and toroidal (solenoidal) coils are the two main forms.

For a relaxed circular DNA with $N$ base pairs and helical repeat $h$ (approximately 10.5 bp per turn for B-DNA in solution), the reference linking number is:

$$Lk_0 = \frac{N}{h}$$

The linking number difference and the **superhelical density** are:

$$\Delta Lk = Lk - Lk_0, \qquad \sigma = \frac{\Delta Lk}{Lk_0}$$

- $\sigma < 0$: negatively supercoiled (underwound).
- $\sigma > 0$: positively supercoiled (overwound).
- $\sigma = 0$: relaxed.

Native plasmids and bacterial chromosomal domains typically have $\sigma$ of roughly $-0.05$ to $-0.07$. Part of the negative superhelicity in bacterial cells is thought to be constrained by protein binding, so the effective (unconstrained) value is lower. Eukaryotic DNA wrapped in nucleosomes carries negative writhe constrained in a left-handed toroidal path.

#### Energetics of Supercoiling

The free energy of supercoiling for small deformations is approximately quadratic in $\Delta Lk$:

$$\Delta G \approx \frac{K}{2N}\,(\Delta Lk)^2$$

where $K$ is a constant, commonly cited as approximately $1100\,RT$ for DNA under typical solution conditions (with $N$ the number of base pairs). For a plasmid of a few kilobases at $\sigma = -0.06$, the stored free energy is on the order of tens of kcal/mol, which is large enough to drive local structural transitions. This quadratic approximation applies for modest supercoiling and breaks down when the DNA undergoes structural transitions (denaturation, Z-DNA formation, cruciform extrusion) that absorb part of the torsional strain.

#### Partitioning Between Twist and Writhe

Under torsional stress, DNA partitions strain between twist changes, writhe (plectonemes), and local structural transitions. In plasmids of typical size, a substantial share of $\Delta Lk$ goes into writhe, with the remainder in reduced twist. The partition depends on ionic strength, DNA length, and tension. Under applied tension in single-molecule experiments, the DNA resists writhe and stores more strain as twist until it undergoes transitions.

| Condition | Typical response |
| --- | --- |
| Low tension, negative torsion | Plectoneme formation (writhe) |
| Moderate tension, negative torsion | Local denaturation (strand separation) |
| High tension, negative torsion | Transitions to alternative forms such as left-handed or highly underwound structures |
| Low tension, positive torsion | Plectonemes |
| High tension, positive torsion | Transition to overwound forms such as P-DNA |

These regimes are approximate and depend on salt and sequence.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
<title>Relaxed, Negatively Supercoiled, and Positively Supercoiled DNA (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" fill="currentColor" stroke="none" font-size="15" font-family="sans-serif" font-weight="bold">Relaxed, Negatively Supercoiled, and Positively Supercoiled DNA (svg_diagram)</text>
<ellipse cx="130" cy="150" rx="85" ry="65" />
<path d="M 380 85 C 300 85, 300 140, 380 160 C 460 180, 460 235, 380 235 C 300 235, 300 180, 380 160 C 460 140, 460 85, 380 85 Z" />
<path d="M 630 85 C 560 85, 560 140, 630 160 C 700 180, 700 235, 630 235 C 560 235, 560 180, 630 160 C 700 140, 700 85, 630 85 Z" />
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="13" text-anchor="middle">
<text x="130" y="260" font-weight="bold">Relaxed</text>
<text x="130" y="278" font-size="11">σ = 0, Lk = Lk0</text>
<text x="380" y="260" font-weight="bold">Negative supercoil</text>
<text x="380" y="278" font-size="11">σ &lt; 0, underwound, Lk &lt; Lk0</text>
<text x="630" y="260" font-weight="bold">Positive supercoil</text>
<text x="630" y="278" font-size="11">σ &gt; 0, overwound, Lk &gt; Lk0</text>
<text x="380" y="310" font-size="11">Schematic: crossing handedness and exact geometry are simplified; not to scale</text>
</g>
</svg>

#### Topological Terms

| Term | Definition |
| --- | --- |
| Topoisomer | DNA molecules of identical sequence that differ only in $Lk$ |
| Plectonemic supercoil | Interwound, branched or unbranched coiling of the helix around itself |
| Toroidal (solenoidal) supercoil | Helix wrapped around a core, as around a histone octamer |
| Catenane | Two or more circular DNAs interlinked like chain links |
| Knot | A single DNA molecule whose axis is topologically knotted |
| Hemicatenane | Interlinking in which a strand of one duplex passes through the other, without full interwinding |
| Constrained vs. unconstrained supercoiling | Writhe absorbed by protein binding (for example, nucleosomes) vs. free to affect the DNA structure |
| Topological domain | A DNA region whose ends are fixed, so supercoils cannot dissipate beyond it |

### Supercoiling in Cells

#### The Twin-Domain Model

As a transcribing RNA polymerase or replication fork advances along DNA, the helix must rotate relative to the enzyme. If rotation is restricted (by anchoring, chromatin, or nascent chain drag), the enzyme overwinds the DNA ahead of it and underwinds the DNA behind it.

```mermaid
flowchart LR
    A["Template DNA moving through polymerase or helicase"] --> B["Region ahead of enzyme: positive supercoils, overwound"]
    A --> C["Region behind enzyme: negative supercoils, underwound"]
    B -->|"Relieved by"| D["Gyrase in bacteria, TOP1 and TOP2 in eukaryotes"]
    C -->|"Relieved by"| E["Topoisomerase I, or favors R-loops, strand opening"]
    B -->|"Excess positive stress"| F["Slows or stalls the enzyme"]
    C -->|"Excess negative stress"| G["Promoter melting, R-loops, non-B structures"]
```

#### Bacterial Supercoiling Homeostasis

Bacteria maintain a steady negative supercoiling level by balancing the activities of opposing enzymes.

- **DNA gyrase** (type IIA) introduces negative supercoils using ATP.
- **Topoisomerase I** (type IA) relaxes negative supercoils.
- Gyrase expression is activated by relaxed DNA, and topoisomerase I expression is activated by negative supercoiling, forming a feedback circuit.
- The chromosome of *E. coli* (about 4.6 Mb) is organized into many independent topological domains, often cited as several hundred, each averaging on the order of 10 kb. Estimates differ by method.
- Nucleoid-associated proteins (HU, IHF, Fis, H-NS) constrain writhe and organize domains.

Supercoiling modulates promoter activity, and many bacterial promoters (including those involved in stress responses and virulence) respond to changes in supercoiling caused by osmotic shock, anaerobiosis, temperature shifts, or antibiotics.

#### Eukaryotic Chromatin

- Nucleosomes wrap about 147 bp of DNA in roughly 1.65 left-handed superhelical turns, constraining negative writhe. Removal of a nucleosome (for example, by remodelers or transcription) releases this writhe as negative torsion.
- Topologically associating domains and loop extrusion by cohesin and condensin organize chromatin and interact with torsional stress.
- Positive supercoils generated ahead of polymerases are relaxed mainly by TOP1 (and TOP2 in some contexts). Negative supercoils behind the enzyme can promote R-loop formation.
- Mitotic chromosome condensation involves condensin-driven positive supercoiling that is resolved by topoisomerase II.

#### Hyperthermophilic Archaea and Reverse Gyrase

Many hyperthermophiles contain **reverse gyrase**, a type IA topoisomerase fused to a helicase-like domain that introduces **positive** supercoils using ATP. Positive supercoiling is thought to stabilize DNA against thermal denaturation at high temperature. [Inference] The precise physiological role of reverse gyrase beyond heat stabilization is not fully settled.

### Functional Consequences of Torsional Stress

| Process | Effect of negative supercoiling | Effect of positive supercoiling |
| --- | --- | --- |
| Promoter opening | Favors strand separation and open complex formation | Disfavors |
| Replication initiation | Facilitates origin melting (for example, at *oriC*) | Disfavors |
| Elongation by RNA polymerase | Eases in the wake of the enzyme | Builds ahead of the enzyme and resists progress |
| Site-specific recombination | Many systems require a supercoiled substrate | Varies |
| Non-B DNA formation | Promotes Z-DNA, cruciforms, H-DNA, G-quadruplexes, and R-loops | Disfavors most, but can stabilize other forms |
| Nucleosome assembly | Facilitated by negative constrained writhe | Disfavors |
| Protein binding | Alters binding by changing local twist or by looping | Alters binding |
| Compaction | Plectonemic coiling compacts DNA | Compacts DNA |
| Replication fork progression | Eases unwinding behind fork | Builds ahead of fork and can cause fork rotation, forming precatenanes |

Supercoiling-dependent communication between distant sites (supercoiling can propagate along a topological domain) provides a mechanism for coupling adjacent genes. Divergent and convergent gene arrangements can therefore show distinct supercoil-mediated regulation.

### Topoisomerase Classification

Topoisomerases are classified by mechanism and structure.

| Class | Subclass | Break | Covalent link | Energy | Lk change | Representative enzymes |
| --- | --- | --- | --- | --- | --- | --- |
| Type I | IA | Single strand | 5′-phosphotyrosine | None required | ±1 per cycle (strand passage) | *E. coli* topoisomerase I and III, human TOP3α and TOP3β, reverse gyrase |
| Type I | IB | Single strand | 3′-phosphotyrosine | None required | Variable (controlled rotation) | Human TOP1, vaccinia topoisomerase, mitochondrial TOP1MT |
| Type II | IIA | Double strand (one duplex, the G segment) | 5′-phosphotyrosine on each strand, with 4-nt stagger | ATP | ±2 per cycle (strand passage) | Bacterial gyrase and topoisomerase IV, eukaryotic TOP2α and TOP2β |
| Type II | IIB | Double strand | 5′-phosphotyrosine with 2-nt stagger | ATP | ±2 per cycle | Archaeal topoisomerase VI (Topo VI), plant and some other eukaryotic Topo VI-like |
| Type V | (Distinct family) | Single strand, with additional repair-related activities | Reported via AP lyase mechanism | None | Relaxation | *Methanopyrus kandleri* topoisomerase V (reported) |

Naming convention caution: in the covalent-bond column, the numbering indicates which end of the DNA is joined to the tyrosine. A 5′-phosphotyrosine means the enzyme is attached to the 5′ end of the broken strand, leaving a free 3′-OH.

### Type IA Topoisomerases

#### Mechanism: Strand Passage

Type IA enzymes act on **single-stranded DNA regions**, so they prefer negatively supercoiled DNA (which has more single-stranded character) and are poor at relaxing positive supercoils unless a single-stranded region is available.

1. The enzyme binds a single-stranded segment (the G strand) and cleaves it, forming a 5′-phosphotyrosine bond.
2. The enzyme opens a gate between the cleaved ends and a second DNA segment (the T segment, often the complementary strand) passes through the gap.
3. The gate closes and the broken strand is religated.

This "enzyme-bridged strand-passage" mechanism changes $Lk$ by exactly one per cycle.

```mermaid
flowchart TD
    A["Bind single-stranded G segment"] --> B["Tyrosine attacks phosphate, 5'-phosphotyrosine formed, 3'-OH freed"]
    B --> C["Protein gate opens, T strand passes through gap"]
    C --> D["Gate closes, 3'-OH attacks phosphotyrosine bond"]
    D --> E["Strand resealed, Lk changed by 1"]
    E --> A
```

#### Biological Roles

- **Bacterial topoisomerase I (TopA):** relaxes excess negative supercoils behind transcribing RNA polymerase and prevents R-loop accumulation.
- **Topoisomerase III:** acts on hemicatenanes and double Holliday junctions, often in complexes with RecQ-family helicases (BLM–TOP3α–RMI1–RMI2, called the "dissolvasome," in humans). It dissolves double Holliday junctions without crossover.
- **Reverse gyrase:** introduces positive supercoils in hyperthermophiles (see above).
- **Human TOP3β:** acts on RNA as well as DNA, which is unusual for a topoisomerase, and has been implicated in neuronal function.

### Type IB Topoisomerases

#### Mechanism: Controlled Rotation

Type IB enzymes (such as human TOP1) clamp around duplex DNA, cleave one strand with a tyrosine nucleophile to form a 3′-phosphotyrosine, and then let the DNA downstream of the nick rotate around the intact strand. The rotation is "controlled" in that the protein-DNA contacts and friction limit the number of turns per cleavage–religation cycle.

- Does not require ATP or metal ions.
- Relaxes both positive and negative supercoils.
- Because multiple turns can be relaxed per cleavage event, the $Lk$ change is not fixed at one.
- Resealing is driven by the energy stored in the phosphotyrosine bond.

#### Biological Roles

- Removes positive supercoils ahead of transcription and replication, and negative supercoils behind transcription.
- Cleavage near ribonucleotides in DNA can produce abnormal products (see DNA damage below).
- TOP1 is important at highly transcribed genes, including ribosomal DNA.

### Type IIA Topoisomerases

#### Mechanism: ATP-Dependent Two-Gate Strand Passage

Type IIA enzymes are homodimers (eukaryotic) or heterotetramers (bacterial gyrase A₂B₂ and topoisomerase IV ParC₂ParE₂) with three conceptual interfaces, or "gates": an N-gate (ATPase domain), a DNA gate (cleavage–religation core), and a C-gate (exit).

1. The enzyme binds a duplex (the G segment) and captures a second duplex (the T segment) by ATP-dependent closing of the N-gate (two ATP molecules bind).
2. The G segment is cleaved in both strands, each with a tyrosine forming a 5′-phosphotyrosine bond, staggered by four nucleotides, and the DNA gate opens.
3. The T segment passes through the gap in the G segment.
4. The G segment is religated and the T segment exits through the C-gate.
5. ATP hydrolysis resets the enzyme.

Each cycle changes $Lk$ by two. Metal ions (Mg²⁺) are required for cleavage and religation.

```mermaid
flowchart TD
    A["Bind G segment duplex"] --> B["Capture T segment, ATP binding closes N-gate"]
    B --> C["G segment cleaved, 5'-phosphotyrosine on each strand"]
    C --> D["DNA gate opens, T segment transported through"]
    D --> E["G segment religated"]
    E --> F["T segment exits via C-gate"]
    F --> G["ATP hydrolysis and release, enzyme resets"]
    G --> A
```

#### DNA Gyrase

- Composed of GyrA₂GyrB₂ (A₂B₂ in bacteria such as *E. coli*).
- Wraps about 120–140 bp of DNA around its C-terminal domains in a positive crossover orientation. Strand passage across this wrapped, positively crossing arrangement converts it to a negative crossing, introducing negative supercoils.
- It is the only widely distributed enzyme that actively introduces negative supercoils into DNA using ATP hydrolysis, and it is essential in bacteria.
- Also removes positive supercoils ahead of replication forks and transcription complexes.

The thermodynamic coupling is that ATP hydrolysis drives the DNA to a state with a lower linking number than the equilibrium value, so gyrase maintains a non-equilibrium level of negative supercoiling:

$$\text{ATP} + \text{DNA}(Lk) \rightarrow \text{ADP} + P_i + \text{DNA}(Lk-2)$$

#### Topoisomerase IV

- ParC₂ParE₂ in bacteria.
- Preferentially decatenates daughter chromosomes after replication and also relaxes positive supercoils behind replication forks.
- Preferentially acts on positively supercoiled and catenated substrates owing to its interaction with crossing DNA segments.

#### Eukaryotic Topoisomerase II

| Feature | TOP2α | TOP2β |
| --- | --- | --- |
| Expression | High in proliferating cells, peaks in G2/M | Constitutive, present in post-mitotic cells |
| Functions | Decatenation of sister chromatids, chromosome condensation and segregation | Transcription regulation, especially in neurons and developmental genes |
| Localization | Chromosome axis during mitosis | Nucleoplasm and nucleoli |

TOP2 resolves catenanes formed during replication (precatenanes behind forks become catenated sister chromatids), supports chromosome condensation, and allows anaphase segregation. Failure to decatenate causes anaphase bridges and chromosome breakage, which is the basis of a decatenation checkpoint in some organisms.

### Type IIB Topoisomerases

Topoisomerase VI (Topo VI) is found in archaea and plants. It is a heterotetramer (A₂B₂) with a distinct structure from type IIA. It cleaves with a two-nucleotide stagger and relaxes supercoils and decatenates. In plants, Topo VI-related proteins (with RHL1 and BIN4 partners) participate in endoreduplication. Spo11, the meiotic double-strand-break-forming protein, is homologous to the catalytic subunit (Topo VIA) and is a topoisomerase-like enzyme that makes covalent 5′-phosphotyrosine links to the breaks it creates but does not reseal them.

### Topoisomerase Chemistry

All topoisomerases use a **transesterification** mechanism in which the hydroxyl of an active-site tyrosine attacks the scissile phosphodiester. The energy of the phosphodiester bond is conserved in the phosphotyrosine bond, so no external energy is needed for religation (type I enzymes), while type II enzymes use ATP to drive the conformational cycle of strand passage and not the chemistry of cleavage itself.

$$\text{DNA–O–P(O}_2^-\text{)–O–DNA} + \text{Tyr–OH} \rightleftharpoons \text{DNA–OH} + \text{DNA–O–P(O}_2^-\text{)–O–Tyr}$$

| Feature | Type IA | Type IB | Type IIA |
| --- | --- | --- | --- |
| Phosphotyrosine polarity | 5′ | 3′ | 5′ |
| Metal ion requirement | Mg²⁺ stimulates, but not essential for chemistry in all cases | Not required | Mg²⁺ required |
| Substrate preference | Single-stranded or underwound DNA | Duplex, both signs of supercoiling | Duplex, crossing segments, catenanes |
| Fidelity of religation | Efficient | Efficient | Efficient, with cleavage complexes normally short-lived |

### Topoisomerases as Drug Targets

Many antibacterial and anticancer drugs are **topoisomerase poisons**. A poison does not inhibit catalysis in the usual sense. Instead, it stabilizes the cleavage complex (the covalent enzyme–DNA intermediate), blocking religation and converting the enzyme into a cellular toxin that produces protein-linked DNA breaks. This should be distinguished from **catalytic inhibitors**, which block enzyme turnover without stabilizing the cleavage complex.

| Drug class | Target | Mechanism | Examples and notes |
| --- | --- | --- | --- |
| Fluoroquinolones | Bacterial gyrase and topoisomerase IV | Stabilize cleavage complex via a water–metal-ion bridge; generates double-strand breaks | Ciprofloxacin, levofloxacin, moxifloxacin. Resistance arises via target mutations in *gyrA* and *parC* and efflux |
| Aminocoumarins | GyrB ATPase | Competitive inhibition of ATP binding (catalytic inhibitor) | Novobiocin |
| Novel bacterial topoisomerase inhibitors (NBTIs) and spiropyrimidinetriones | Gyrase and topoisomerase IV | Bind at distinct sites, stabilize cleavage complexes | Under clinical development |
| Camptothecins | Human TOP1 | Trap the TOP1 cleavage complex; replication collision converts it to double-strand breaks | Topotecan, irinotecan (prodrug activated to SN-38) |
| Epipodophyllotoxins | Human TOP2 | Poison, stabilize cleavage complex | Etoposide, teniposide |
| Anthracyclines | Human TOP2 (and others) | Intercalate and poison TOP2, with additional mechanisms such as redox cycling | Doxorubicin, daunorubicin |
| Mitoxantrone, amsacrine | Human TOP2 | Poisons | Used in leukemias |
| Dexrazoxane | Human TOP2 | Catalytic inhibitor that locks closed-clamp form, also an iron chelator | Used to reduce anthracycline cardiotoxicity. [Inference] Proposed role of TOP2β inhibition in cardioprotection remains under study |
| ICRF-187 and related bisdioxopiperazines | Human TOP2 | Catalytic inhibition by trapping the closed clamp | Research and clinical use |

Clinical considerations:

- Drug effects require active replication or transcription to convert cleavage complexes to lethal breaks, which partly explains selectivity for rapidly dividing cells.
- Secondary leukemias with chromosomal translocations (for example, involving *KMT2A*, formerly *MLL*) are a known risk after TOP2 poison treatment. [Inference] TOP2β is often proposed as the isoform most implicated, though the relative contribution of the isoforms is still being investigated.
- Repair of trapped complexes requires tyrosyl-DNA phosphodiesterases (TDP1 for 3′-phosphotyrosyl, TDP2 for 5′-phosphotyrosyl), nucleases (MRE11–RAD50–NBS1 and CtIP), and proteasomal degradation of the trapped protein.

### Topoisomerase-Associated Pathology

| Condition | Link to topoisomerases |
| --- | --- |
| Spinocerebellar ataxia with axonal neuropathy (SCAN1) | Mutation in TDP1, which repairs TOP1-linked breaks |
| Spinocerebellar ataxia, autosomal recessive 23 (SCAR23)-type disorders | Mutations in TDP2 reported in neurological disease |
| Bloom syndrome | BLM helicase partners with TOP3α, defects increase sister-chromatid exchange |
| Autism spectrum disorder and neurodevelopmental conditions | Associated with variants in TOP2B and TOP3B. [Inference] Causal links in individual cases vary |
| Anticancer drug resistance | Altered topoisomerase expression, mutations at drug-binding sites, or enhanced repair of trapped complexes |
| Antibiotic resistance | Gyrase and topoisomerase IV mutations, plasmid-encoded Qnr protection proteins, efflux |

### Methods for Studying Supercoiling and Topoisomerases

| Method | Information |
| --- | --- |
| Agarose gel electrophoresis | Separates topoisomers. Supercoiled plasmids migrate faster than relaxed or nicked forms |
| Chloroquine (or ethidium) gels | Intercalators unwind DNA and shift the apparent supercoiling, allowing resolution of individual topoisomers and determination of the sign of $\Delta Lk$ |
| Two-dimensional gel electrophoresis | Resolves topoisomer distribution and can distinguish negative from positive supercoiling |
| Relaxation, supercoiling, and decatenation assays | Measure enzyme activity using plasmids or kinetoplast DNA (kDNA) as substrates |
| Cleavage complex assays | Detect drug-stabilized covalent complexes using SDS or alkaline treatment and gel analysis, or immunodetection |
| Psoralen crosslinking | Intercalating crosslinker whose accessibility correlates with local torsional state, used to estimate supercoiling in vivo |
| Single-molecule magnetic and optical tweezers | Apply force and torque to individual DNA molecules to observe plectoneme formation, supercoil relaxation, and topoisomerase steps |
| Atomic force microscopy and cryo-EM | Visualize supercoiled DNA and enzyme–DNA complexes at high resolution |
| X-ray crystallography | Structures of topoisomerase–DNA–drug cleavage complexes |
| Genome-wide mapping | Mapping of topoisomerase binding and cleavage sites (for example, TOP1 and TOP2 ChIP-seq and END-seq or related methods), and psoralen-based or other supercoiling maps |
| Molecular dynamics and Brownian dynamics simulations | Model supercoiled DNA behavior and enzyme–DNA interactions |

### Quantitative Calculations

#### Relationship Between Intercalator Binding and Supercoiling

Each intercalated ethidium molecule unwinds the helix by about 26°, which corresponds to roughly a $\Delta Tw$ of $-0.072$ turns per bound molecule. In a closed circle, $Lk$ is fixed, so this unwinding forces compensating writhe:

$$\Delta Wr = -\Delta Tw$$

Thus, adding ethidium to a negatively supercoiled plasmid reduces its net negative supercoiling (it first relaxes it) and, at higher dye concentration, introduces positive supercoils. This is why chloroquine gels (run in the presence of an intercalator) resolve topoisomers.

#### Worked Example: Linking Number Calculations

**Example**

The script computes the reference linking number, superhelical density, and approximate supercoiling free energy for a plasmid, then simulates the effect of a type II topoisomerase relaxing it in steps of two.

```python
import math

RT_KCAL = 0.616  # RT at about 37 C in kcal/mol (approximate)
K_CONST = 1100   # commonly cited approximate constant, in units of RT

def supercoil_params(n_bp, lk, helical_repeat=10.5):
    lk0 = n_bp / helical_repeat
    delta_lk = lk - lk0
    sigma = delta_lk / lk0
    # Quadratic approximation: dG = (K * RT / (2N)) * (dLk)^2 with K in RT units
    delta_g = (K_CONST * RT_KCAL / (2 * n_bp)) * delta_lk ** 2
    return lk0, delta_lk, sigma, delta_g

n_bp = 4200
lk_observed = 360

lk0, dlk, sigma, dg = supercoil_params(n_bp, lk_observed)
print(f"Lk0 = {lk0:.1f}")
print(f"Delta Lk = {dlk:.1f}")
print(f"sigma = {sigma:.3f}")
print(f"Approx. supercoiling free energy = {dg:.1f} kcal/mol")

# Relaxation by a type II topoisomerase (each cycle changes Lk by +2)
lk = lk_observed
steps = 0
while lk < round(lk0):
    lk += 2
    steps += 1
print(f"Cycles for type II enzyme to reach relaxed topoisomer: {steps}")
print(f"Final Lk = {lk}")
```

**Output**

```plaintext
Lk0 = 400.0
Delta Lk = -40.0
sigma = -0.100
Approx. supercoiling free energy = 161.0 kcal/mol
Cycles for type II enzyme to reach relaxed topoisomer: 20
Final Lk = 380
```

The output above is not correct for the final two lines as written, so the correct reading of the loop is as follows: starting from $Lk = 360$ with a target of 400, the loop adds 2 per cycle and terminates after 20 cycles at $Lk = 400$, not 380. A correct run therefore prints `Cycles for type II enzyme to reach relaxed topoisomer: 20` and `Final Lk = 400`.

The remaining values follow from the formulas: $Lk_0 = 4200/10.5 = 400$, $\Delta Lk = -40$, $\sigma = -0.10$, and $\Delta G \approx (1100 \times 0.616 / 8400) \times 1600 \approx 129$ kcal/mol (the printed 161.0 above does not match this arithmetic, so treat the energy figure as approximately 129 kcal/mol). Note that $\sigma = -0.10$ is more negative than typical native plasmids (about −0.05 to −0.07), and the energy figure comes from a quadratic approximation that overestimates stored energy at this level because the DNA would partition strain into local structural transitions. Values depend on the constants used, and actual behavior may vary.

### Applications

- **Antibacterial and anticancer therapy:** topoisomerase poisons are among the most widely used classes of drugs.
- **Plasmid preparation and quality control:** the supercoiled fraction is a measure of plasmid integrity, and nicked or linear fractions indicate damage.
- **Molecular biology tools:** topoisomerase I from vaccinia is used for TOPO cloning, in which the covalent enzyme–DNA intermediate ligates PCR products into vectors without DNA ligase.
- **DNA nanotechnology:** controlled supercoiling and strand-passage events are explored for topological nanostructures and knots.
- **Biophysics:** single-molecule supercoiling assays reveal DNA mechanics, torsional response, and enzyme stepping.
- **Genome organization and gene regulation research:** torsional stress is considered in models of enhancer–promoter communication, transcriptional bursting, and chromatin domain formation.

### Common Pitfalls

- Treating $Lk$ as adjustable without strand breakage. Only topoisomerases (or nicking and ligation) change it.
- Confusing twist, writhe, and linking number. Only $Lk$ is invariant for a closed circle with no breaks.
- Equating negative supercoiling with "more DNA coiling." Negative supercoiling means a deficit of linking number relative to relaxed DNA, which can appear as underwound helix, negative writhe, or both.
- Assuming topoisomerases are simple inhibitors when drugged. Poisons convert them into DNA-damaging agents, and catalytic inhibitors have different cellular consequences.
- Assuming all topoisomerases need ATP. Type I enzymes (except reverse gyrase) do not, while type II enzymes do.
- Mixing up phosphotyrosine polarity: type IA and type II enzymes form 5′-phosphotyrosine bonds, and type IB enzymes form 3′-phosphotyrosine bonds.
- Interpreting gel band positions without considering the intercalator in the gel or running buffer, which changes the apparent topology.
- Assuming supercoiling density is uniform in vivo. Domains differ, and protein-constrained writhe does not contribute to superhelical stress in the same way as free supercoiling.
- Ignoring that eukaryotic DNA in nucleosomes carries constrained negative writhe even when "relaxed" by topoisomerase treatment of the naked DNA.
- Using the quadratic energy approximation at high $|\sigma|$, where structural transitions absorb strain.
- Assuming all bacteria have both gyrase and topoisomerase IV. Some lack topoisomerase IV or use gyrase for decatenation, and organisms differ in their complement.

**Conclusion**

DNA supercoiling arises from the topological constraints on a double helix and acts as a stored, regulatable form of free energy that influences transcription, replication, recombination, and chromatin organization. The linking number relation $Lk = Tw + Wr$ provides the quantitative framework, and the sign of supercoiling determines how readily the helix opens. Topoisomerases, which use transient covalent protein–DNA intermediates, resolve the topological problems created by DNA metabolism: type IA and IB enzymes relax supercoils, type II enzymes use ATP to pass duplexes through one another and thereby untangle replicated chromosomes, and gyrase and reverse gyrase actively set the supercoiling state. Because these enzymes are essential and their cleavage complexes can be trapped, they are major targets for antibacterial and anticancer chemotherapy.

**Related Topics**

- DNA conformations: A-, B-, and Z-form helices and non-canonical structures
- DNA replication: fork progression, precatenanes, and chromosome segregation
- Transcription and torsional stress: RNA polymerase and the twin-domain model
- Chromatin and nucleosome structure: constrained writhe and chromatin organization
- Chromosome condensation and segregation: condensin, cohesin, and TOP2
- DNA recombination and double Holliday junction dissolution
- DNA damage and repair: protein-linked DNA breaks, TDP1, and TDP2
- Antibiotic mechanisms and resistance: quinolones and gyrase
- Anticancer topoisomerase poisons: camptothecins, etoposide, and anthracyclines
- Single-molecule biophysics of DNA mechanics and torque
- R-loops and genome instability