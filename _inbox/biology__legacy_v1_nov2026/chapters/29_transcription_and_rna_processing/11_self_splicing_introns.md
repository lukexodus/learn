## Self Splicing Introns


### Overview

**Self-splicing introns** are intervening sequences that catalyze their own excision from an RNA precursor and the ligation of the flanking exons, with no requirement for a protein enzyme for the chemistry itself. They are **ribozymes**: RNA molecules whose folded three-dimensional structure forms an active site. Two major classes are known, **group I introns** and **group II introns**. Both are found in bacteria, bacteriophages, and the organelle genomes (mitochondria and chloroplasts) of eukaryotes, and group I introns also occur in some nuclear rRNA genes of protists and fungi.

The discovery of self-splicing overturned the assumption that all biological catalysts are proteins. Thomas Cech's group demonstrated self-splicing of the *Tetrahymena thermophila* nuclear large-subunit rRNA intron in 1982. Sidney Altman's group independently showed that the RNA component of bacterial RNase P is catalytic. Cech and Altman shared the 1989 Nobel Prize in Chemistry.

**Key Points**

- Self-splicing proceeds by **transesterification** (not hydrolysis), conserving the number of phosphodiester bonds, so the reaction is close to energetically neutral and requires no ATP.
- **Group I introns** initiate splicing with an exogenous guanosine nucleotide (or nucleoside) and release a **linear** intron.
- **Group II introns** initiate splicing with an internal branch-point adenosine 2′-OH and release a **lariat** intron.
- Both classes depend on divalent metal ions (Mg²⁺), and in vitro self-splicing typically requires specific ionic conditions that may differ from cellular conditions.
- In cells, many self-splicing introns are assisted by **protein cofactors** (maturases, RNA chaperones, DEAD-box helicases), so "self-splicing" describes catalytic capacity in vitro, not necessarily unaided activity in vivo.
- Group II introns are widely proposed to be evolutionary ancestors of spliceosomal introns and the spliceosome's snRNAs [Inference, supported by mechanistic and structural parallels].

### Classification of Introns by Splicing Mechanism

| Class | Catalyst | Initiating nucleophile | Intron product | Typical occurrence |
| --- | --- | --- | --- | --- |
| Group I | Intron RNA (ribozyme) | Exogenous guanosine 3′-OH (GTP, GDP, GMP or G) | Linear | Bacteria, phage (e.g., T4), fungal and plant mitochondria, chloroplasts, nuclear rDNA of some protists |
| Group II | Intron RNA (ribozyme), often with an intron-encoded protein | Internal branch-point adenosine 2′-OH | Lariat | Bacteria, archaea (rare), mitochondria and chloroplasts of fungi, plants and algae |
| Group III | Related to group II, smaller and structurally reduced | Branch-point adenosine | Lariat | Chloroplasts of *Euglena* (a few examples) |
| Twintrons | Group II or III introns nested within each other | Branch-point adenosine | Lariat | *Euglena* chloroplasts |
| Spliceosomal | snRNA-protein machine | Branch-point adenosine 2′-OH | Lariat | Nuclear pre-mRNA of eukaryotes (not self-splicing) |
| tRNA introns | Protein enzymes | Not transesterification | Linear | Eukaryotic and archaeal pre-tRNA (not self-splicing) |

### Group I Introns

#### Secondary Structure

Group I introns fold into a conserved secondary structure of paired helical elements, conventionally labeled **P1 through P10**, connected by joining segments (J).

