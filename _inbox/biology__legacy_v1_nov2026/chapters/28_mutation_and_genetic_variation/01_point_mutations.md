## Point Mutations


A point mutation is a change in a single nucleotide of a DNA (or, for RNA viruses, RNA) sequence. Point mutations include base substitutions (transitions and transversions) and, by common usage, single-nucleotide insertions or deletions (indels). They are the smallest unit of genetic change and the raw material for allelic variation, molecular evolution, inherited disease, and cancer.

**Key Points**

- A **base substitution** replaces one nucleotide with another. A **transition** swaps purine for purine or pyrimidine for pyrimidine. A **transversion** swaps a purine for a pyrimidine or the reverse.
- Single-nucleotide **insertions and deletions** are often grouped with point mutations. In coding regions that are not multiples of three, they cause **frameshifts**.
- In protein-coding sequence, substitutions are classified as **silent (synonymous)**, **missense**, or **nonsense** mutations according to their effect on the codon.
- Point mutations arise from replication errors, spontaneous chemical decay, chemical mutagens, radiation, and the action of endogenous enzymes (for example, APOBEC and AID cytidine deaminases).
- Mismatch repair, base excision repair, nucleotide excision repair, and polymerase proofreading together keep the spontaneous substitution rate low, on the order of $10^{-10}$ to $10^{-9}$ per base pair per cell division in many organisms [values vary by species and method].
- Functional consequences depend on location (coding, splice site, promoter, enhancer, UTR), the amino acid change, and the protein's context.

### Classification of Point Mutations

#### By Chemical Type of Substitution

| Class | Definition | Examples |
| --- | --- | --- |
| Transition | Purine ↔ purine, or pyrimidine ↔ pyrimidine | A↔G, C↔T |
| Transversion | Purine ↔ pyrimidine | A↔C, A↔T, G↔C, G↔T |

There are 4 possible transitions (A→G, G→A, C→T, T→C) and 8 possible transversions. Despite transversions outnumbering transitions 2:1 combinatorially, transitions occur more frequently in most genomes because deamination of cytosine and 5-methylcytosine, and the geometry of wobble mispairs, favor them.

The **transition/transversion ratio** is:

$$\kappa = \frac{N_{\text{transitions}}}{N_{\text{transversions}}}$$

Under purely random substitution, $\kappa = 0.5$. Observed values in vertebrate genomes are typically about 2 for nuclear DNA and often higher in mitochondrial DNA [values vary by taxon and dataset].

#### By Effect on the Genetic Code

| Type | Codon change | Example | Consequence |
| --- | --- | --- | --- |
| Silent (synonymous) | Codon changes but amino acid does not | GAA → GAG (Glu → Glu) | Protein sequence unchanged (though splicing, mRNA stability, or translation rate may be affected) |
| Missense (nonsynonymous) | Codon specifies a different amino acid | GAG → GTG (Glu → Val) | Altered protein residue |
| Nonsense | Codon becomes a stop codon | CAG → TAG (Gln → Stop) | Truncated protein, often subject to nonsense-mediated decay |
| Stop-loss (readthrough) | Stop codon becomes sense codon | TAA → CAA | Extended protein |
| Start-loss | Initiation codon altered | ATG → ACG | Loss of normal translation initiation |
| Splice-site | Alters canonical GT–AG or branch point | GT → AT at 5' splice site | Exon skipping or intron retention |

#### Conservative Versus Nonconservative Missense

A missense mutation is **conservative** when the new amino acid has similar chemical properties (for example, Leu → Ile) and **nonconservative** when properties differ substantially (for example, Glu → Val, charged to hydrophobic). Nonconservative changes at structurally important positions are more likely to be deleterious, though effects depend on context.

#### Single-Nucleotide Indels

A single-base insertion or deletion in a coding sequence shifts the reading frame (a **frameshift** mutation) unless the mutation lies in a multiple-of-three cluster. Frameshifts typically generate a novel downstream amino acid sequence and a premature termination codon.

### The Genetic Code Context

The standard genetic code is degenerate: 61 sense codons encode 20 amino acids, and 3 codons are stop signals. Degeneracy is concentrated at the third codon position, so third-position substitutions are most often silent.

