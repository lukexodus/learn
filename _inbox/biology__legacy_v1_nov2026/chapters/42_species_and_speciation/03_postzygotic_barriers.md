## Postzygotic Barriers

### Overview

**Postzygotic barriers** are reproductive isolating mechanisms that operate after fertilization has occurred and a hybrid zygote has formed. They reduce the fitness of hybrid offspring, so that gene flow between two populations is limited even when mating and fertilization are successful. They contrast with **prezygotic barriers** (habitat, temporal, behavioral, mechanical, and gametic isolation), which prevent zygote formation in the first place.

Postzygotic isolation is central to the **Biological Species Concept**, which defines species as groups of actually or potentially interbreeding natural populations that are reproductively isolated from other such groups. It is also central to modern speciation theory because the genetic basis of hybrid dysfunction is the most thoroughly tested explanation for how isolation evolves between diverging lineages.

**Key Points**

- Postzygotic barriers act on hybrids and are classified as **extrinsic** (dependent on environment or ecology) or **intrinsic** (dependent on the genetic or developmental makeup of the hybrid, regardless of environment).
- The three classical categories are **reduced hybrid viability**, **reduced hybrid fertility**, and **hybrid breakdown**.
- Intrinsic postzygotic isolation is explained by the **Bateson–Dobzhansky–Muller (BDM) model**: incompatibilities arise between alleles that evolved separately in diverging lineages.
- **Haldane's rule** is a consistent empirical pattern: when one sex of the hybrids is absent, rare, or sterile, it is the heterogametic sex.
- Postzygotic barriers are costly because gametes and parental investment are wasted on unfit hybrids. This cost can select for stronger prezygotic isolation, a process called **reinforcement**.

### Classification of Postzygotic Barriers

| Barrier | Stage affected | Description | Example |
| --- | --- | --- | --- |
| Reduced hybrid viability | Embryo to juvenile | Hybrids fail to develop or survive to maturity | *Ensatina* salamander subspecies hybrids with frequent developmental abnormalities; sheep × goat embryos die early |
| Reduced hybrid fertility | Adult | Hybrids are healthy but sterile or have lowered fertility | Mule (horse × donkey), liger, many plant hybrids |
| Hybrid breakdown | F2 and later, or backcross | F1 hybrids are fit, but their offspring are weak or sterile | Cultivated rice (*Oryza sativa*) subspecies crosses; some copepod (*Tigriopus*) crosses |
| Extrinsic (ecological) inviability | Any stage | Hybrids are viable and fertile in the lab but poorly adapted to parental niches | Hybrid sticklebacks with intermediate morphology; hybrid *Heliconius* with non-mimetic wing patterns |
| Behavioral sterility of hybrids | Adult | Hybrids have intact gonads but cannot attract mates | Hybrid songbirds or crickets with intermediate signals |

### Reduced Hybrid Viability

Reduced hybrid viability means that hybrid zygotes either fail to develop, die before reproducing, or show developmental abnormalities. It is often the earliest postzygotic barrier.

#### Mechanisms

- **Developmental mismatch:** incompatible regulatory interactions between gene products from the two parental genomes disrupt embryogenesis.
- **Cytonuclear incompatibility:** nuclear genes of one species cannot function properly with mitochondrial or chloroplast genomes of the other, because organellar proteins are encoded in both genomes and have co-evolved.
- **Endosperm failure in plants:** in flowering plants, the triploid endosperm depends on balanced maternal and paternal genome contributions. Imbalance (for example, from interploidy or interspecific crosses) can cause endosperm collapse and seed abortion, a mechanism often called the **endosperm balance number** effect.
- **Immune or maternal-fetal incompatibility** in some mammals, and incompatibilities in genomic imprinting.
- **Hybrid necrosis in plants:** autoimmune-like responses caused by interacting immune receptor alleles, producing lesions and death.

**Example**

Crosses between certain *Arabidopsis thaliana* accessions yield F1 plants with hybrid necrosis. The cause is an incompatible interaction between an allele at one locus (for instance, a nucleotide-binding leucine-rich-repeat immune gene) and an allele at another, which triggers constitutive defense activation. This is a clear molecular case of a BDM incompatibility.

### Reduced Hybrid Fertility

Hybrids may survive but be partially or completely sterile.