- **P1:** Formed by pairing between the intron's **internal guide sequence (IGS)** and the 3′ end of the 5′ exon. It defines the **5′ splice site**, and the last nucleotide of the 5′ exon is a uridine that forms a **G·U wobble pair** at the splice site. This G·U pair is a conserved, functionally important feature.
- **P2–P9:** Elements that assemble into two stacked helical domains: the **P4–P6 domain** (the scaffold domain) and the **P3–P9 domain** (the catalytic core domain, including the guanosine-binding site).
- **P7:** Contains the **G-binding site**, a G·C base pair in which the incoming guanosine is bound via a base triple.
- **P9.0 and P10:** Help position the 3′ splice site. The terminal nucleotide of the intron is a conserved **ωG** (omega guanosine, G414 in *Tetrahymena*), which occupies the G-binding site during the second step.
- **P4–P6 tertiary contacts:** A GAAA tetraloop in P5b docks into a receptor in P6a, and a tetraloop-receptor motif and A-rich bulge provide key long-range stabilizing interactions.

Group I introns are subdivided by structure and sequence into subgroups IA, IB, IC1–IC3, ID and IE.

#### Two-Step Splicing Mechanism

1. **Step 1 (5′ splice-site cleavage):** The 3′-OH of an exogenous guanosine, bound at the G-binding site in P7, attacks the phosphodiester bond at the 5′ splice site (the junction between the 5′ exon's final uridine and the first intron nucleotide). The result is a free 5′ exon with a 3′-OH and an intron whose 5′ end now carries the added guanosine (via a normal 3′–5′ phosphodiester bond).
2. **Exchange of the binding site occupant:** The exogenous guanosine leaves the G-binding site, and the terminal ωG of the intron takes its place. The 5′ exon remains held in place by the P1 helix (and the P9.0 and P10 pairings).
3. **Step 2 (exon ligation):** The 3′-OH of the 5′ exon attacks the phosphodiester bond at the 3′ splice site (between ωG and the first nucleotide of the 3′ exon). This ligates the exons and releases the **linear intron**, which now carries the extra guanosine at its 5′ end.

Splicing proceeds through a **two-metal-ion mechanism**: Mg²⁺ ions stabilize the transition state, activate the nucleophile and stabilize the leaving group. The exact number and roles of metal ions have been refined by crystallographic structures of group I introns in pre- and post-catalytic states, and some details remain under investigation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 480" width="780" height="480" font-family="sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Group I Intron Splicing Pathway (svg_diagram)</text>

<text x="30" y="62" fill="currentColor" font-weight="bold">Precursor</text>

<rect x="30" y="72" width="150" height="34" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<text x="105" y="94" text-anchor="middle" fill="#000">5′ Exon ...U</text>

<rect x="180" y="72" width="330" height="34" fill="`#eeeeee`" stroke="#555" stroke-width="2" />

<text x="345" y="94" text-anchor="middle" fill="#000">Group I intron (ends in ωG)</text>

<rect x="510" y="72" width="150" height="34" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<text x="585" y="94" text-anchor="middle" fill="#000">3′ Exon</text>

<text x="180" y="128" text-anchor="middle" fill="currentColor">5′SS</text>

<text x="510" y="128" text-anchor="middle" fill="currentColor">3′SS</text>

<circle cx="90" cy="172" r="14" fill="#c8f0c8" stroke="#2e7d32" stroke-width="2" />
<text x="90" y="177" text-anchor="middle" fill="#000">G</text>
<text x="120" y="177" fill="currentColor">Exogenous guanosine (3′-OH) binds the G-site</text>
<path d="M95,160 C120,135 160,125 178,114" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrG1)" />
<text x="260" y="160" fill="currentColor">attacks 5′SS phosphate</text>
<line x1="390" y1="195" x2="390" y2="230" stroke="currentColor" stroke-width="2" marker-end="url(#arrG1)" />
<text x="405" y="217" fill="currentColor">Step 1</text>

<text x="30" y="250" fill="currentColor" font-weight="bold">Intermediates</text>

<rect x="30" y="260" width="150" height="34" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<text x="105" y="282" text-anchor="middle" fill="#000">5′ Exon (free 3′-OH)</text>

<circle cx="215" cy="277" r="14" fill="`#c8f0c8`" stroke="`#2e7d32`" stroke-width="2" />