**Position-dependent consequences in a typical four-fold degenerate codon family:**

- **Position 1:** changes usually alter the amino acid (exceptions include Leu and Arg codons).
- **Position 2:** changes nearly always alter the amino acid and often change its chemical class.
- **Position 3:** changes are frequently silent, especially transitions between pyrimidines (C↔T) and between purines (A↔G).

The number of possible single-nucleotide changes from the 61 sense codons is $61 \times 9 = 549$. About 70–75% of these are nonsynonymous under the standard code [approximate; exact fraction depends on the counting convention].

#### Worked Example: Sickle Cell Mutation

The β-globin gene (*HBB*) codon 6 changes from GAG (Glu) to GTG (Val), a missense A→T transversion at the second codon position. The resulting hemoglobin S polymerizes under low oxygen, distorting red blood cells.

**Example**



```
Normal:   ...CCT GAG GAG AAG...
Protein:  ...Pro Glu Glu Lys...

Mutant:   ...CCT GTG GAG AAG...
Protein:  ...Pro Val Glu Lys...
```

### Molecular Origins of Point Mutations

#### Spontaneous Chemical Changes

**Tautomeric shifts.** Bases exist predominantly in the keto and amino forms, but rare imino or enol tautomers can form mispairs (for example, imino-C pairing with A). If this happens at the moment of replication, a substitution can be fixed. Recent work suggests tautomerism contributes to mispairing but is only one of several mechanisms, including ionized and wobble geometries [an area of active research].

**Depurination and depurination-driven mutation.** Hydrolysis of the N-glycosidic bond releases a purine and leaves an apurinic (AP) site. A human cell loses an estimated several thousand purines per day under physiological conditions [estimates vary by source]. If unrepaired, replicative polymerases or translesion polymerases often insert adenine opposite the AP site (the "A-rule").

**Deamination.**

- Cytosine → uracil: if uracil is not excised by uracil-DNA glycosylase, replication pairs it with adenine, producing a C:G → T:A transition.
- 5-Methylcytosine → thymine: the product is a normal base, so it is not recognized as damage by uracil-DNA glycosylase and is repaired less efficiently. This makes methylated CpG dinucleotides **mutational hotspots**, with C→T (and G→A on the opposite strand) transitions at rates roughly an order of magnitude higher than other substitutions in mammalian genomes [approximate].
- Adenine → hypoxanthine: pairs with cytosine, producing A:T → G:C transitions.

**Oxidative damage.** Reactive oxygen species generate 8-oxo-7,8-dihydroguanine (8-oxoG), which can mispair with adenine in the *syn* conformation, causing G:C → T:A transversions if not repaired by the OGG1 and MUTYH glycosylases.

#### Replication Errors

Replicative DNA polymerases select bases with an error rate of roughly $10^{-4}$ to $10^{-5}$ per nucleotide. Proofreading (3'→5' exonuclease) and mismatch repair improve this by about 100-fold and 100- to 1000-fold respectively, yielding overall fidelity near $10^{-9}$ to $10^{-10}$ [approximate, varies by organism].

The final mutation rate per base per replication can be summarized as:

$$\mu = \varepsilon_{\text{sel}} \cdot \varepsilon_{\text{proof}} \cdot \varepsilon_{\text{MMR}}$$

where $\varepsilon_{\text{sel}}$, $\varepsilon_{\text{proof}}$, and $\varepsilon_{\text{MMR}}$ are the residual error fractions after base selection, proofreading, and mismatch repair respectively. This is a simplified multiplicative model; the layers are not strictly independent.

#### Chemical Mutagens

