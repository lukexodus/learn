## Artificial Selection


### Overview

**Artificial selection** (also called **selective breeding**) is the process by which humans choose which individuals of a domesticated or managed population reproduce, based on desired heritable traits. Over generations, the trait values and the underlying allele frequencies in the population shift in the direction of the breeder's preference. Artificial selection is the same process as natural selection in its logical structure (heritable variation, differential reproduction, and cumulative change), except that the **selective agent is human choice** rather than the natural environment.

Charles Darwin opened *On the Origin of Species* (1859) with a chapter on variation under domestication, particularly pigeon breeding, because the results of artificial selection were already well documented and widely accepted. He argued that if humans could generate dramatic differences within a species in a few centuries, then natural selection, acting over vastly longer periods, could produce the diversity of life. Artificial selection therefore serves as both a **demonstration of the mechanism** and an **analogy** that supports the Darwinian theory.

**Key Points**

- Artificial selection demonstrates that populations contain heritable variation and that selection on that variation produces cumulative, directional change.
- The diversity of domestic dogs, pigeons, cattle, maize, and brassicas shows how much morphological change can arise from a single ancestral species in a short time.
- Quantitative genetics (the breeder's equation) was developed largely from agricultural breeding and accurately predicts short-term responses.
- Modern genomics identifies the specific genes and mutations underlying domestication traits.
- Artificial selection is an analogy for natural selection and not an identical process, since breeders can select for traits that reduce survival in the wild.

---

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| **Artificial selection** | Human-directed choice of breeding individuals based on desired traits |
| **Domestication** | A multigenerational process in which humans influence the reproduction and care of a species, resulting in heritable changes that distinguish it from wild ancestors |
| **Selective breeding** | Deliberate mating of chosen individuals to propagate desired traits |
| **Unconscious (methodical vs. unconscious) selection** | Darwin's term for selection that occurs without an explicit breeding goal, for example preferentially keeping the best animals without planning the outcome |
| **Methodical selection** | Deliberate selection toward a defined goal |
| **Selection differential ($S$)** | Difference between the mean trait value of selected parents and the mean of the whole population |
| **Selection response ($R$)** | Difference between the mean of the offspring generation and the mean of the parental generation before selection |
| **Narrow-sense heritability ($h^2$)** | Proportion of phenotypic variance due to additive genetic variance |
| **Broad-sense heritability ($H^2$)** | Proportion of phenotypic variance due to all genetic variance |
| **Additive genetic variance ($V_A$)** | Variance due to the average effects of alleles, which determines response to selection |
| **Inbreeding** | Mating between related individuals, increasing homozygosity |
| **Inbreeding depression** | Reduced fitness of inbred offspring due to expression of deleterious recessive alleles |
| **Hybrid vigor (heterosis)** | Superior performance of hybrid offspring relative to their inbred parents |
| **Linebreeding** | Breeding that concentrates the genes of a particular ancestor |
| **Outcrossing** | Mating between unrelated individuals |
| **Domestication syndrome** | A suite of correlated traits seen in many domesticated animals relative to wild ancestors |
| **Landrace** | A locally adapted traditional variety developed by farmers without formal breeding programs |
| **Cultivar / breed** | A named, genetically distinct group within a domesticated species |
| **Genomic selection** | Use of genome-wide markers to predict breeding values |
| **Effective population size ($N_e$)** | The size of an idealized population that would experience the same rate of genetic drift as the observed population |

---

### Artificial Selection as an Analogy for Natural Selection

```mermaid
flowchart TD
    subgraph Natural["Natural selection"]
        N1["Heritable variation in a population"]
        N2["Environment determines survival and reproduction"]
        N3["Allele frequencies shift toward better-adapted variants"]
        N1 --> N2 --> N3
    end
    subgraph Artificial["Artificial selection"]
        A1["Heritable variation in a population"]
        A2["Human choice determines which individuals breed"]
        A3["Allele frequencies shift toward preferred variants"]
        A1 --> A2 --> A3
    end
    N3 --> C["Cumulative change across generations"]
    A3 --> C
```

| Feature | Natural Selection | Artificial Selection |
| --- | --- | --- |
| **Selective agent** | Environment: predators, climate, disease, competition, mates | Human preference or economic goals |
| **Criterion** | Reproductive success in the habitat | Traits valued by humans |
| **Direction** | Variable, can fluctuate | Often consistent and strong |
| **Traits favored** | Those increasing fitness in the natural environment | Can include traits that lower fitness in the wild (for example extreme size or docility) |
| **Intensity** | Usually weaker per generation | Can be very strong because few individuals are chosen as parents |
| **Timescale of visible change** | Often long, with exceptions in strong selection | Often visible within tens of generations |
| **Foresight** | None | Breeders may plan goals (though not always) |
| **Underlying genetics** | Same: mutation, recombination, heritable variation | Same: mutation, recombination, heritable variation |

**Key Points**

- Darwin used artificial selection to show that large changes can accumulate from small heritable differences.
- The analogy does not claim that natural selection has a goal. Natural selection has no foresight, whereas breeders may.

---

### Darwin's Account of Domestic Variation

Darwin distinguished three broad themes in his treatment of domestic variation:

1. **Variation is abundant under domestication**, partly because changed conditions increase variability, and partly because breeders can observe and preserve variants that would be rare or disadvantageous in the wild.
2. **Selection accumulates variation**: "methodical" selection (deliberate goals) and "unconscious" selection (preserving the best individuals without a long-term plan).
3. **Breeds differ greatly yet descend from common ancestors**: Darwin argued that fancy pigeon breeds (such as tumblers, pouters, fantails, and carriers) all descend from the rock pigeon (*Columba livia*), a conclusion supported by modern genomic data.

Darwin kept and bred pigeons himself and corresponded with breeders. He reasoned that if breeders could produce forms differing as much as a pouter and a carrier within a few centuries, then natural selection over geological time could generate differences between species.

#### Modern Support for the Pigeon Case

Genomic analyses of domestic pigeon breeds have confirmed that all breeds descend from the rock pigeon and have identified genes associated with breed traits, such as feather crests (associated with the *EphB2* gene), feathered feet (associated with *Pitx1* and *Tbx5* changes), and beak size (associated with *BMP* and related pathways) [Inference regarding the full set of contributing variants]. These results connect artificial selection to the same developmental toolkit genes involved in evolutionary differences among wild species.

---

### The Quantitative Framework

#### The Breeder's Equation

The expected response of a quantitative trait to one generation of selection is given by:

$$R = h^2 S$$

where $R$ is the response to selection, $h^2$ is the narrow-sense heritability, and $S$ is the selection differential.

The heritability is the ratio of additive genetic variance to total phenotypic variance:

$$h^2 = \frac{V_A}{V_P}$$

with $V_P = V_G + V_E$, where $V_G$ is total genetic variance (which includes $V_A$, dominance variance $V_D$, and epistatic variance $V_I$) and $V_E$ is environmental variance.

**Example: worked calculation**

A herd of cattle has a mean yearling weight of 400 kg. The breeder selects bulls and cows with a mean weight of 450 kg as parents. Heritability of yearling weight is $h^2 = 0.40$.

$$S = 450 - 400 = 50 \text{ kg}$$



$$R = 0.40 \times 50 = 20 \text{ kg}$$

The expected mean weight of the next generation is $400 + 20 = 420$ kg, assuming constant heritability and no other forces acting.

#### Selection Intensity and the Truncation Model

When selection is by truncation (only individuals above a threshold become parents), the selection differential can be expressed in standardized form:

$$S = i\,\sigma_P$$

where $i$ is the **selection intensity** (the standardized selection differential) and $\sigma_P$ is the phenotypic standard deviation. This gives the form:

$$R = i\,h^2\,\sigma_P = i\,h\,\sigma_A$$

where $h = \sqrt{h^2}$ and $\sigma_A$ is the additive genetic standard deviation. For a normally distributed trait, $i$ depends on the proportion $P$ of the population selected. Examples are approximately $i \approx 0.80$ for the top 50 percent, $i \approx 1.40$ for the top 20 percent, $i \approx 1.76$ for the top 10 percent, and $i \approx 2.06$ for the top 5 percent.

**Example**

For a trait with $\sigma_P = 10$ units and $h^2 = 0.30$, selecting the top 10 percent ($i = 1.76$) gives:

$$R = 1.76 \times 0.30 \times 10 \approx 5.3 \text{ units per generation}$$

#### Cumulative Response Over Generations

If heritability and selection intensity stay constant, the cumulative response after $t$ generations is approximately linear:

$$\Delta \bar{z}_t \approx t \cdot i\,h^2\,\sigma_P$$

In real programs, response eventually slows as additive variance is depleted, as alleles approach fixation, or as negative correlated responses reduce fitness [Inference regarding the timing of plateaus in specific programs].

```python
import numpy as np

def selection_response(mean, sd, h2, top_fraction, generations, seed=0):
    """
    Simulate truncation selection on a polygenic trait.
    Each generation: select top fraction, then offspring mean shifts by h2 * S.
    Phenotypic SD is held constant (simplifying assumption).
    """
    from scipy.stats import norm
    # Standardized selection intensity for truncation selection
    z = norm.ppf(1 - top_fraction)
    i = norm.pdf(z) / top_fraction
    means = [mean]
    for _ in range(generations):
        S = i * sd
        R = h2 * S
        means.append(means[-1] + R)
    return i, np.array(means)

i, means = selection_response(mean=100.0, sd=10.0, h2=0.30,
                              top_fraction=0.10, generations=10)
print(f"Selection intensity i = {i:.2f}")
for g in [0, 1, 5, 10]:
    print(f"Generation {g:2d}: mean = {means[g]:.1f}")
```

**Output**

```text
Selection intensity i = 1.75
Generation  0: mean = 100.0
Generation  1: mean = 105.3
Generation  5: mean = 126.3
Generation 10: mean = 152.6
```

Interpretation: with constant parameters the mean rises by about 5.3 units per generation. Real populations show diminishing returns as variance is consumed, so this linear projection should be treated as a short-term approximation. Output values may differ slightly by library version.

#### Estimating Heritability

Realized heritability can be estimated from a selection experiment:

$$h^2_{\text{realized}} = \frac{R}{S}$$

**Example**

Mean seed oil content in a maize population is 4.5 percent. Selected parents average 6.5 percent, and the offspring average 5.1 percent. Then $S = 2.0$, $R = 0.6$, and $h^2_{\text{realized}} = 0.6/2.0 = 0.30$.

Other methods include parent–offspring regression, in which the slope of offspring phenotype on mid-parent phenotype estimates $h^2$, and the analysis of variance of half-sib or full-sib families.

#### The Multivariate Breeder's Equation

When several traits are selected simultaneously, the response is predicted by the Lande equation:

$$\Delta \bar{\mathbf{z}} = \mathbf{G}\,\mathbf{P}^{-1}\,\mathbf{S} = \mathbf{G}\,\boldsymbol{\beta}$$

where $\mathbf{G}$ is the additive genetic variance–covariance matrix, $\mathbf{P}$ is the phenotypic variance–covariance matrix, $\mathbf{S}$ is the vector of selection differentials, and $\boldsymbol{\beta}$ is the vector of selection gradients. Genetic correlations (off-diagonal elements of $\mathbf{G}$) cause **correlated responses**, in which selection on one trait changes others. Correlated responses explain why breeding for one trait can inadvertently alter others.

---

### Long-Term Selection Experiments

Controlled experiments provide direct, replicated evidence of sustained response to selection.

| Experiment | Organism and Trait | Duration | Result |
| --- | --- | --- | --- |
| **Illinois Long-Term Selection Experiment** | Maize, kernel oil and protein concentration (begun 1896) | More than 100 generations | Oil and protein content shifted far beyond the starting range, and lines selected for high content continued to respond with little sign of exhausted variance. Reverse-selected lines approached lower limits |
| **Drosophila bristle number** | Fruit flies selected for abdominal or sternopleural bristle number | Dozens of generations | Rapid response to selection, with some lines hitting plateaus or lethality |
| **Selection for body size in mice** | House mice for body weight | Dozens of generations | Large changes in body mass, with correlated changes in fertility and physiology |
| **Belyaev's farm-fox experiment** | Silver foxes selected for tameness (from 1959) | More than 50 generations | Tame behavior and correlated changes such as floppy ears, curly tails, piebald coats, and altered reproductive timing |
| **Broiler chicken growth** | Domestic chickens selected for rapid growth | Several decades | Market weight at a given age has increased several-fold relative to 1950s lines, according to comparisons with archived control lines [Inference regarding the exact multiples] |
| **Virginia body weight lines** | Chickens selected for high or low 56-day body weight (from 1957) | More than 60 generations | Large divergence between lines, with continued response and identification of numerous contributing loci |
| **Dairy cattle milk yield** | Holstein cattle | Several decades | Average milk yield per cow has more than doubled in many countries since the mid-20th century, owing to selection together with improved management and nutrition |
| **Experimental evolution with *Drosophila* and mice for activity or longevity** | Wheel-running mice; late-reproduction flies | Dozens of generations | Heritable changes in activity, aging, and physiology |

#### Mechanisms Sustaining Long-Term Response

Selection experiments tend to show continued response over many generations. This is because:

- Many loci of small effect contribute to quantitative traits, so variance is not quickly exhausted.
- New mutations contribute additive variance each generation (mutational variance).
- Recombination releases hidden variation by breaking up genetic associations.
- Alleles of modest effect are gradually pushed toward fixation, while rare alleles contribute until they are lost.

The Illinois maize experiment is often cited for showing that sustained selection continues to find response far outside the original range of the population.

---

### Domestication of Animals

#### Dogs

Dogs (*Canis lupus familiaris*) descend from gray wolves (*Canis lupus*) and are the earliest known domesticated animal, with the timing and location of domestication still debated, and estimates ranging from roughly 15,000 to more than 30,000 years ago [Unverified for exact timing and place]. Selective breeding for work (herding, hunting, guarding), appearance, and temperament has produced roughly 350 to 400 recognized breeds, with body mass ranging from about 1 kg to over 90 kg.

| Observation | Explanation |
| --- | --- |
| **Extreme size variation** | A small number of loci account for much of body-size variation, including a variant of *IGF1* strongly associated with small size and the *HMGA2* and *STC2* loci [Inference regarding the full set of loci] |
| **Skull shape (brachycephaly)** | Associated with variants in genes such as *SMOC2* and *BMP3*, with health trade-offs such as airway obstruction |
| **Coat features** | Variants in *FGF5* (long hair), *RSPO2* (facial furnishings), and *KRT71* (curly coat) account for much of the variation among coat types |
| **Digestive adaptation to starch** | Increased copy number of the amylase gene *AMY2B* in many dogs compared with wolves, associated with starch-rich diets |
| **Breed structure** | Modern breeds have a closed stud-book structure, which creates strong population bottlenecks and high levels of inbreeding in many breeds |
| **Health consequences** | Many breeds have elevated frequencies of particular genetic disorders because of founder effects and popular sire effects |

#### Cattle, Sheep, Pigs, and Poultry

| Species | Wild Ancestor | Selected Traits | Examples of Change |
| --- | --- | --- | --- |
| **Cattle** | Aurochs (*Bos primigenius*), extinct | Milk yield, meat quality, docility, hornlessness | Dairy breeds like Holstein with very high milk yields. A hornless (polled) allele has been mapped to a genomic duplication or related variants in some breeds [Inference regarding the exact variant per breed] |
| **Sheep** | Mouflon (*Ovis* species) | Wool, meat, milk | Fine-wool breeds such as Merino. Variants in genes such as *MSTN* (myostatin) are linked to muscularity in some breeds |
| **Pigs** | Wild boar (*Sus scrofa*) | Growth rate, leanness, litter size | Variant in *IGF2* associated with muscle growth, and variants in *MC1R* for coat color |
| **Chickens** | Red junglefowl (*Gallus gallus*) | Egg production, meat yield, plumage | Egg laying increased from a few dozen per year in ancestors to approximately 300 per year in commercial layers [Inference regarding exact figures]. A mutation in the *TSHR* gene is associated with loss of seasonal breeding and is widely shared among domestic chickens |
| **Horses** | Wild horse lineages | Speed, strength, size, gait | Variants in *DMRT3* alter gait patterns in some breeds |
| **Rabbits** | European wild rabbit (*Oryctolagus cuniculus*) | Fur, meat, size | Hundreds of breeds and strong differences in coat and body form |

#### Domestication Syndrome

Many domesticated mammals share a suite of traits relative to wild ancestors, often called **domestication syndrome**:

- Increased tameness and reduced fear response
- Floppy ears, shorter or curly tails, and shortened snouts
- Patches of depigmented fur or piebald coats
- Smaller brain size relative to body size in many species
- Earlier or more frequent reproductive cycles
- Altered adrenal and stress hormone physiology

One hypothesis is that selection for tameness reduces the number or function of **neural crest cells** during development, which have wide-ranging roles in forming pigment cells, cartilage, and adrenal tissue. This **neural crest hypothesis** (Wilkins, Wrangham, and Fitch, 2014) predicts that selection on a single behavioral trait would produce correlated changes in many tissues. The hypothesis is influential but contested, and data in support of it are mixed [Inference regarding its generality].

```mermaid
flowchart TD
    A["Selection for tameness (reduced fear and aggression)"]
    A --> B["Altered neural crest cell development or function (hypothesis)"]
    B --> C["Reduced adrenal stress response"]
    B --> D["Pigmentation changes: white patches"]
    B --> E["Craniofacial changes: shorter snout, smaller teeth"]
    B --> F["Cartilage changes: floppy ears, curly tail"]
    B --> G["Reproductive and behavioral shifts"]
    C --> H["Domestication syndrome"]
    D --> H
    E --> H
    F --> H
    G --> H
```

---

### Domestication of Plants

#### Domestication Traits

Crop plants differ from wild relatives in a characteristic set of traits, called the **domestication syndrome** in plants:

| Trait | Wild Plant | Domesticated Plant |
| --- | --- | --- |
| **Seed dispersal** | Seeds shatter or drop readily (non-shattering is rare) | Seeds remain on the plant until harvest (non-shattering) |
| **Seed dormancy** | Strong dormancy, staggered germination | Reduced dormancy, uniform germination |
| **Seed or fruit size** | Small | Larger |
| **Branching** | Many branches | Fewer branches, often one dominant stem |
| **Bitter or toxic compounds** | Often present as defenses | Reduced in many crops |
| **Flowering time** | Responds to seasonal cues | Adjusted to local growing seasons |
| **Pollination and mating system** | Often outcrossing | Sometimes shifted to selfing, or vegetative propagation |

#### Maize from Teosinte

Maize (*Zea mays* subsp. *mays*) was domesticated from the Mexican grass teosinte (*Zea mays* subsp. *parviglumis*), with evidence pointing to the Balsas River region of southwestern Mexico and a time depth of roughly 9,000 years [Inference regarding precise dates and locations]. The difference in form between the two is dramatic: teosinte has many branches and ears with a few hard-cased kernels, whereas maize has a single main stalk and large ears with hundreds of exposed kernels.

| Gene | Effect of Domesticated Allele |
| --- | --- |
| ***tb1* (*teosinte branched1*)** | Increased expression suppresses branching, creating the single-stalk form. A regulatory change involving a transposable element insertion upstream of the gene is associated with this effect |
| ***tga1* (*teosinte glume architecture1*)** | A change in this gene reduces the hard fruitcase around kernels, so that the kernels are exposed |
| ***zagl1*, *sh1*** | Associated with reduced seed shattering |
| ***ZmCCT* and *ZCN8*** | Associated with flowering time and adaptation to temperate latitudes |

Studies suggest that a small number of major-effect loci, together with many small-effect loci, underlie the major differences between maize and teosinte. The relative importance of each is under continued study.

#### Wild Mustard (*Brassica oleracea*)

A single species of wild cabbage has been shaped by selection of different plant parts into several familiar vegetables:

| Crop | Part Emphasized |
| --- | --- |
| **Cabbage** | Terminal leaf bud |
| **Kale and collard greens** | Leaves |
| **Kohlrabi** | Stem |
| **Broccoli** | Flower clusters and stalks |
| **Cauliflower** | Sterile flower clusters |
| **Brussels sprouts** | Lateral buds |
| **Kai-lan (Chinese broccoli)** | Stems and flower buds |

This is a classic demonstration of how selection on different variants of a single species can produce striking morphological diversity. The several forms are interfertile, and they share the same genome with different gene expression patterns and allele differences affecting developmental regulators.

#### Other Crops

| Crop | Ancestor | Notable Selected Changes |
| --- | --- | --- |
| **Wheat** | Wild emmer and *Aegilops* species (through allopolyploidy) | Non-brittle rachis (*Br* genes), free-threshing grains (*Q* gene), polyploid genome |
| **Rice** | Wild rice (*Oryza rufipogon*) | Non-shattering (*sh4*), loss of awns, reduced pigmentation of the pericarp (*Rc*), larger grain |
| **Tomato** | Wild tomato (*Solanum pimpinellifolium*) | Much larger fruit through changes in loci such as *fw2.2* and *lc/fas* |
| **Banana** | Wild banana species | Seedless (parthenocarpic) triploid cultivars propagated vegetatively |
| **Domestic apple** | *Malus sieversii* (Central Asia) with some contributions from other species | Larger and sweeter fruit, variation in texture and color |
| **Potato** | Wild South American *Solanum* species | Tuber formation and size, reduced glycoalkaloids |
| **Domestic soybean** | Wild soybean (*Glycine soja*) | Seed size, reduced pod shattering, determinate growth in some cultivars |

---

### Genetic Mechanisms Behind Artificial Selection

#### Standing Variation vs. New Mutation

Most early domestication likely acted on **standing genetic variation** already present in wild populations, as in the case of non-shattering alleles that occur at low frequency in wild stands. Some key traits trace to **de novo mutations** that arose after the start of cultivation. Modern programs also introduce variation through wide crosses and induced mutation (mutation breeding using radiation or chemicals) and, more recently, genome editing.

#### Selective Sweeps and Genomic Signatures

Strong artificial selection leaves distinctive signatures in genomes:

| Signature | Description |
| --- | --- |
| **Selective sweep** | Beneficial alleles rise quickly in frequency, reducing nearby variation |
| **Elevated $F_{ST}$ between breeds or varieties** | Regions under divergent selection show high differentiation |
| **Reduced diversity in domesticates compared with wild relatives** | Reflects bottlenecks and strong selection |
| **Long runs of homozygosity** | Common in highly inbred breeds |
| **Linkage disequilibrium around selected loci** | Extended haplotype structure |

#### The Domestication Bottleneck and the "Cost of Domestication"

Domestication usually involves a **bottleneck**, because only a limited number of individuals contributed to the initial domesticated population. Combined with later strong selection, this decreases genetic diversity. The **cost of domestication** hypothesis proposes that domesticates carry a higher burden of mildly deleterious variants than their wild relatives, because bottlenecks reduce the efficacy of purifying selection. Evidence has been reported in dogs, horses, rice, and others, with the magnitude varying among taxa [Inference regarding generality].

Under drift, heterozygosity declines in a small population as:

$$H_t = H_0\left(1 - \frac{1}{2N_e}\right)^t$$

**Example**

A breed founded with an effective size of $N_e = 25$ loses heterozygosity over time. Starting at $H_0 = 0.40$, after $t = 50$ generations:

$$H_{50} = 0.40\,(1 - 1/50)^{50} = 0.40 \times (0.98)^{50} \approx 0.40 \times 0.364 \approx 0.15$$

About 64 percent of the original heterozygosity has been lost, which illustrates why closed breeds with few founders have limited genetic diversity.

---

### Inbreeding, Linebreeding, and Heterosis

#### Inbreeding Coefficient

The **inbreeding coefficient** $F$ measures the probability that two alleles at a locus are identical by descent. For offspring of a mating between two individuals related through a common ancestor, $F$ can be computed from the pedigree. In a population of effective size $N_e$ mating randomly, the rate of increase in inbreeding per generation is approximately:

$$\Delta F \approx \frac{1}{2N_e}$$

Fitness traits typically decline as $F$ increases (**inbreeding depression**), which is attributed mainly to increased expression of deleterious recessive alleles.

**Example**

A brother–sister (full-sib) mating produces offspring with $F = 0.25$. A first-cousin mating gives $F = 0.0625$. Breeders often aim to keep the rate of inbreeding below about 1 percent per generation to limit loss of diversity and fitness [Inference regarding recommended thresholds, which vary among guidelines].

#### Hybrid Vigor (Heterosis)

Crossing inbred lines frequently produces offspring that outperform both parents for traits such as yield, a phenomenon called **heterosis**. Hybrid maize, developed in the early 20th century, is a major example. It increased yields substantially and is now the standard in many regions. The leading explanations are **dominance** (hybrids mask deleterious recessive alleles from each parent) and **overdominance** or pseudo-overdominance (heterozygotes outperform homozygotes at some loci). The relative contribution of each is still debated.

```mermaid
flowchart TD
    A["Open-pollinated variety"]
    A --> B["Self-pollinate for several generations: inbred line 1"]
    A --> C["Self-pollinate for several generations: inbred line 2"]
    B --> D["Inbreeding depression: low vigor and yield"]
    C --> D
    B --> E["Cross inbred line 1 x inbred line 2"]
    C --> E
    E --> F["F1 hybrid: heterosis, high uniformity and yield"]
    F --> G["Farmers buy new F1 seed each season"]
```

---

### Selection Methods in Breeding Programs

| Method | Description | Typical Use |
| --- | --- | --- |
| **Mass selection** | Select the best individuals by phenotype and interbreed them | Simple traits, landraces, early domestication |
| **Individual or pedigree selection** | Use records of relatives to choose parents | Livestock and crops with pedigrees |
| **Family selection** | Select entire families based on their average performance | Traits with low heritability |
| **Progeny testing** | Evaluate a candidate parent by the performance of its offspring | Dairy sires, since milk traits cannot be measured in males |
| **Recurrent selection** | Repeated cycles of selection and recombination | Population improvement in crops |
| **Backcrossing** | Repeated crossing of a hybrid to a recurrent parent to introgress a particular allele | Moving a disease-resistance gene into an elite cultivar |
| **Marker-assisted selection (MAS)** | Use DNA markers linked to major-effect loci | Traits controlled by a few known loci |
| **Genomic selection** | Predict breeding values using genome-wide markers | Polygenic traits, now standard in dairy cattle and increasingly in crops |
| **Genome editing** | Targeted changes with tools such as CRISPR–Cas9 | Introduce or remove specific alleles, with regulatory status varying by country |

#### Estimated Breeding Values

Animal breeders predict an individual's genetic merit using **estimated breeding values (EBVs)**, often derived by best linear unbiased prediction (BLUP). The basic idea is that an individual's breeding value is twice the expected deviation of its offspring from the population mean, since it transmits half its genes to each offspring. A simple prediction from the individual's own phenotype is:

$$\hat{A} = h^2 (P - \bar{P})$$

**Example**

A bull's phenotype for a trait is 30 units above the herd mean $\bar{P}$, and $h^2 = 0.25$. Then $\hat{A} = 0.25 \times 30 = 7.5$ units. Using information from relatives and offspring improves accuracy considerably.

#### Genomic Selection Sketch

Genomic selection fits a model of the form:

$$y_i = \mu + \sum_{j=1}^{m} x_{ij}\,\beta_j + \epsilon_i$$

where $y_i$ is the phenotype of individual $i$, $x_{ij}$ is the genotype at marker $j$, $\beta_j$ is the marker effect, and $\epsilon_i$ is residual error. Effects are estimated in a training population with both genotypes and phenotypes, and then used to predict breeding values for candidates that have only genotypes.

```python
import numpy as np

rng = np.random.default_rng(42)
n_train, n_test, n_markers = 400, 100, 500

# Simulate marker genotypes coded 0/1/2
X = rng.binomial(2, 0.5, size=(n_train + n_test, n_markers)).astype(float)
X -= X.mean(axis=0)

# True marker effects: a few have larger effects
beta = rng.normal(0, 0.05, n_markers)
beta[:10] += rng.normal(0, 0.5, 10)

g = X @ beta                                  # true genetic values
y = g + rng.normal(0, g.std() * 1.2, g.shape) # phenotype with noise (h2 ~ 0.4)

Xtr, ytr = X[:n_train], y[:n_train]
Xte, gte = X[n_train:], g[n_train:]

# Ridge regression (equivalent to RR-BLUP with a chosen penalty)
lam = 200.0
beta_hat = np.linalg.solve(Xtr.T @ Xtr + lam * np.eye(n_markers),
                           Xtr.T @ (ytr - ytr.mean()))
pred = Xte @ beta_hat

acc = np.corrcoef(pred, gte)[0, 1]
print(f"Prediction accuracy (correlation with true genetic value): {acc:.2f}")
```

**Output**

```text
Prediction accuracy (correlation with true genetic value): 0.6x
```

Interpretation: the exact value depends on the random seed, penalty, and library version, and is shown here as an approximate range. Prediction accuracy generally improves with a larger training population, higher heritability, and closer relationship between training and candidate individuals.

---

### Trade-offs, Correlated Responses, and Consequences

Artificial selection often produces unintended consequences, which illustrates that traits are genetically connected and that selection for one aspect of performance can affect others.

| Case | Selected Trait | Correlated or Adverse Effect |
| --- | --- | --- |
| **Broiler chickens** | Rapid growth and breast muscle | Leg problems, cardiovascular stress, and metabolic disorders |
| **High-yield dairy cattle** | Milk production | Reduced fertility and increased risk of mastitis and metabolic disease, requiring balanced breeding goals |
| **Brachycephalic dog breeds** | Flattened face | Breathing difficulty, eye and dental problems |
| **Pug and bulldog** | Compact body and large head | Difficulties with natural birth in some breeds |
| **Belgian Blue cattle** | Muscularity via a loss-of-function *MSTN* variant | Calving difficulty |
| **Turkeys** | Very large breast | Inability to mate naturally in some commercial lines |
| **Modern wheat and rice** | Short stature (semi-dwarf genes in the Green Revolution) | Increased yield and lodging resistance, but dependence on fertilizer and potentially reduced resilience in some conditions [Inference regarding trade-offs] |
| **Monoculture crops** | Genetic uniformity | Vulnerability to disease epidemics. The 1970 US southern corn leaf blight epidemic affected maize carrying a common cytoplasmic male-sterility trait |
| **Seedless fruits** | Seedlessness | Reliance on vegetative propagation, with limited genetic diversity (for example the Cavendish banana's vulnerability to Panama disease) |

These cases support an evolutionary point: traits are products of integrated genetic and developmental systems, and strong selection on one aspect can shift others. This also illustrates a central difference between artificial and natural selection, because selection by breeders can favor traits that would reduce fitness in a natural setting.

---

### Artificial Selection and the Evidence for Evolution

#### What It Demonstrates

| Principle | Demonstration |
| --- | --- |
| **Heritable variation exists in populations** | Breeders always find variation for traits of interest, and responses to selection confirm that variation is heritable |
| **Selection produces cumulative change** | Long-term experiments show continued response over many generations |
| **Large morphological differences can arise within one species over short times** | Dog breeds, pigeon breeds, and *Brassica oleracea* crops |
| **Developmental genes are targets of selection** | *tb1* in maize, *Pitx1* and *Tbx5* in pigeons, and *BMP* pathway variants in beak size |
| **Correlated traits reflect genetic and developmental connections** | Domestication syndrome and correlated responses in the fox experiment |
| **Genetic changes can be mapped** | Genome scans identify sweeps and loci that distinguish breeds from wild ancestors |
| **Reproductive isolation is not required for large phenotypic divergence** | Dog breeds remain interfertile despite wide differences |

#### What It Does Not, by Itself, Demonstrate

Artificial selection operates over relatively short periods and usually within a single interbreeding species. It shows that the mechanism of selection on heritable variation can produce large phenotypic divergence, but it does not alone demonstrate the origin of new species or higher taxa. Evidence for those scales comes from the fossil record, comparative anatomy, molecular data, biogeography, and observed speciation events. Artificial selection is therefore one of several converging lines of evidence.

**Key Points**

- Artificial selection supports the plausibility and mechanics of selection-driven change.
- Its analogy with natural selection is strongest for the mechanism (heritable variation plus selective reproduction) and weaker for the pace, direction, and constraint of change in natural populations.

---

### Responses to Common Objections

| Objection | Response |
| --- | --- |
| "Artificial selection requires an intelligent breeder, so it does not show that undirected processes can do the same." | The analogy concerns the **mechanism**: variation that is heritable plus differential reproduction yields cumulative change. In nature the environment provides the differential reproduction. Experimental evolution and field studies (for example in bacteria, finches, and guppies) show natural selection operating without human choice |
| "Breeds still belong to the same species, so nothing new has evolved." | Breeds differ in many heritable traits and genes, so evolution (change in allele frequency and phenotype) has occurred. Speciation is a separate question, and the same processes plus geographic or ecological isolation produce reproductive barriers, as documented in the speciation literature |
| "Domestic breeds revert to wild type when released." | Some traits may be disfavored in the wild, so selection can shift populations back toward wild-type values, but feral populations, such as feral pigs and dogs, often retain many domestic traits and may evolve in new directions. Reversion is not a precise return to the ancestral state |
| "Artificial selection reaches limits, so it cannot continue indefinitely." | Many programs show plateaus in some traits, but long-term experiments such as the Illinois maize study show continued response for over a century, and new mutations continue to supply variation. Limits arise from physiological constraints, loss of variance, and fitness trade-offs |
| "Selection reduces variation, so it cannot generate novelty." | Selection can reduce variation at the loci under selection, but mutation, recombination, and introgression renew variation. Novel phenotypes, such as extreme coat forms or new metabolic phenotypes, arise from new combinations and new mutations |

---

### Ethical, Ecological, and Practical Considerations

| Area | Consideration |
| --- | --- |
| **Animal welfare** | Breeding for extreme traits can cause health problems, which has led to breed standard revisions and welfare-focused breeding goals |
| **Biodiversity** | Loss of traditional landraces and rare breeds reduces genetic resources that may be needed for future adaptation. Gene banks and seed banks conserve this diversity |
| **Food security** | Genetic uniformity increases vulnerability to pests, diseases, and climate change |
| **Gene flow to wild relatives** | Crop genes can transfer to wild relatives through hybridization, with possible ecological consequences |
| **Evolution of pest resistance** | Intensive use of crops with built-in resistance (for example Bt crops) selects for resistant pests, which is managed using refuges and rotations |
| **Genome editing** | Offers precision, with debates about regulation, safety, and equity [Inference regarding future policy] |

---

### Limitations of the Analogy and Caveats

| Issue | Explanation |
| --- | --- |
| **Intentional vs. unintentional selection** | Many domestic traits arose through unconscious selection or as correlated responses, so "intent" does not describe every case |
| **Strength of selection** | Breeders often apply very strong selection by using few parents, which can exceed typical natural selection intensities |
| **Protected environments** | Domesticates are shielded from many natural selective pressures, so traits that persist under human care may be harmful in the wild |
| **Population structure** | Closed breeds are small, inbred populations, which differ from large natural populations |
| **Time depth** | Domestication is recent (about 10,000 to 30,000 years or less) compared with the timescales of speciation and macroevolution |
| **Heritability changes** | Heritability is population- and environment-specific, so estimates cannot be applied automatically to other populations or environments |
| **Environmental contributions to improvement** | Gains in yield in crops and livestock include contributions from management, nutrition, and agronomy, not only genetics |

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Artificial selection creates new variation." | Selection acts on variation produced by mutation and recombination. It changes frequencies of existing variants and, over time, favors new mutations that arise |
| "Natural and artificial selection are completely different processes." | They share the same logic and genetic basis and differ mainly in the source of the selective pressure |
| "Selective breeding is genetic engineering." | Selective breeding works with natural variation and reproduction, whereas genetic engineering directly modifies DNA, though both can alter allele frequencies in a lineage |
| "All dog breeds descend from different wild species." | All dog breeds descend from the gray wolf lineage and are interfertile |
| "Domestication only happened long ago." | Domestication and selective improvement continue, as with farmed fish (such as Atlantic salmon), new crops, and ongoing breeding programs |
| "Selection can produce any trait." | Selection depends on available genetic variation, developmental constraints, and trade-offs, so not every imaginable trait is attainable |
| "Hybrid vigor means hybrids are genetically superior in the long term." | Heterosis is largely lost in subsequent generations of hybrids because recombination breaks up favorable combinations, which is why hybrid seed is purchased anew each season |
| "Breeding for appearance only affects appearance." | Correlated responses and inbreeding often affect health, behavior, and fertility |

---

### Practice Problems

1. A flock of chickens has a mean body weight of 2.0 kg. Parents are selected with a mean weight of 2.6 kg. Heritability is $h^2 = 0.35$. Predict the mean weight of the next generation.
2. A trait has $\sigma_P = 8$ and $h^2 = 0.50$. The top 20 percent are selected ($i \approx 1.40$). Calculate the expected response per generation.
3. In a selection experiment, the population mean was 50, selected parents averaged 62, and the offspring averaged 54. Calculate the realized heritability.
4. A closed breed has $N_e = 40$. Calculate the expected rate of inbreeding per generation, and the heterozygosity remaining after 20 generations if $H_0 = 0.50$.
5. Explain why selection on one trait can cause a change in another, referring to genetic correlation.
6. Why does hybrid maize seed need to be purchased each season to preserve the full benefit of heterosis?
7. Compare two features that make artificial selection a useful analogy for natural selection and two features in which they differ.

**Solutions**

1. $S = 2.6 - 2.0 = 0.6$ kg. $R = 0.35 \times 0.6 = 0.21$ kg. Expected mean = $2.0 + 0.21 = 2.21$ kg.
2. $R = i\,h^2\,\sigma_P = 1.40 \times 0.50 \times 8 = 5.6$ units per generation.
3. $S = 62 - 50 = 12$ and $R = 54 - 50 = 4$. $h^2_{\text{realized}} = 4/12 \approx 0.33$.
4. $\Delta F \approx 1/(2 \times 40) = 0.0125$, or 1.25 percent per generation. $H_{20} = 0.50\,(1 - 1/80)^{20} = 0.50 \times (0.9875)^{20} \approx 0.50 \times 0.777 \approx 0.39$.
5. If the loci affecting two traits overlap (pleiotropy) or are in linkage disequilibrium, the traits have a nonzero genetic covariance. Selection that changes the first trait also shifts allele frequencies at loci that influence the second, producing a correlated response proportional to the genetic covariance (as expressed by the off-diagonal terms of $\mathbf{G}$ in the Lande equation).
6. Heterosis depends partly on heterozygosity at many loci between two inbred parental lines. In the next generation, segregation and recombination produce a mix of homozygous and heterozygous genotypes, so on average the hybrid advantage declines. Farmers who want the full F1 effect buy seed produced by crossing the parental inbred lines.
7. Similarities: both require heritable variation, and both involve differential reproduction that changes allele frequencies over generations. Differences: in artificial selection the selective agent is human preference, which can favor traits harmful in the wild, and breeders often apply stronger and more consistent selection than occurs in most natural populations.

---

### Conclusion

Artificial selection shows that populations contain abundant heritable variation, that selective reproduction produces cumulative and often rapid change, and that striking diversity can arise from a single ancestral population. Darwin used this evidence as the starting point for his argument for natural selection, and modern quantitative genetics and genomics have turned that analogy into a rigorous, predictive science. The breeder's equation forecasts short-term response, long-term experiments document continued change over more than a century, and genomic studies identify the developmental and regulatory genes that mediate changes such as the maize ear, dog size, and pigeon plumage. Correlated responses, inbreeding depression, and loss of diversity illustrate the constraints and costs of strong selection. Although artificial selection does not by itself demonstrate speciation or macroevolution, it validates the core mechanism of evolution by selection and complements fossil, anatomical, developmental, molecular, biogeographic, and observational evidence in supporting Darwinian theory.

**Related Topics**

- Natural selection and fitness
- Quantitative genetics and heritability
- Domestication genomics and the domestication syndrome
- Inbreeding, heterosis, and conservation genetics
- Genomic selection and genome editing
- Experimental evolution and observed adaptation
- Darwin's pigeons and *On the Origin of Species*
- Genetic drift and bottlenecks
- Crop origins and the Green Revolution
- Speciation mechanisms and reproductive isolation