<text x="215" y="282" text-anchor="middle" fill="#000">G</text>

<rect x="232" y="260" width="278" height="34" fill="`#eeeeee`" stroke="#555" stroke-width="2" />

<text x="371" y="282" text-anchor="middle" fill="#000">Intron (G added at 5′ end)...ωG</text>

<rect x="510" y="260" width="150" height="34" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<text x="585" y="282" text-anchor="middle" fill="#000">3′ Exon</text>

<path d="M105,258 C150,215 480,215 508,256" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrG1)" />

<text x="300" y="224" text-anchor="middle" fill="currentColor">5′ exon 3′-OH attacks 3′SS phosphate (after ωG swaps into G-site)</text>

<line x1="390" y1="310" x2="390" y2="345" stroke="currentColor" stroke-width="2" marker-end="url(#arrG1)" />
<text x="405" y="332" fill="currentColor">Step 2</text>

<text x="30" y="368" fill="currentColor" font-weight="bold">Products</text>

<rect x="30" y="378" width="150" height="34" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<text x="105" y="400" text-anchor="middle" fill="#000">Exon 1</text>

<rect x="180" y="378" width="150" height="34" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<text x="255" y="400" text-anchor="middle" fill="#000">Exon 2</text>

<text x="180" y="436" text-anchor="middle" fill="currentColor">Ligated exons</text>

<circle cx="430" cy="395" r="14" fill="`#c8f0c8`" stroke="`#2e7d32`" stroke-width="2" />

<text x="430" y="400" text-anchor="middle" fill="#000">G</text>

<rect x="447" y="378" width="230" height="34" fill="`#eeeeee`" stroke="#555" stroke-width="2" />

<text x="562" y="400" text-anchor="middle" fill="#000">Linear intron (G-extended)</text>

<text x="562" y="436" text-anchor="middle" fill="currentColor">Released linear intron</text>

</svg>

#### Reactions of the Excised Group I Intron

After release, the linear intron can undergo further reactions in vitro, which illustrate its catalytic properties.

- **Intron circularization:** In *Tetrahymena*, the 3′ terminal ωG attacks a phosphodiester bond near the intron's 5′ end (after the first 15 nt are released, forming L-19 IVS and a circular form), resulting in a circular intron and a short 5′ fragment. In the end, the linear L-19 IVS ribozyme lacks the first 19 nucleotides.
- **Reverse splicing:** Under some conditions the intron can insert back into RNA that contains the splice junction sequence.

#### The L-19 IVS Ribozyme as a True Enzyme

The **L-19 IVS** is a truncated form of the *Tetrahymena* intron missing its first 19 nucleotides. It acts as a **bona fide enzyme** (a catalyst that is regenerated at the end of each turnover): it binds an oligonucleotide substrate (for example, oligo-cytidine) by pairing with its internal guide sequence (GGAGGG), then cleaves the substrate in a reaction in which guanosine serves as the nucleophile. It shows Michaelis–Menten kinetics:

$$v = \frac{V_{\max}[S]}{K_M + [S]}$$

and a measurable $k_{\text{cat}}/K_M$. Compared with protein enzymes, its turnover number is modest, and its rate acceleration is large relative to the uncatalyzed reaction but smaller than that of the best protein enzymes. Exact values depend on temperature, pH, Mg²⁺ concentration and substrate.

#### Mobility and Protein Cofactors

Many group I introns are **mobile genetic elements**. They encode **homing endonucleases** (typically of the LAGLIDADG, GIY-YIG, His-Cys box or HNH families) in an open reading frame within the intron (often within peripheral loops such as P1, P6, P8 or P9). The endonuclease makes a double-strand break in an intron-lacking allele at the intron insertion site, and the cell's recombination machinery copies the intron into the gap, a process called **intron homing**. Some such proteins also act as **maturases**, helping the intron fold and splice efficiently.