| Mutagen class | Example | Mechanism | Typical mutation |
| --- | --- | --- | --- |
| Base analogs | 5-Bromouracil | Tautomerizes to enol form, pairs with G | A:T ↔ G:C transitions |
| Base analogs | 2-Aminopurine | Pairs with C or T | Transitions |
| Deaminating agents | Nitrous acid | Oxidative deamination of C, A, G | Transitions |
| Alkylating agents | Ethyl methanesulfonate (EMS) | Alkylates guanine to O⁶-ethylguanine, which pairs with T | G:C → A:T transitions |
| Alkylating agents | N-methyl-N'-nitro-N-nitrosoguanidine (MNNG) | O⁶-methylguanine formation | G:C → A:T transitions |
| Intercalating agents | Proflavine, acridine orange, ethidium bromide | Insert between base pairs and distort the helix | Single-base insertions or deletions (frameshifts) |
| Bulky adduct formers | Benzo[a]pyrene diol epoxide | Adducts at guanine N2 | G:C → T:A transversions |
| Hydroxylating agents | Hydroxylamine | Modifies cytosine, which then pairs with A | G:C → A:T transitions |

#### Radiation

- **Ultraviolet light** produces cyclobutane pyrimidine dimers and (6-4) photoproducts. Error-prone handling of these lesions yields the UV signature C→T transitions at dipyrimidine sites (including CC→TT tandem changes).
- **Ionizing radiation** produces strand breaks, oxidized bases, and clustered damage. Point mutations from ionizing radiation are less specific than those from UV.

#### Endogenous Mutators

- **APOBEC3** family cytidine deaminases deaminate cytosine in single-stranded DNA, leaving characteristic C→T and C→G changes in TCW motifs (W = A or T) observed in many cancers.
- **AID** (activation-induced cytidine deaminase) targets immunoglobulin loci in B cells for somatic hypermutation.

```mermaid
flowchart TD
    A["Source of DNA change"] --> B["Replication error"]
    A --> C["Spontaneous chemistry"]
    A --> D["Exogenous mutagen"]
    A --> E["Endogenous enzymes"]
    B --> B1["Misincorporation by polymerase"]
    C --> C1["Deamination"]
    C --> C2["Depurination"]
    C --> C3["Oxidation to 8-oxoG"]
    D --> D1["UV photoproducts"]
    D --> D2["Alkylation"]
    D --> D3["Base analogs"]
    D --> D4["Intercalation"]
    E --> E1["APOBEC and AID deamination"]
    B1 --> F["Mismatch persists through next replication"]
    C1 --> F
    C2 --> F
    C3 --> F
    D1 --> F
    D2 --> F
    D3 --> F
    E1 --> F
    D4 --> G["Indel: slippage during replication"]
    F --> H["Point substitution fixed in daughter DNA"]
    G --> I["Frameshift or in-frame indel"]
```

### How a Mismatch Becomes a Fixed Mutation

A mismatch or lesion does not become a permanent mutation until it is replicated. The mechanism follows these steps:

1. A premutagenic lesion or mispair arises (for example, uracil from cytosine deamination).
2. If recognized, DNA repair removes it and restores the original sequence.
3. If not repaired before the next S phase, replication copies the altered base, producing one daughter duplex that carries the original sequence and one that carries a base-pair substitution.
4. After a further round of replication, both strands of the altered duplex are mutant, and the substitution is stably inherited.