#### Mechanisms

- **Chromosomal rearrangement differences:** heterozygosity for inversions, translocations, or fusions can cause abnormal meiotic pairing and unbalanced gametes.
- **Differences in chromosome number:** the classic example is the mule. The horse has $2n = 64$ chromosomes and the donkey has $2n = 62$, so the mule has $2n = 63$ with chromosomes that cannot pair properly at meiosis, so viable gametes are almost never produced.
- **Genic incompatibility:** specific genes necessary for spermatogenesis or oogenesis fail to function in the hybrid genome. The best-characterized example is the mouse gene *Prdm9*, which determines meiotic recombination hotspots and causes hybrid sterility in crosses between *Mus musculus* subspecies when its binding sites diverge.
- **Meiotic drive and segregation distorters:** selfish elements that bias transmission can cause sterility when unsuppressed in a hybrid background.
- **Cytoplasmic male sterility (CMS) in plants:** mitochondrial genes cause pollen failure unless suppressed by nuclear restorer-of-fertility genes. In hybrids lacking the appropriate restorer, sterility results.

#### Polyploid speciation: a special case

Allopolyploidy can rescue fertility. A sterile diploid hybrid between two species may undergo whole-genome duplication, producing a fertile allotetraploid because each chromosome now has a homolog to pair with. The new polyploid is then postzygotically isolated from both parents, because backcrosses yield triploid offspring with low fertility. This mechanism is common in plants (for example, bread wheat, *Triticum aestivum*, is an allohexaploid).

### Hybrid Breakdown

In hybrid breakdown, first-generation (F1) hybrids are viable and fertile, but F2 hybrids or backcross progeny have reduced viability or fertility.

The explanation is **recombination** and **segregation**. F1 hybrids are heterozygous at all loci and carry one complete set of chromosomes from each parent, so incompatible interactions between loci may be masked, especially if they are recessive or require homozygosity. During meiosis in the F1, chromosomes recombine and segregate, producing F2 genotypes that combine alleles from different species in novel arrangements, exposing incompatibilities.

**Example**

In crosses between divergent populations of the intertidal copepod *Tigriopus californicus*, F1 hybrids appear healthy, but F2 hybrids show reduced fitness. The pattern is attributed in large part to mitochondrial–nuclear incompatibility, because nuclear alleles from one population function poorly with mitochondrial genotypes from the other once recombination breaks up co-adapted nuclear combinations.

### Genetic Basis: The Bateson–Dobzhansky–Muller Model

#### The problem it solves

A simple model of speciation seems to face a paradox. If hybrids are less fit than parents, then there must be a fitness valley between the two populations, yet a population cannot easily evolve by crossing a fitness valley. The BDM model shows how isolation can arise without any population ever passing through a low-fitness state.

#### Model structure

Consider an ancestral population with genotype $aabb$. It splits into two isolated populations.

1. In population 1, a new allele $A$ arises and fixes at locus 1, giving genotype $AAbb$.
2. In population 2, a new allele $B$ arises and fixes at locus 2, giving genotype $aaBB$.
3. Each new allele is neutral or advantageous on the genetic background on which it evolved. Neither population ever carries both $A$ and $B$.
4. In hybrids, alleles $A$ and $B$ meet for the first time. If they interact negatively (negative epistasis), hybrid fitness is reduced.

No population crossed a fitness valley, since each substitution was tested only against its own genetic background.

```mermaid
flowchart TD
    A["Ancestral population: aabb"] --> B["Population 1 evolves: AAbb"]
    A --> C["Population 2 evolves: aaBB"]
    B --> D["Hybrid F1: AaBb"]
    C --> D
    D --> E["Alleles A and B interact for the first time"]
    E --> F["Negative epistasis: reduced hybrid viability or fertility"]
```

#### Dominance and the dominance theory

Many incompatibilities are recessive, so they appear only in certain genotype classes. This is one reason hybrid breakdown (F2 and backcross) can be more severe than the F1 effect.

#### Snowball effect

If incompatibilities arise between pairs of loci, the number of potential incompatible pairs increases faster than linearly with the number of substitutions. Orr (1995) showed that if each substitution can interact with the substitutions at other loci, the number of incompatibilities is expected to grow at least as the square of divergence time:

$$I \propto K^2$$