Examples of proteins that assist group I splicing in vivo include the *Neurospora crassa* mitochondrial tyrosyl-tRNA synthetase (CYT-18), which stabilizes the catalytically active intron structure, and the yeast mitochondrial protein Mrs1. Group I intron-encoded proteins help at the folding level and are not required for the chemistry itself in intron systems that self-splice in vitro.

### Group II Introns

#### Secondary Structure

Group II introns (typically 400–1,000 nt without an open reading frame, and up to about 3 kb with one) fold into a conserved secondary structure of **six domains (DI–DVI)** radiating from a central wheel.

| Domain | Principal role |
| --- | --- |
| **DI** | The largest domain. It contains the exon-binding sequences (**EBS1, EBS2**, and EBS3 in some introns), which pair with intron-binding sequences (IBS1, IBS2, IBS3) in the 5′ exon to define the 5′ splice site, and it serves as the main scaffold for folding |
| **DII** | Contributes to folding, and interacts with DVI in some introns |
| **DIII** | Acts as a catalytic effector, enhancing reaction rates |
| **DIV** | Often contains the intron-encoded protein (IEP) open reading frame, and the maturase binds near the DIV region |
| **DV** | A short, highly conserved hairpin containing the **catalytic triad** (AGC) and bulge, which binds catalytic Mg²⁺ ions. It is the functional analog of the U6 snRNA internal stem-loop |
| **DVI** | Contains the **bulged branch-point adenosine** that attacks the 5′ splice site |

Tertiary interactions among domains (labeled with Greek letters, such as α–α′, γ–γ′, ε–ε′, λ–λ′, ζ–ζ′, κ–κ′, and others) hold the structure together. Group II introns are classified into subclasses by structure and sequence (IIA, IIB and IIC, plus additional bacterial classes, such as the ML, CL and D classes defined from bacterial subfamilies).

#### Splicing Mechanism

Splicing of a group II intron proceeds through two transesterifications in the same overall pattern as spliceosomal splicing.

1. **Step 1 (branching):** The 2′-OH of the bulged adenosine in DVI attacks the phosphorus at the 5′ splice site. The result is a free 5′ exon (3′-OH) and a **lariat-3′ exon intermediate**, with a 2′–5′ phosphodiester at the branch point.
2. **Step 2 (exon ligation):** The 3′-OH of the 5′ exon attacks the phosphorus at the 3′ splice site, ligating the exons and releasing the **intron lariat**.

An alternative **hydrolytic pathway** exists: water (or hydroxide) replaces the branch-point 2′-OH as the nucleophile in step 1. The result is a **linear** intron-3′ exon intermediate. The second step is the same, so the intron is released in linear form. This pathway is more apparent with some mutants or reaction conditions, and its biological relevance in vivo is not firmly established [Inference].

A distinctive feature is that the two steps use the **same active site**, with the substrate repositioned between steps. The active site contains two catalytic Mg²⁺ ions held by DV, with a third metal ion implicated in stabilizing the leaving group at the 3′ splice site in some structural analyses. The details have been refined by crystal and cryo-EM structures of group II introns (for example, from *Oceanobacillus iheyensis* and *Thermosynechococcus elongatus*), and interpretation continues to evolve.

```mermaid
flowchart TD
    A["Group II intron precursor<br/>5′ exon - intron (DI-DVI) - 3′ exon"] --> B["Folding: DI scaffold, EBS-IBS pairing defines 5′SS"]
    B --> C{"Step 1 nucleophile"}
    C -->|"Branch-point A 2′-OH (DVI)"| D["Branching: lariat-3′ exon intermediate + free 5′ exon"]
    C -->|"Water / hydroxide (hydrolytic route)"| E["Linear intron-3′ exon intermediate + free 5′ exon"]
    D --> F["Step 2: 5′ exon 3′-OH attacks 3′SS"]
    E --> F
    F --> G["Ligated exons"]
    F --> H["Excised intron: lariat (branching) or linear (hydrolysis)"]
    H --> I{"IEP present?"}
    I -->|"Yes"| J["Intron RNP can retrohome via target-primed reverse transcription"]
    I -->|"No"| K["Intron degraded"]
```