The following SVG shows the fate of a deamination event over two replication rounds.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" font-family="sans-serif">
<title>Fixation of a C to T Transition After Cytosine Deamination (svg_diagram)</title>
<text x="410" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Fixation of a C to T Transition After Cytosine Deamination (svg_diagram)</text>
<text x="30" y="62" font-size="13" font-weight="bold" fill="currentColor">Original duplex</text>
<text x="30" y="84" font-size="13" fill="currentColor">5'-...A C G...-3'</text>
<text x="30" y="102" font-size="13" fill="currentColor">3'-...T G C...-5'</text>
<line x1="220" y1="80" x2="290" y2="80" stroke="#ef4444" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="255" y="70" text-anchor="middle" font-size="11" fill="currentColor">deamination</text>
<text x="310" y="62" font-size="13" font-weight="bold" fill="currentColor">Premutagenic U:G mispair</text>
<text x="310" y="84" font-size="13" fill="currentColor">5'-...A U G...-3'</text>
<text x="310" y="102" font-size="13" fill="currentColor">3'-...T G C...-5'</text>
<text x="310" y="124" font-size="11" fill="currentColor">(U replaces C on the top strand)</text>
<line x1="520" y1="80" x2="590" y2="80" stroke="#3b82f6" stroke-width="2" marker-end="url(#arrowhead2)" />
<text x="555" y="70" text-anchor="middle" font-size="11" fill="currentColor">replication</text>
<text x="30" y="170" font-size="13" font-weight="bold" fill="currentColor">Round 1 products</text>
<text x="30" y="194" font-size="13" fill="currentColor">Daughter A (from G strand): 5'-...A C G...-3' / 3'-...T G C...-5' (wild type restored)</text>
<text x="30" y="216" font-size="13" fill="currentColor">Daughter B (from U strand): 5'-...A U G...-3' / 3'-...T A C...-5' (U:A pair)</text>
<line x1="410" y1="226" x2="410" y2="260" stroke="#3b82f6" stroke-width="2" marker-end="url(#arrowhead2)" />
<text x="425" y="248" font-size="11" fill="currentColor">second replication (U read as T)</text>
<text x="30" y="290" font-size="13" font-weight="bold" fill="currentColor">Round 2 products from Daughter B</text>
<text x="30" y="314" font-size="13" fill="currentColor">5'-...A T G...-3' / 3'-...T A C...-5' (mutant T:A pair, fixed)</text>
<text x="30" y="336" font-size="13" fill="currentColor">Net result: C:G to T:A transition in one lineage; the other lineage stays wild type</text>
<text x="30" y="372" font-size="11" fill="currentColor">Uracil-DNA glycosylase can intercept the premutagenic stage before replication.</text>
</svg>

### Repair Systems That Prevent Point Mutations

| System | Primary targets | Key components |
| --- | --- | --- |
| Polymerase proofreading | Mismatches formed during synthesis | 3'→5' exonuclease domain of Pol δ, Pol ε; DnaQ (ε subunit) in *E. coli* |
| Mismatch repair (MMR) | Base mismatches and small indel loops after replication | MutS, MutL, MutH (*E. coli*); MSH2–MSH6, MSH2–MSH3, MLH1–PMS2 (humans) |
| Base excision repair (BER) | Deaminated, oxidized, and alkylated bases; AP sites | Glycosylases (UNG, OGG1, MUTYH), APE1, Pol β, XRCC1, ligase III |
| Nucleotide excision repair (NER) | Bulky lesions such as UV photoproducts | XPC, TFIIH, XPA, XPF–ERCC1, XPG |
| Direct reversal | O⁶-methylguanine; photodimers (in organisms with photolyase) | MGMT (O⁶-alkylguanine-DNA alkyltransferase); photolyase |

Loss of function in these systems elevates point mutation rates. For example, inherited MMR deficiency causes Lynch syndrome, and defects in the proofreading domain of Pol ε or Pol δ cause an "ultramutated" phenotype in some tumors.

### Reversion and Suppression

- **True reversion:** a second mutation restores the original nucleotide sequence.
- **Second-site reversion:** a different mutation, in the same gene (intragenic suppression) or another gene (intergenic suppression), restores function. For example, suppressor tRNA genes can alter an anticodon so that it reads a nonsense codon as an amino acid, allowing readthrough of a premature stop.
- **Back mutation rates** for a given point mutation are generally much lower than forward rates because there is typically only one way to restore the original sequence but many ways to disrupt a gene.

Ames testing relies on reversion: *Salmonella typhimurium* histidine auxotrophs are exposed to a test compound, and revertants growing on histidine-deficient medium indicate mutagenicity. Different tester strains carry specific mutations (for example, base-pair substitutions versus frameshifts) and so reveal different mutagen classes.

### Effects on Gene Expression and Splicing

Point mutations outside codons can also have large phenotypic effects:

- **Promoter and enhancer mutations** can alter transcription factor binding and change expression levels. A well-known example is the *TERT* promoter hotspot mutations (for example, C228T and C250T), which create new ETS-factor binding sites and increase *TERT* transcription in many cancers.
- **Splice-site and splicing-regulatory mutations** can cause exon skipping, cryptic splice-site use, or intron retention.
- **5' and 3' UTR mutations** can alter translation efficiency, mRNA stability, or microRNA targeting.
- **Synonymous mutations** can still affect protein output through codon usage, mRNA structure, or exonic splicing enhancers.