where $I$ is the number of incompatibilities and $K$ is the number of genetic substitutions separating the lineages. This **snowball effect** predicts that postzygotic isolation should accelerate with divergence. Empirical data from *Drosophila* and some plant and bird groups are consistent with this prediction, although the pattern is not universal.

#### Known incompatibility genes

| Gene or locus | Organism | Phenotype |
| --- | --- | --- |
| *Hmr* and *Lhr* | *Drosophila melanogaster* × *D. simulans* | Hybrid male lethality |
| *Odsh* (*Odysseus-site homeobox*) | *Drosophila mauritiana* × *D. simulans* | Hybrid male sterility |
| *Nup96* and *Nup160* | *Drosophila* spp. | Nuclear pore proteins causing hybrid lethality |
| *Prdm9* | *Mus musculus* subspecies | Hybrid male sterility via meiotic failure |
| *OdsH* and *Overdrive* | *Drosophila pseudoobscura* subspecies | Hybrid male sterility |
| DANGEROUS MIX (*DM*) loci | *Arabidopsis thaliana* | Hybrid necrosis through NLR immune genes |
| *S5* | *Oryza sativa* (indica × japonica) | Embryo-sac abortion in hybrids |

### Haldane's Rule

**Haldane's rule** (1922) states that when in the offspring of two different animal races one sex is absent, rare, or sterile, that sex is the heterogametic sex (the sex with two different sex chromosomes, such as XY males in mammals and flies or ZW females in birds and butterflies).

#### Explanations

- **Dominance theory:** recessive incompatibility alleles on the X (or Z) chromosome are expressed in the heterogametic sex, which has only one copy, but masked in the homogametic sex, which has a second copy.
- **Faster-male (or faster-heterogametic-sex) theory:** genes involved in male reproduction evolve faster, perhaps because of sexual selection, so incompatibilities affecting spermatogenesis accumulate quickly.
- **Faster-X theory:** the X chromosome may evolve faster because recessive beneficial mutations are exposed to selection in males, leading to disproportionate incompatibility accumulation.
- **Meiotic drive and sex-chromosome conflict:** sex-linked drivers and their suppressors may become mismatched in hybrids, producing sterility.
- **Germline sensitivity:** the germline may be more sensitive to disruption than somatic tissue.

These explanations are not mutually exclusive, and the relative contribution of each is likely to differ among taxa. Haldane's rule holds across mammals, insects (*Drosophila*, Lepidoptera), and birds, which indicates a general rather than taxon-specific cause.

**Large-X effect:** the X chromosome often has a disproportionately large effect on hybrid sterility relative to its genetic size, which is consistent with both dominance and faster-X mechanisms.

### Extrinsic Postzygotic Isolation

Extrinsic isolation occurs when hybrids are developmentally normal and fertile but have lower fitness because of the ecological context.

- **Intermediate phenotypes fall between niches.** Hybrid sticklebacks from limnetic and benthic species have intermediate body shape, which makes them less efficient at feeding in either habitat.
- **Disrupted mimicry or warning signals.** Hybrid *Heliconius* butterflies with intermediate wing patterns may be less protected from predators because predators recognize only the parental patterns.
- **Behavioral or sexual selection against hybrids:** hybrids may be poor at courtship or less attractive to either parent species.
- **Environment dependence.** Because the fitness effect depends on environment, the same hybrid genotype can be fit in one habitat and unfit in another, producing **hybrid zones** where hybrids persist in a particular habitat or are maintained by dispersal.

Extrinsic isolation is closely tied to **ecological speciation**, in which divergent natural selection drives the evolution of reproductive isolation.

### Hybrid Zones and Fitness Patterns

Where two species meet and hybridize, the pattern of postzygotic isolation shapes the zone.

- **Tension zones** are maintained by a balance between dispersal into the zone and selection against hybrids. The width $w$ of a cline is approximately

$$w \approx \frac{\sigma\sqrt{8}}{\sqrt{s}}$$

where $\sigma$ is the root-mean-square dispersal distance per generation and $s$ is the average selection against heterozygotes (hybrids) per locus. Stronger selection against hybrids gives a narrower zone.