#### Retromobility of Group II Introns

Group II introns that encode an intron-encoded protein (IEP) are **retroelements**. The IEP has three activities:

- **Reverse transcriptase (RT)** domain.
- **Maturase** activity (X/thumb domain) that promotes intron folding and splicing.
- A **DNA-binding** domain and **endonuclease (En)** domain in many (not all) IEPs.

The spliced intron lariat remains bound by the IEP as a **ribonucleoprotein (RNP) particle**, which can invade DNA by two related pathways.

1. **Retrohoming (target-primed reverse transcription, TPRT):** The RNP recognizes a specific DNA target site using both IEP contacts and base pairing of the intron's EBS sequences to the DNA. The intron RNA **reverse splices** into the top strand of the DNA (the reverse of splicing step 2, followed by the reverse of step 1). The IEP endonuclease domain cleaves the bottom strand, and the cleaved bottom strand serves as a primer for reverse transcription of the integrated intron RNA. Host DNA repair completes the insertion.
2. **Retrotransposition:** Insertion at ectopic sites with lower sequence specificity.

This mechanism has been harnessed to build **targetrons**, programmable gene-targeting vectors in which the EBS and IBS sequences of a group II intron (commonly *Lactococcus lactis* Ll.LtrB) are retargeted to a chosen DNA sequence by mutating the intron. The tool is widely used for gene disruption in bacteria. Efficiency varies by organism and target site.

### Comparison of Group I and Group II Introns

| Feature | Group I | Group II |
| --- | --- | --- |
| Nucleophile in step 1 | Exogenous guanosine 3′-OH | Internal adenosine 2′-OH (or water) |
| Intermediate | 5′ exon + G-extended intron-3′ exon (linear) | 5′ exon + lariat intron-3′ exon |
| Released intron | Linear | Lariat (or linear via hydrolysis) |
| Bond formed at branch | Normal 3′–5′ | 2′–5′ |
| 5′ splice site definition | P1 helix (IGS : 5′ exon), with G·U wobble | EBS1, EBS2 : IBS1, IBS2 in 5′ exon |
| Catalytic core | P4–P6 and P3–P9 domains | Domain V (with DI scaffold) |
| Characteristic ORF | Homing endonuclease (DNA-cleaving) | Reverse transcriptase / maturase |
| Mobility | Homing (DNA-level, via double-strand-break repair) | Retrohoming (RNA-level, via TPRT) |
| Representative model | *Tetrahymena* LSU rRNA intron | *Saccharomyces* mitochondrial *COX1* (aI5γ), *L. lactis* Ll.LtrB |
| Evolutionary link | Not directly linked to the spliceosome | Likely related to spliceosomal introns |

### Structural Biology of Self-Splicing Ribozymes

- **Group I:** Crystal structures include the *Tetrahymena* P4–P6 domain (Doudna and Cech, 1996), the full *Azoarcus* and *Tetrahymena* introns, and structures of the intron in pre- and post-catalytic states. Cryo-EM has resolved the full-length *Tetrahymena* ribozyme in apo and substrate-bound forms.
- **Group II:** The first full-length crystal structure was of the *O. iheyensis* intron in its post-catalytic (lariat-free) state (Toor and Pyle, 2008). Later work captured pre-catalytic and spliced-exon states, and cryo-EM of the group II intron-maturase complex and of the *T. elongatus* intron and IEP revealed how the protein engages the RNA.
- **Common themes:** Both classes use extensive tertiary architecture, metal-ion cores, and tertiary contacts mediated by adenosine-rich motifs (A-minor interactions) and tetraloop–receptor docking.

### Evolutionary Significance