### Functional Impact: Loss, Gain, and Dominance

| Category | Description | Example |
| --- | --- | --- |
| Loss of function (hypomorph/null) | Reduced or absent gene product activity | Nonsense mutations in *CFTR* (for example, G542X) |
| Gain of function (hypermorph/neomorph) | Enhanced or novel activity | *BRAF* V600E activates kinase signaling |
| Dominant negative | Mutant product interferes with the wild-type product | Some collagen missense mutations in osteogenesis imperfecta |
| Haploinsufficiency | One functional copy insufficient | Some nonsense or frameshift mutations in tumor suppressors |
| Conditional | Phenotype appears only under specific conditions | Temperature-sensitive alleles |

### Quantifying Point Mutations

#### Mutation Rate and Frequency

**Mutation rate** is the probability of a mutation per unit biological time, usually per base pair per generation or per cell division. **Mutation frequency** is the proportion of mutant individuals or cells in a population at a given time and depends on both mutation rate and history.

For a population with per-site mutation rate $\mu$ per generation, genome size $G$ base pairs, and $N$ individuals, the expected number of new point mutations per generation is:

$$M = \mu \cdot G \cdot N$$

For diploid individuals, the expected number of new mutations in a single zygote's genome is:

$$\lambda = 2 \mu G$$

#### Luria–Delbrück Fluctuation Analysis

The Luria–Delbrück experiment showed that resistance mutations arise spontaneously before selection rather than in response to it. In fluctuation analysis, many small parallel cultures are plated on selective medium. The distribution of mutant counts has a heavy right tail ("jackpots") when mutations are spontaneous. The simple $p_0$ method estimates the expected number of mutations per culture, $m$, from the fraction of cultures with zero mutants, $p_0$:

$$m = -\ln p_0$$

The mutation rate per cell division is then approximately:

$$\mu \approx \frac{m}{N_t}$$

where $N_t$ is the final number of cells per culture. This is a simplified estimator; other methods (such as the Ma–Sandri–Sarkar maximum-likelihood method) handle partial plating and differential growth more accurately.

**Example**

```python
import math

# Hypothetical fluctuation test data (illustrative only)
n_cultures = 40
cultures_with_zero_mutants = 28
final_cells_per_culture = 2.0e8

p0 = cultures_with_zero_mutants / n_cultures
m = -math.log(p0)
mu = m / final_cells_per_culture

print(f"p0 = {p0:.3f}")
print(f"m  = {m:.4f} mutations per culture")
print(f"mu = {mu:.3e} per cell division")
```

**Output**

```text
p0 = 0.700
m  = 0.3567 mutations per culture
mu = 1.783e-09 per cell division
```

#### Counting Substitution Types in a Sequence

The script below classifies single-nucleotide substitutions between a reference and a variant sequence as transitions or transversions and computes $\kappa$.

**Example**

```python
PURINES = {"A", "G"}
PYRIMIDINES = {"C", "T"}

def classify(ref_base, alt_base):
    if ref_base == alt_base:
        return None
    same_class = (
        (ref_base in PURINES and alt_base in PURINES) or
        (ref_base in PYRIMIDINES and alt_base in PYRIMIDINES)
    )
    return "transition" if same_class else "transversion"

ref = "ATGGAGGAGAAGTCTGCCGTT"
alt = "ATGGTGGAGAAGTCTGCCGTC"

counts = {"transition": 0, "transversion": 0}
for i, (r, a) in enumerate(zip(ref, alt), start=1):
    kind = classify(r, a)
    if kind:
        counts[kind] += 1
        print(f"Position {i}: {r}>{a} ({kind})")

ti, tv = counts["transition"], counts["transversion"]
print(f"Transitions: {ti}, Transversions: {tv}")
print(f"Ti/Tv ratio: {ti / tv if tv else float('inf'):.2f}")
```

**Output**

```text
Position 5: A>T (transversion)
Position 21: T>C (transition)
Transitions: 1, Transversions: 1
Ti/Tv ratio: 1.00
```