- **Bounded hybrid superiority** occurs when hybrids are fitter than parents in an intermediate environment.
- **Mosaic hybrid zones** occur when hybrid fitness depends on a patchy environment.
- **Hybrid swarms** form when selection against hybrids is weak.

Classic examples include the *Bombina* (fire-bellied toad) hybrid zone in Europe, the house mouse (*Mus musculus musculus* × *M. m. domesticus*) zone, and the *Hyla* and *Ensatina* zones.

### Postzygotic Isolation and Reinforcement

If hybrids are less fit than pure-species offspring, selection favors individuals that avoid mating with the other species. This can strengthen prezygotic barriers in regions of overlap (sympatry), a process called **reinforcement**.

**Expected signature:** greater prezygotic isolation between populations in sympatry than between the same populations in allopatry, called **reproductive character displacement**. Examples include *Drosophila pseudoobscura* and *D. persimilis*, and some flycatcher (*Ficedula*) populations.

Reinforcement is thought to be favored when postzygotic isolation is strong and gene flow is limited, but it can be undermined by recombination between genes for mate preference and genes for the trait (the antagonistic effect of gene flow). Whether reinforcement is common in nature remains an area of active debate.

### Quantifying Postzygotic Isolation

A common index of isolation is based on hybrid fitness relative to parental fitness. For a reproductive isolation index $RI$, one formulation (after Sobel and Chen, 2014) is:

$$RI = 1 - 2\left(\frac{H}{H + C}\right)$$

where $H$ is the frequency (or fitness-weighted count) of heterospecific outcomes and $C$ is the frequency of conspecific outcomes. $RI = 1$ indicates complete isolation, $RI = 0$ indicates random outcomes, and negative values indicate preference for heterospecific outcomes.

For a stage-specific postzygotic component, one can calculate relative hybrid fitness:

$$w_H = \frac{\text{fitness of hybrids}}{\text{mean fitness of parental species}}$$

and the strength of isolation as $1 - w_H$.

For several sequential barriers, the **cumulative reproductive isolation** is computed by accounting for each barrier's contribution at its position in the life cycle:

$$T = 1 - \prod_{i}(1 - RI_i)$$

in a simplified multiplicative form, where $RI_i$ is the isolation contributed by barrier $i$ [simplified; the full Sobel–Chen approach weights each barrier by the fraction of gene flow remaining at that stage].

**Example**

```python
def reproductive_isolation(H, C):
    """RI = 1 - 2 * H / (H + C). 1 = complete isolation, 0 = random."""
    return 1 - 2 * H / (H + C)

def relative_hybrid_fitness(hybrid_fit, parent1_fit, parent2_fit):
    mean_parent = (parent1_fit + parent2_fit) / 2
    return hybrid_fit / mean_parent

def cumulative_isolation(ri_values):
    """Simplified multiplicative combination of isolation components."""
    remaining = 1.0
    for ri in ri_values:
        remaining *= (1 - ri)
    return 1 - remaining

def ri_at_stage(h_viable, c_viable):
    return reproductive_isolation(h_viable, c_viable)

# Example: offspring surviving to adulthood in a lab cross
# 100 hybrid zygotes, 40 survive; 100 pure zygotes, 90 survive
viability = ri_at_stage(40, 90)

# Fertility: 40 viable hybrids, 10 fertile; 90 viable pure, 81 fertile
fertility = ri_at_stage(10, 81)

wH = relative_hybrid_fitness(
    hybrid_fit=0.4 * 0.25,
    parent1_fit=0.9 * 0.9,
    parent2_fit=0.9 * 0.9,
)

total = cumulative_isolation([viability, fertility])

print(f"Viability isolation:   {viability:.3f}")
print(f"Fertility isolation:   {fertility:.3f}")
print(f"Relative hybrid fitness: {wH:.3f}")
print(f"Cumulative isolation:  {total:.3f}")
```

**Output**

```text
Viability isolation:   0.385
Fertility isolation:   0.780
Relative hybrid fitness: 0.123
Cumulative isolation:  0.865
```

The inputs are illustrative, not data from a real cross. Exact output formatting may vary by Python version.

### Experimental and Genomic Approaches