- **RNA world hypothesis:** The existence of catalytic RNAs supports the proposal that RNA could have served as both genetic material and catalyst early in the history of life, and ribozymes such as the ribosomal peptidyl transferase center are cited as evidence [Inference; this hypothesis is widely discussed but not directly provable].
- **Group II to spliceosomal link:** Parallels include (1) the same two-step, lariat-forming chemistry, (2) structural similarity between group II domain V and the U6 snRNA internal stem-loop, (3) similarity between DI EBS–IBS pairing and the pairing of U1 and U5 snRNAs to exons and introns, (4) the conserved AGC triad in both, and (5) a relation between the RT-like domain of the group II IEP and Prp8 of the spliceosome. The most widely supported model proposes that group II-like introns invaded the ancestral eukaryotic genome, fragmented into trans-acting snRNAs, and gave rise to spliceosomal introns [Inference].
- **Mobile elements and genome evolution:** Group II-related retroelements may be ancestors of non-LTR retrotransposons and telomerase-like reverse transcriptases, a hypothesis supported by sequence similarity between group II RTs and non-LTR retrotransposon RTs [Inference].

### Experimental Methods

#### In Vitro Self-Splicing Assay

Self-splicing can be assayed without protein by incubating purified, in vitro transcribed precursor RNA under permissive conditions.

1. Prepare a DNA template (PCR product or linearized plasmid) containing the intron and short flanking exons downstream of a T7 RNA polymerase promoter.
2. Transcribe in vitro with T7 RNA polymerase, incorporating a radiolabel (such as [α-³²P]UTP) or using fluorescent detection, and purify the transcript.
3. Initiate splicing by adding the required components.
   - **Group I (*Tetrahymena*):** Mg²⁺ (commonly in the millimolar range), monovalent salt, buffer near neutral pH, **GTP** (or guanosine), and incubation at about 37–50 °C.
   - **Group II:** Higher Mg²⁺ and higher monovalent salt (commonly KCl or NH₄Cl, often in the range of hundreds of millimolar) and elevated temperature, with no external nucleotide cofactor. Conditions differ by intron.
4. Stop reactions at time points, and resolve products on denaturing polyacrylamide gels.
5. Quantify and identify each species by mobility.

**Expected species in a self-splicing time course**

| Species | Group I | Group II |
| --- | --- | --- |
| Precursor | Present at time zero, decreases | Present at time zero, decreases |
| Free 5′ exon | Appears after step 1 | Appears after step 1 |
| Intron–3′ exon intermediate | G-extended linear intermediate | Lariat intermediate (branched, anomalous mobility) |
| Ligated exons | Appears after step 2 | Appears after step 2 |
| Excised intron | Linear (G-extended) | Lariat (anomalous mobility) or linear |

**Diagnostic checks:**

- A **GTP requirement** (and sensitivity to 3′-deoxyGTP, which blocks the reaction in step 1 if it lacks the nucleophilic 3′-OH) points to a group I mechanism.
- A lariat species that migrates **more slowly than expected** on a denaturing gel, and that is converted to a linear species by the **debranching enzyme (DBR1)**, supports a 2′–5′ branch and a group II or spliceosomal mechanism.
- Mutation of the conserved branch-point adenosine to another base (for group II) or mutation of the guanosine-binding site (for group I) typically impairs step 1.

#### Kinetic Analysis

For a single-turnover reaction in which the ribozyme is in excess over substrate, product accumulation follows first-order kinetics:

$$f(t) = f_{\infty}\left(1 - e^{-k_{\text{obs}}t}\right)$$

where $f(t)$ is the fraction of product at time $t$, $f_{\infty}$ is the endpoint, and $k_{\text{obs}}$ is the observed rate constant. For the guanosine-dependent step of a group I ribozyme, $k_{\text{obs}}$ typically shows hyperbolic dependence on guanosine concentration:

$$k_{\text{obs}} = \frac{k_{\max}[G]}{K_{d}^{G} + [G]}$$

so fitting $k_{\text{obs}}$ against $[G]$ yields the maximal rate constant $k_{\max}$ and the apparent dissociation constant $K_d^G$ for guanosine.