#### Translating the Consequence

Point mutations in coding sequence can be annotated by comparing translated reference and variant codons.

**Example**

```python
CODON_TABLE = {
    "GAG": "Glu", "GAA": "Glu", "GTG": "Val", "CAG": "Gln",
    "TAG": "Stop", "TAA": "Stop", "TGA": "Stop", "AAG": "Lys",
    "ATG": "Met",
}

def consequence(ref_codon, alt_codon):
    ref_aa = CODON_TABLE[ref_codon]
    alt_aa = CODON_TABLE[alt_codon]
    if ref_aa == alt_aa:
        return "silent"
    if alt_aa == "Stop":
        return "nonsense"
    if ref_aa == "Stop":
        return "stop-loss"
    return "missense"

tests = [("GAG", "GAA"), ("GAG", "GTG"), ("CAG", "TAG"), ("TAA", "AAG")]
for r, a in tests:
    print(f"{r}>{a}: {CODON_TABLE[r]}->{CODON_TABLE[a]} is {consequence(r, a)}")
```

**Output**

```text
GAG>GAA: Glu->Glu is silent
GAG>GTG: Glu->Val is missense
CAG>TAG: Gln->Stop is nonsense
TAA>AAG: Stop->Lys is stop-loss
```

### Detection and Annotation

- **Sanger sequencing** confirms individual variants, with a practical sensitivity for heterozygous or mosaic variants of roughly 15–20% allele fraction [approximate].
- **Next-generation sequencing (NGS)** detects SNVs genome-wide. Accuracy depends on read depth, base quality, and mapping quality, and false positives arise from sequencing and alignment artifacts.
- **Allele-specific PCR and TaqMan probes** detect known variants.
- **High-resolution melting analysis** and **restriction fragment length polymorphism (RFLP)** detect sequence changes through altered melting or cleavage patterns.
- **Ultra-deep error-corrected sequencing** (duplex sequencing) can detect extremely low-frequency somatic variants by requiring consensus from both strands.
- **Variant annotation tools** (for example, VEP, SnpEff, ANNOVAR) classify variants by predicted consequence. In silico predictors (SIFT, PolyPhen-2, CADD, AlphaMissense) estimate deleteriousness, but predictions are probabilistic and should be validated by functional or clinical evidence.

### Variants in Populations

#### SNPs Versus Rare Variants

A **single-nucleotide polymorphism (SNP)** is a single-base variant present at a frequency of at least about 1% in a population. Rarer variants are usually termed rare variants or private mutations. In the human genome, any two unrelated individuals differ at roughly 1 in 1,000 base pairs, giving on the order of 3–5 million SNVs per individual [approximate].

#### Fate in Populations

The fate of a new mutation depends on selection coefficient $s$ and effective population size $N_e$:

- Neutral mutations have a fixation probability of approximately $1/(2N)$ in a diploid population of size $N$.
- Beneficial mutations with small positive $s$ have a fixation probability of roughly $2s$ in large populations (Haldane's approximation).
- Deleterious mutations are removed by purifying selection, though slightly deleterious variants may drift if $|s| \ll 1/N_e$.

$$P_{\text{fix}} \approx \frac{1}{2N} \quad (\text{neutral}), \qquad P_{\text{fix}} \approx 2s \quad (\text{beneficial, small } s)$$

The substitution rate of neutral mutations equals the mutation rate:

$$k = 2N \cdot \mu \cdot \frac{1}{2N} = \mu$$

This result is the foundation of the molecular clock hypothesis.

#### Synonymous and Nonsynonymous Rates

The ratio $d_N/d_S$ (also written $\omega$) compares the rate of nonsynonymous substitutions per nonsynonymous site to the rate of synonymous substitutions per synonymous site:

- $\omega < 1$ suggests purifying selection.
- $\omega \approx 1$ suggests neutral evolution.
- $\omega > 1$ suggests positive selection.

### Somatic Versus Germline Point Mutations

| Feature | Germline | Somatic |
| --- | --- | --- |
| Cells affected | Gametes or their precursors | Any non-gamete cell |
| Inherited | Yes | No |
| Consequence | Heritable disease or variation | Cancer, mosaicism, aging-associated changes |
| Example | *CFTR* ΔF508 (a three-base deletion), *HBB* sickle cell mutation | *TP53* hotspot R175H, *KRAS* G12D, *BRAF* V600E |

**Mosaicism** occurs when a mutation arises postzygotically, so that only a subset of cells carry it. **Gonadal mosaicism** can cause recurrence of a seemingly de novo dominant condition in siblings.

### Signature Patterns in Cancer Genomes

Mutational signature analysis decomposes the pattern of single-base substitutions (classified into 96 trinucleotide contexts) into component processes. Examples:

- **UV exposure:** C>T at dipyrimidines.
- **Tobacco smoking:** G>T (C>A) transversions linked to benzo[a]pyrene adducts.
- **APOBEC activity:** C>T and C>G at TCW motifs.
- **Aging (clock-like):** C>T at CpG sites from spontaneous 5-methylcytosine deamination.
- **Mismatch repair deficiency:** elevated substitutions and microsatellite indels.

### Experimental Mutagenesis

- **Site-directed mutagenesis** introduces a defined point mutation using mutagenic primers (for example, the QuikChange approach or Kunkel's method using a uracil-containing template).
- **CRISPR base editors** convert C•G to T•A (cytosine base editors) or A•T to G•C (adenine base editors) without double-strand breaks, using a Cas9 nickase fused to a deaminase.
- **Prime editing** uses a Cas9 nickase–reverse transcriptase fusion and a prime editing guide RNA (pegRNA) to install all 12 types of point substitutions as well as small indels.
- **Random mutagenesis** with EMS, error-prone PCR, or mutator strains generates libraries of point mutants for screening.
- **Deep mutational scanning** measures the functional effect of thousands of single-nucleotide or single-amino-acid variants in parallel.

Editing efficiency and off-target outcomes vary with locus, delivery method, and cell type.

### Clinical Examples of Point Mutations

| Condition | Gene | Mutation | Type |
| --- | --- | --- | --- |
| Sickle cell disease | *HBB* | c.20A>T (p.Glu6Val) | Missense |
| β-thalassemia (one form) | *HBB* | c.118C>T (p.Gln40Ter) | Nonsense |
| Achondroplasia | *FGFR3* | c.1138G>A (p.Gly380Arg), the most common | Missense, gain of function |
| Phenylketonuria (some alleles) | *PAH* | Various missense and splice mutations | Loss of function |
| Melanoma and other cancers | *BRAF* | c.1799T>A (p.Val600Glu) | Missense, gain of function |
| Li–Fraumeni and sporadic cancers | *TP53* | Hotspots including R175H, R248Q, R273H | Missense, often dominant negative |
| Cystic fibrosis | *CFTR* | Over 2,000 variants described, including G542X (nonsense) | Various |

Nomenclature follows the HGVS standard, with "c." for coding DNA positions, "p." for protein positions, and "Ter" or "*" for a stop codon.

**Conclusion**

Point mutations are single-nucleotide changes that arise from replication errors, spontaneous chemistry, mutagens, and endogenous enzymes, and that persist when repair fails before the next round of replication. Their phenotypic consequences range from none (silent) to complete loss of function (nonsense, frameshift, splice-site) or novel activity (gain of function), and depend on genomic position and protein context. Quantitative treatments of mutation rate, transition/transversion ratio, and population fixation probability link molecular events to evolutionary and clinical outcomes. Modern sequencing, mutational signature analysis, and precision editing tools make point mutations both measurable and, increasingly, correctable.

**Related Topics**

- Frameshift mutations and insertion–deletion mutations
- Chromosomal mutations: deletions, duplications, inversions, translocations
- Trinucleotide repeat expansions
- DNA repair pathways (mismatch repair, base excision repair, nucleotide excision repair)
- Translesion synthesis and mutagenic bypass
- Mutagens and carcinogens; the Ames test
- Mutational signatures in cancer
- Population genetics: neutral theory, selection, and genetic drift
- Genome editing: base editing and prime editing
- Variant interpretation and clinical classification (ACMG/AMP guidelines)