- **Reciprocal crosses:** crossing in both directions (species A female × species B male, and the reverse) tests for asymmetric isolation, which often indicates cytonuclear or imprinting effects. Asymmetry is common in hybrid incompatibility.
- **Backcross and F2 analysis:** used to detect recessive incompatibilities and hybrid breakdown.
- **QTL mapping and introgression lines:** identify genomic regions responsible for hybrid sterility or inviability, and are used to isolate individual incompatibility genes.
- **Genome scans of hybrid zones:** loci that show steep clines or reduced introgression across a zone are candidates for involvement in isolation (genomic islands of divergence).
- **Transgenic or genome-editing tests:** CRISPR and transgene swaps test whether a candidate gene is sufficient to cause incompatibility.
- **Cytonuclear tests:** substituting mitochondrial genomes between lines (cybrids) tests mito-nuclear incompatibility.
- **Comparative analysis of divergence:** plotting isolation against genetic distance across species pairs tests the snowball prediction.

### Postzygotic Barriers and Speciation Modes

| Speciation mode | Role of postzygotic isolation |
| --- | --- |
| Allopatric | Incompatibilities accumulate as a by-product of divergence in isolation (BDM) and determine whether populations remain distinct on secondary contact |
| Sympatric | Strong disruptive selection or polyploidy is needed; postzygotic isolation helps lock in divergence |
| Parapatric | Selection against hybrids maintains narrow clines |
| Ecological | Extrinsic postzygotic isolation is a primary driver |
| Hybrid and polyploid | Instant postzygotic isolation from parent species via ploidy differences |

### Common Misconceptions

- **"Postzygotic barriers mean hybrids always die."** Many hybrids are viable but sterile, and some are fit but ecologically disadvantaged.
- **"Sterile hybrids prove two groups are separate species."** Some good species can produce fertile hybrids, while some populations treated as one species show partial hybrid sterility. Sterility is evidence, not a definitive criterion.
- **"Hybrid sterility is caused by a mismatch of chromosome number."** Chromosome number differences are one cause, but genic incompatibilities between genes with the same chromosome number (as in *Drosophila* and mouse) are very common.
- **"Evolution must pass through a fitness valley to produce incompatibility."** The BDM model explains how incompatibility arises without any lineage passing through a valley.
- **"Postzygotic isolation is always the first barrier to evolve."** The order varies among taxa, and prezygotic barriers can evolve first or faster, particularly in sympatry.
- **"Hybridization is always harmful."** Hybridization can transfer adaptive alleles (adaptive introgression) and can create new species, as in homoploid hybrid speciation.

### Selected Literature

(Verify details before citing.)

- Dobzhansky, T., 1937, *Genetics and the Origin of Species*.
- Muller, H.J., 1942, "Isolating mechanisms, evolution and temperature," *Biological Symposia*.
- Orr, H.A., 1995, "The population genetics of speciation: the evolution of hybrid incompatibilities," *Genetics*.
- Coyne, J.A. and Orr, H.A., 2004, *Speciation*, Sinauer.
- Presgraves, D.C., 2010, "The molecular evolutionary basis of species formation," *Nature Reviews Genetics*.
- Sobel, J.M. and Chen, G.F., 2014, "Unification of methods for estimating the strength of reproductive isolation," *Evolution*.
- Mihola, O. et al., 2009, "A mouse speciation gene encodes a meiotic histone H3 methyltransferase," *Science*.

**Conclusion**

Postzygotic barriers limit gene flow by reducing the fitness of hybrids through inviability, sterility, breakdown in later generations, or ecological disadvantage. Their genetic basis is explained by the BDM model, in which independently evolved alleles prove incompatible when brought together, and their accumulation tends to accelerate with divergence. Patterns such as Haldane's rule and the large-X effect point to common genetic mechanisms, while hybrid zones and reinforcement show how selection against hybrids shapes the final stages of speciation. Together, these barriers explain how divergent lineages become and remain separate species.

**Related Topics**

- Prezygotic barriers (habitat, temporal, behavioral, mechanical, and gametic isolation)
- Biological Species Concept and alternative species concepts
- Bateson–Dobzhansky–Muller incompatibilities and the snowball effect
- Haldane's rule and the large-X effect
- Reinforcement and reproductive character displacement
- Hybrid zones and cline theory
- Polyploid and homoploid hybrid speciation
- Cytonuclear incompatibility and mitonuclear coevolution
- Adaptive introgression
- Genomic islands of divergence and speciation genomics