**Example**

The following script fits hypothetical single-turnover time-course data to extract $k_{\text{obs}}$ and $f_{\infty}$, then fits $k_{\text{obs}}$ versus guanosine concentration. All values are hypothetical and illustrative.

```python
import numpy as np
from scipy.optimize import curve_fit

def single_exp(t, f_inf, k):
    return f_inf * (1.0 - np.exp(-k * t))

def hyperbola(g, k_max, kd):
    return k_max * g / (kd + g)

time_min = np.array([0, 0.5, 1, 2, 4, 8, 16, 32], dtype=float)

# Hypothetical fraction product at each [G] (mM)
data = {
    0.02: np.array([0.00, 0.03, 0.06, 0.11, 0.20, 0.33, 0.48, 0.58]),
    0.05: np.array([0.00, 0.07, 0.13, 0.24, 0.40, 0.58, 0.72, 0.78]),
    0.20: np.array([0.00, 0.17, 0.30, 0.49, 0.70, 0.84, 0.89, 0.90]),
    1.00: np.array([0.00, 0.28, 0.46, 0.68, 0.84, 0.90, 0.91, 0.91]),
}

g_conc, k_obs_list = [], []
for g, frac in data.items():
    (f_inf, k), _ = curve_fit(single_exp, time_min, frac, p0=[0.9, 0.2])
    g_conc.append(g)
    k_obs_list.append(k)
    print(f"[G] = {g:5.2f} mM   k_obs = {k:6.3f} min^-1   f_inf = {f_inf:5.3f}")

g_conc = np.array(g_conc)
k_obs = np.array(k_obs_list)
(k_max, kd), _ = curve_fit(hyperbola, g_conc, k_obs, p0=[1.0, 0.1])
print(f"\nk_max = {k_max:.3f} min^-1,  K_d(G) = {kd:.3f} mM")
```

**Output**

The exact digits depend on the optimizer and the specific data. A representative run produces results of the following form:



```
[G] =  0.02 mM   k_obs =  0.04x min^-1   f_inf = 0.6xx
[G] =  0.05 mM   k_obs =  0.10x min^-1   f_inf = 0.8xx
[G] =  0.20 mM   k_obs =  0.30x min^-1   f_inf = 0.9xx
[G] =  1.00 mM   k_obs =  0.5xx min^-1   f_inf = 0.9xx

k_max = 0.x min^-1,  K_d(G) = 0.x mM
```

The digits shown as `x` are placeholders because exact fitted values depend on the numerical routine and the dataset. In the hypothetical data, $k_{\text{obs}}$ rises with guanosine concentration and begins to saturate, consistent with a binding step preceding chemistry. Real experiments require replicates, independent confirmation of the single-turnover regime (ribozyme in excess), and controls for misfolded or non-reactive fractions.

#### Structural and Biochemical Probing

- **Chemical and enzymatic footprinting** (DMS, SHAPE, hydroxyl-radical footprinting, RNase T1) maps folding and tertiary contacts.
- **Nucleotide analog interference mapping (NAIM)** and **phosphorothioate substitution with metal rescue** (for example, Mn²⁺ or Cd²⁺ rescue of a sulfur substitution) identify functional groups and metal-binding sites.
- **Single-molecule FRET** follows folding pathways and docking of tetraloop-receptor elements.
- **Crystallography and cryo-EM** provide atomic or near-atomic models.

### Applications and Biotechnology

- **Targetrons:** Retargeted group II introns for gene disruption and insertion in bacteria and, with modifications, in some eukaryotic cells. Efficiency varies by system.
- **trans-splicing ribozymes:** Engineered group I ribozymes (derived from the *Tetrahymena* intron) that recognize a target RNA through an extended guide sequence and replace a segment of it. They have been explored for correcting mutant transcripts (such as in sickle-cell *HBB* or *p53*), and for suicide-gene therapy with tumor-specific targets. Efficiency and specificity remain limiting factors for therapeutic use.
- **Ribozyme-based tools:** The L-19 IVS framework informed the design of other trans-cleaving ribozymes, and in vitro evolution experiments (SELEX) with ribozymes demonstrated that RNA can be evolved for new catalytic functions (for example, RNA ligase and polymerase ribozymes).
- **Antimicrobial target:** Group I introns are present in some fungal pathogens (for example, *Pneumocystis carinii* rRNA), and their absence from the human host genome makes them candidate drug targets [Inference]. Drug development along this line remains exploratory.
- **Self-splicing in cloning:** Self-splicing introns are used in some systems to interrupt toxic gene products or to build conditional gene expression elements, because the intron is removed from the RNA after transcription.

### Related Self-Processing RNAs

Self-splicing introns are one category of **catalytic RNA**. Other classes of natural ribozymes include the following.

| Ribozyme | Reaction |
| --- | --- |
| RNase P RNA | Cleaves the 5′ leader of pre-tRNA (RNA component is the catalytic subunit in bacteria) |
| Ribosomal RNA (peptidyl transferase center) | Catalyzes peptide bond formation |
| Hammerhead, hairpin, HDV, VS, glmS, twister, twister-sister, pistol, hatchet ribozymes | Site-specific self-cleavage by 2′-OH attack on the adjacent phosphate, yielding 2′,3′-cyclic phosphate and 5′-OH products |
| Spliceosome (snRNA-based active site) | Two-step transesterification of pre-mRNA introns, with a protein-rich assembly |

### Common Misconceptions and Caveats

**Key Points**

- **"Self-splicing" does not mean fully independent in the cell.** In vivo, most self-splicing introns depend on protein factors (maturases, chaperones, helicases) for efficient folding and splicing, and some require them absolutely.
- **Self-splicing in vitro is not identical to splicing in vivo.** Salt, temperature and Mg²⁺ conditions required in vitro can differ considerably from physiological conditions, especially for group II introns.
- **Group I and group II introns are not related to each other by common descent in any simple sense.** They share the property of self-splicing but have different folds, mechanisms and ORF types, and are generally treated as distinct evolutionary lineages [Inference].
- **The exogenous guanosine is not "incorporated" as a nucleotide of the mRNA.** It becomes the new 5′ end of the excised intron.
- **Self-splicing introns are not a single enzyme-like reaction.** The ribozyme in the natural reaction is typically consumed (it acts once as a self-excising element). Only truncated forms such as L-19 IVS act as multiple-turnover enzymes.
- **Numbers vary.** Intron lengths, structural element counts, subgroup definitions and kinetic parameters depend on the system, experimental conditions and classification scheme, so quantitative statements should be read as approximate.

### Conclusion

Self-splicing introns demonstrate that RNA can fold into precise catalytic structures. Group I introns use an exogenous guanosine to cleave the 5′ splice site and release a linear intron, while group II introns use an internal branch-point adenosine to release a lariat, in a mechanism that parallels pre-mRNA splicing by the spliceosome. Their structures rely on tertiary architecture and metal ions, their mobility as homing endonuclease or retroelement systems shapes genome evolution, and their biochemistry has supported the RNA world hypothesis, engineered ribozyme tools and gene-targeting technologies.

**Related Topics**

- Spliceosomal splicing and the spliceosome assembly cycle
- Group II intron and spliceosome evolutionary relationships
- RNase P and other natural ribozymes
- Homing endonucleases and intron mobility
- Retrotransposons and reverse transcriptase evolution
- Targetron technology and gene editing
- Ribozyme structure and metal-ion catalysis
- RNA folding, tertiary motifs and A-minor interactions
- RNA world hypothesis and in vitro RNA evolution
- Trans-splicing ribozymes and RNA repair therapeutics
- tRNA and archaeal intron processing
- Single-molecule studies of RNA folding