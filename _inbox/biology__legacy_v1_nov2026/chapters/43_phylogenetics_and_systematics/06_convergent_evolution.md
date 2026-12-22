## Convergent Evolution


### Overview and Scope

**Convergent evolution** is the independent evolution of similar traits in lineages that do not share those traits by descent from a common ancestor. The similarity arises because separate lineages respond to comparable selective pressures, functional demands, or ecological conditions, and not because the trait was inherited from an ancestor that already had it. The resulting similar structures are **analogous**, and the resulting similarity is a form of **homoplasy**.

Convergence is one of the most powerful lines of evidence that natural selection shapes organisms in predictable ways. When unrelated lineages arrive at comparable solutions to the same problem, the repeated outcome suggests that selection, physical laws, and developmental constraints jointly limit the range of effective forms.

For phylogenetics, convergence is also a hazard. A convergent character can look like a **synapomorphy** (a shared derived character) and wrongly unite unrelated taxa unless it is tested against other independent evidence.

**Key Points**

- Convergence yields similar traits from **different ancestral starting points**, whereas parallelism yields similar traits from **similar starting points**. The boundary between the two is a matter of degree.
- Convergence can occur at several levels: whole-organism form, organs, tissues, cell types, physiological pathways, behavior, proteins, and individual nucleotide or amino-acid sites.
- Phylogenetic methods detect convergence as **homoplasy**: extra character-state changes on a tree beyond the minimum.
- Similar phenotypes can arise from different genes (different genetic routes) or from the same genes (convergent or parallel molecular evolution).
- Convergence is not evidence of a tendency toward a goal. It reflects repeated selection on available variation.

### Terminology and Related Concepts

| Term | Definition | Example |
| --- | --- | --- |
| **Convergence** | Independent evolution of similar traits in lineages with different ancestral conditions | Camera eyes of vertebrates and cephalopods |
| **Parallelism (parallel evolution)** | Independent evolution of similar traits in related lineages from a similar ancestral condition, often through similar developmental or genetic routes | Repeated loss of pelvic spines in freshwater stickleback populations |
| **Homoplasy** | Umbrella term for similarity not due to inheritance from a common ancestor: convergence, parallelism, and reversal | Any character requiring extra steps on a tree |
| **Reversal** | Return to an ancestral character state | Secondary loss of a derived structure that restores the ancestral condition |
| **Analogy** | Similarity of function or form in structures with independent origins | Wings of insects and birds |
| **Homology** | Similarity due to inheritance from a common ancestor | Tetrapod forelimb bones |
| **Hemiplasy** | Apparent homoplasy on a species tree caused by a single origin on a gene tree that conflicts with the species tree | Trait that arose once on a discordant gene tree but appears to have arisen several times on the species tree |
| **Ecomorph** | A set of species sharing morphology and ecological role, often as a result of convergence | Anolis lizard ecomorphs on Caribbean islands |
| **Convergent evolution at the molecular level** | Independent substitution to the same state at a site or independent evolution of similar sequences or functions | Similar amino-acid changes in unrelated lineages |
| **Evolutionary replication** | Repeated independent evolution of the same outcome, treated as a natural experiment | Replicate cichlid radiations in separate African lakes |

#### Convergence Versus Parallelism

The two are often distinguished by how similar the ancestors were and by how similar the developmental or genetic routes were.

| Feature | Convergence | Parallelism |
| --- | --- | --- |
| Ancestral condition | Different | Similar |
| Relatedness of lineages | Usually distantly related | Usually closely related |
| Developmental route | Often different | Often the same |
| Genetic basis | Often different genes or pathways | Often the same gene or pathway |
| Example | Streamlined bodies in sharks and dolphins | Pelvic reduction through *Pitx1* regulatory changes in sticklebacks |

Many authors treat the two as ends of a continuum, and some do not separate them (Wake, 1991; Arendt & Reznick, 2008). Whether an example is called convergence or parallelism can depend on the level of analysis, since lineages can be convergent in phenotype while being parallel in the genes involved.

### Causes and Mechanisms

#### Similar Selective Pressures

Shared environments or lifestyles favor similar functional solutions. Examples include aquatic locomotion (streamlining and fins), flight (lift-generating surfaces), aridity (water storage and reduced leaf area), and burrowing (robust forelimbs and reduced eyes).

#### Physical and Engineering Constraints

Laws of physics restrict effective designs. Hydrodynamics favors fusiform bodies for fast swimming, aerodynamics limits wing forms, optics constrains lens and retina design, and biomechanics constrains lever systems.

#### Developmental and Genetic Constraints

A limited number of developmental routes can produce a given phenotype, so related lineages often reuse the same routes. Certain genes act as **hotspots** for repeated adaptation because mutations in them have large, relatively safe phenotypic effects. Examples include:

- ***Mc1r*** (melanocortin-1 receptor): repeated evolution of pigmentation in mammals, birds, and reptiles (Hoekstra et al., 2006; Manceau et al., 2010).
- ***Pitx1***: pelvic reduction in stickleback populations (Chan et al., 2010).
- ***optix***: wing-pattern variation in *Heliconius* butterflies and other butterflies (Reed et al., 2011).
- ***Eda***: lateral plate reduction in sticklebacks.
- ***Opsin* genes**: repeated spectral tuning of visual pigments.

The reuse of the same genes in separate lineages has been described as a feature of "genetic hotspots" and "predictability in evolution" (Stern & Orgogozo, 2008; Martin & Orgogozo, 2013). The extent of such predictability varies by trait and taxon.

#### Co-option and Redeployment

Existing genes and pathways can be recruited to new roles repeatedly. Convergent evolution of function can use the same ancestral toolkit in different lineages, which gives rise to **deep homology** of regulatory components beneath analogous structures.

#### Chance and Limited Character States

For characters with few possible states, such as the four nucleotides at a DNA site, similarity can arise by chance. With four states, random sequences are expected to match at about one in four sites. Chance convergence in sequence data therefore contributes to homoplasy, and phylogenetic models treat it explicitly.

#### Mechanism Overview

```mermaid
flowchart TD
    A["Distinct ancestral lineages"] --> B["Similar environmental challenge or niche"]
    B --> C["Natural selection on available variation"]
    D["Physical laws and developmental constraints"] --> C
    C --> E["Independent evolution of similar traits"]
    E --> F["Convergence: different genetic or developmental routes"]
    E --> G["Parallelism: same genes or pathways reused"]
    F --> H["Analogous structures, homoplasy on a tree"]
    G --> H
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 330" width="660" height="330" role="img" aria-labelledby="conv-title">
<title id="conv-title">Convergence on a Phylogeny (svg_diagram)</title>
<rect x="0" y="0" width="660" height="330" fill="#ffffff" />
<text x="330" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Convergence on a Phylogeny (svg_diagram)</text>
<g stroke="#1f4e79" stroke-width="3" fill="none" stroke-linecap="round">
<line x1="30" y1="170" x2="80" y2="170" />
<line x1="80" y1="100" x2="80" y2="240" />
<line x1="80" y1="100" x2="180" y2="100" />
<line x1="180" y1="70" x2="180" y2="130" />
<line x1="180" y1="70" x2="330" y2="70" />
<line x1="180" y1="130" x2="330" y2="130" />
<line x1="80" y1="240" x2="180" y2="240" />
<line x1="180" y1="210" x2="180" y2="270" />
<line x1="180" y1="210" x2="330" y2="210" />
<line x1="180" y1="270" x2="330" y2="270" />
</g>
<g fill="#c0392b">
<circle cx="330" cy="70" r="7" />
<circle cx="330" cy="210" r="7" />
</g>
<g fill="#1f4e79">
<circle cx="330" cy="130" r="5" />
<circle cx="330" cy="270" r="5" />
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<text x="345" y="75">Taxon A (trait present)</text>
<text x="345" y="135">Taxon B (trait absent)</text>
<text x="345" y="215">Taxon C (trait present)</text>
<text x="345" y="275">Taxon D (trait absent)</text>
<text x="30" y="160" font-size="12">Root</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#333333">
<text x="120" y="304">Red dots mark taxa with the same trait, which evolved independently in two clades</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#c0392b" font-weight="bold">
<text x="500" y="150">Trait is present in A and C,</text>
<text x="500" y="168">but A and C are not sister taxa:</text>
<text x="500" y="186">two independent origins</text>
</g>
</svg>

### Classic Examples

#### Examples at the Organismal and Organ Level

| Trait | Lineages | Notes |
| --- | --- | --- |
| **Flight (wings)** | Insects, pterosaurs, birds, bats | Four independent origins of powered flight. Wings of pterosaurs, birds, and bats are modified tetrapod forelimbs (homologous as forelimbs), but the wing as a flight organ is independently derived. Insect wings are not modified limbs |
| **Streamlined bodies and fins or flippers** | Sharks, ichthyosaurs, dolphins, penguins (for underwater flight) | Fluid dynamics favors fusiform shapes for fast swimming |
| **Camera-type eyes** | Vertebrates, cephalopods, some cubozoan jellyfish, some spiders and snails | Similar optical design with independent origins. The vertebrate retina is "inverted," while the cephalopod retina is not |
| **Succulence and spines** | Cacti (Americas) and many *Euphorbia* (Africa and Madagascar) | Adaptations to arid environments. Spines of cacti are modified leaves (areole-bearing), and anatomy differs from that of *Euphorbia* |
| **Marsupial and placental counterparts** | Thylacine and wolf, marsupial mole and golden mole, sugar glider and flying squirrel | Similar body forms in similar ecological roles on separate continents |
| **Anteater-like forms** | Giant anteater, pangolin, aardvark, echidna, numbat | Long snouts, sticky tongues, and strong claws, produced in at least five separate lineages |
| **Saber-toothed predators** | Placental cats (such as *Smilodon*), marsupial *Thylacosmilus*, and others | Elongated canines in separate carnivorous lineages |
| **Eusociality** | Ants, bees, wasps, termites, snapping shrimp, naked mole-rats | Multiple independent origins of cooperative breeding with reproductive division of labor |
| **Carnivorous plants** | Pitcher plants (several families), sundews, Venus flytrap | Insect-trapping structures evolved repeatedly in different plant lineages |
| **Parasitic plant habit** | Several lineages, such as dodder and mistletoes | Haustorial connections to host plants |
| **Echolocation** | Bats and toothed whales (and some other mammals and birds, such as oilbirds and swiftlets, with simpler forms) | Sophisticated biosonar evolved in separate lineages |
| **Venom** | Snakes, lizards, shrews, platypus, cone snails, spiders, scorpions, and others | Venom systems arose many times, and some toxin families were recruited independently |
| **Electric organs** | South American gymnotiform fishes and African mormyrid fishes | Convergence in electric organ discharge and electroreception, using modified muscle tissue |
| **Bioluminescence** | Many (at least 40 estimated independent origins) | Light production with differing chemistry (luciferins and luciferases) in different lineages |

#### Island and Ecological Replication

**Anolis lizards** on the four islands of the Greater Antilles have independently evolved a similar set of **ecomorphs** (such as trunk-ground, trunk-crown, grass-bush, twig, crown-giant, and trunk) specialized for different microhabitats. Within each island, ecomorphs differ in limb length, toe-pad size, and body size. Across islands, species of the same ecomorph are more similar to each other than to their closest relatives on the same island (Losos, 1998; Mahler et al., 2013). This repeated outcome is a major demonstration that selection can reliably produce ecological specialization.

**Cichlid fishes** in the African Great Lakes (Victoria, Malawi, Tanganyika) have independently evolved similar trophic specializations and body forms, such as specialized algae-scrapers, molluscivores, and piscivores. **Threespine sticklebacks** have repeatedly evolved freshwater forms with reduced armor and altered body shape after colonizing post-glacial lakes from marine ancestors.

**Cave-dwelling animals** across many taxa show repeated reduction or loss of eyes and pigmentation and enhancement of other senses. The Mexican tetra (*Astyanax mexicanus*) has several cave populations that evolved eye loss independently, and in some cases through different genetic changes (Protas et al., 2006).

#### Convergence in Plants

| Trait | Description |
| --- | --- |
| **C4 photosynthesis** | A carbon-concentrating pathway that reduces photorespiration. It has evolved independently in at least 60 lineages of flowering plants, including many grasses and some eudicots (Sage et al., 2011). Many origins recruited the same ancestral enzymes |
| **CAM photosynthesis** | Night-time carbon fixation for water conservation, evolved repeatedly in diverse plant families |
| **Succulent forms** | Water-storing tissues in leaves, stems, or roots |
| **Tree growth form** | Woody habit with secondary growth has evolved repeatedly |
| **Pollination syndromes** | Floral traits associated with hummingbird, bee, bat, or moth pollinators repeatedly evolve in unrelated plant groups |
| **Carnivory** | Pitfall, flypaper, snap, and suction traps arose in separate lineages |
| **Wind dispersal** | Winged or plumed seeds evolved many times |

#### Convergence in Microorganisms and at Cellular Level

- **Photosynthesis, nitrogen fixation, and multicellularity** arose or were acquired more than once in different microbial lineages. Multicellularity has evolved independently in animals, plants, fungi, algae, and several other lineages (Grosberg & Strathmann, 2007).
- **Antibiotic resistance** can evolve in parallel across bacterial populations through mutations in the same genes.
- **Experimental evolution**: in the long-term evolution experiment with *Escherichia coli* (Lenski and colleagues), twelve initially identical populations repeatedly showed similar changes, such as increased cell size and fitness gains, and parallel mutations in certain genes, though only one population evolved aerobic citrate utilization (Blount et al., 2008). This illustrates both repeatability and contingency.

### Molecular Convergence

#### Convergent Protein Function and Sequence

Similar functions can evolve in unrelated proteins (**convergence at the level of function**), or the same amino-acid substitutions can arise at corresponding sites in independent lineages (**convergence at the level of sequence**).

| Example | Description |
| --- | --- |
| **Antifreeze proteins** | Antarctic notothenioid fishes and Arctic cod evolved structurally different antifreeze proteins that perform the same function. Notothenioid antifreeze glycoproteins arose from a trypsinogen-like gene (Chen et al., 1997) |
| **Lysozyme in foregut fermenters** | Digestive lysozymes in ruminants and in leaf-eating monkeys (colobines) show convergent amino-acid changes that adapt the enzyme to the acidic stomach environment (Stewart et al., 1987; Zhang, 2006) |
| **Prestin** | Echolocating bats and toothed whales show convergent amino-acid changes in the hearing gene *Prestin* (Li et al., 2010; Liu et al., 2010). Later genome-wide analyses found that comparable convergent changes appear at similar rates in non-echolocating lineages as well, which suggests that molecular convergence signals can be weaker than first claimed (Thomas & Hahn, 2015) |
| **Cardiac glycoside resistance** | Different insect lineages that feed on milkweed and related plants independently evolved resistance through substitutions in the sodium–potassium pump (Na⁺,K⁺-ATPase α subunit), with several of the same sites repeatedly changed (Zhen et al., 2012; Karageorgi et al., 2019) |
| **Tetrodotoxin resistance** | Pufferfish, newts, and snakes evolved resistance through changes in voltage-gated sodium channels, with several convergent substitutions (Geffeney et al., 2005; Jost et al., 2008) |
| **Opsins and color vision** | Spectral tuning has changed repeatedly through a small number of key amino-acid substitutions |
| **Hemoglobin and high-altitude adaptation** | Different bird and mammal lineages show changes in oxygen affinity, sometimes through different mutations and sometimes through the same ones |

#### Detecting Molecular Convergence

Methods compare observed shared substitutions in independent lineages with the number expected under a null model that accounts for shared ancestry, site-specific rates, and amino-acid exchangeability.

As a simplified teaching heuristic, if two lineages undergo $k_1$ and $k_2$ substitutions across $L$ sites, and each new amino acid is drawn uniformly from the $A - 1 = 19$ alternatives, the expected number of sites that change to the same residue in both lineages is approximately:

$$E[\text{coincident}] \approx \frac{k_1 k_2}{L(A-1)}$$

Real analyses use phylogenetic models. Naive null models can inflate false positives, because substitutions are not uniform across sites or amino acids, and rate variation concentrates changes at a subset of sites (Zhang & Kumar, 1997; Thomas & Hahn, 2015). The formula is a simplification and does not replace such methods.

**Example**

Two lineages each undergo 20 amino-acid substitutions across a protein of 500 sites, with 19 equally likely alternative residues per site.

$$E[\text{coincident}] \approx \frac{20 \times 20}{500 \times 19} = \frac{400}{9500} \approx 0.042$$

Under this simple null, about 0.04 coincident substitutions are expected by chance. Observing several shared substitutions would be notable under the null, though the true null is more complicated because substitutions concentrate at a subset of functionally permissive sites.

#### Convergent Gene Loss and Regulatory Change

Convergence can also involve loss of function, such as repeated loss of the vitamin C synthesis gene in some mammals and birds, loss of tooth genes in toothless lineages (for example baleen whales, birds, and pangolins), and loss of olfactory or taste receptors in lineages with altered ecology. **Regulatory** (non-coding) changes can also converge, as in the repeated modification of enhancers that control pigmentation, limb, or pelvic development.

### Convergence and Phylogenetic Inference

#### Convergence as Homoplasy on a Tree

Phylogenetic methods choose the tree that best explains all characters. A convergent character that conflicts with the tree supported by other characters appears as **homoplasy**: it needs extra steps. The consistency index (CI) and retention index (RI) summarize this for parsimony. For a character with minimum possible steps $m$, observed steps $s$ on the tree, and maximum possible steps $g$:

$$CI = \frac{m}{s}, \qquad RI = \frac{g - s}{g - m}$$

A CI of 1 means no homoplasy, and lower values mean more homoplasy.

**Example**

A binary character scored as 1 in bats and birds and as 0 in mice and lizards, on the tree ((Bat, Mouse), (Bird, Lizard)):

- The character requires two independent origins of state 1, so $s = 2$.
- The minimum possible steps for a binary character with both states present is $m = 1$.
- $CI = 1/2 = 0.5$.

The reduced CI marks the character (here, wings) as homoplastic with respect to the tree supported by many other characters.

#### How Convergence Misleads Inference

| Problem | Description | Mitigation |
| --- | --- | --- |
| **Convergent morphology treated as synapomorphy** | Characters tied to a lifestyle (such as fins, burrowing forms, or aquatic features) group unrelated taxa | Use many independent characters, test for congruence, and use molecular data |
| **Long-branch attraction** | Rapidly evolving lineages share chance similarities and group together | Increase taxon sampling, use model-based methods and site-heterogeneous models, remove fast-evolving sites |
| **Compositional bias** | Unrelated lineages converge in base or amino-acid composition (for example GC content or thermophily-related changes), which can mislead trees | Use composition-aware models or recode data |
| **Molecular convergence at functional sites** | Functionally constrained sites carry convergent signal | Compare trees from functional and non-functional sites, and exclude suspect sites |
| **Convergent evolution in ecological traits** | Habitat-linked characters mislead morphology-based classification | Prefer characters not tied to adaptive function |

**Example**

Early classifications grouped many small anteating mammals together on the basis of their similar teeth-reduced, long-snouted, claw-bearing forms. Molecular and anatomical analyses later showed that giant anteaters, pangolins, aardvarks, and echidnas belong to widely separated lineages, so the similarity is convergent (a few of these groupings should be checked against current literature, since placental mammal relationships have been revised several times).

#### Phylogenetic Tests for Convergence

Several approaches formalize the detection and quantification of convergence on a tree.

- **Ancestral state reconstruction** estimates the number and location of independent origins of a trait on a phylogeny. Multiple origins in separate clades support convergence.
- **Model-based tests of trait evolution**, such as Ornstein–Uhlenbeck (OU) models in which traits are pulled toward adaptive optima, can estimate whether unrelated lineages share the same optimum. Software implementations include the R packages `SURFACE`, `l1ou`, and `bayou` (which find shifts to shared optima), and the `convevol` package (which estimates convergence indices from morphological data).
- **Convergence measures** such as $C1$ to $C4$ (Stayton, 2015) quantify how much phenotypic distance between two lineages has decreased compared with the maximum distance between their ancestors.
- **Molecular convergence tests** compare observed convergent substitutions with a null distribution from a model that accounts for the species tree.

An **Ornstein–Uhlenbeck process** for a trait $X$ with adaptive optimum $\theta$, strength of selection $\alpha$, and noise $\sigma$ is:

$$dX_t = \alpha(\theta - X_t)\,dt + \sigma\,dW_t$$

where $W_t$ is a Wiener process (Brownian motion). Lineages that independently shift to the same $\theta$ show convergent evolution toward that optimum. Interpretations depend on model assumptions and on the number of regime shifts allowed, and OU model fits can be sensitive to sample size (Cooper et al., 2016), so results should be treated with care.

Stayton's index $C1$ is defined from the maximum phenotypic distance between two lineages at any point in their history ($D_{\max}$) and the distance between them at the tips ($D_{\text{tip}}$):

$$C1 = 1 - \frac{D_{\text{tip}}}{D_{\max}}$$

Values near 0 indicate little convergence, and values near 1 indicate that the lineages have become nearly identical after starting far apart.

### Worked Examples

#### Example 1: Classifying Cases

**Example**

| Case | Classification | Reasoning |
| --- | --- | --- |
| Dolphin and shark body shape | Convergence | Different ancestral conditions (mammal vs fish), shared fluid-dynamic selection |
| Repeated loss of armor plates in freshwater sticklebacks through *Eda* | Parallelism | Closely related lineages, same gene used |
| Wings of bats and birds | Convergence as flight organs, but homology as forelimbs | The level of comparison decides the answer |
| Two cave fish populations evolving eye loss through different mutations | Convergence (or parallelism at the phenotypic level) | Same phenotype, different genetic changes |
| Return of a limb-like paddle in whales after land ancestors | Not convergence between whales and fishes in the strict sense, but whales and fishes show convergent streamlined bodies | Secondary adaptation to water produces analogous but not homologous fins |
| Hair in mammals | Homology | Inherited from a shared ancestor with hair |

#### Example 2: Quantifying Convergence with a Distance-Based Index

**Example**

Two lineages, A and B, have ancestors separated by a maximum trait distance of $D_{\max} = 10$ units. At the tips, the distance between A and B is $D_{\text{tip}} = 2$.

$$C1 = 1 - \frac{2}{10} = 0.8$$

The two lineages have closed 80% of the maximum gap that existed between them, which is consistent with strong convergence. The index depends on how $D_{\max}$ is estimated from ancestral reconstructions, so it carries the uncertainty of those reconstructions, and statistical tests compare observed values with simulations under models without convergence.

#### Example 3: Simulating Convergence in Python

**Example**

This script simulates a one-dimensional trait on two separate lineages. Each is attracted to the same optimum under an Ornstein–Uhlenbeck process, starting from different values, and it reports how the distance between them changes.

```python
import numpy as np

rng = np.random.default_rng(7)

def simulate_ou(x0, theta, alpha, sigma, steps, dt=0.01):
    x = np.empty(steps + 1)
    x[0] = x0
    for t in range(steps):
        x[t + 1] = (x[t]
                    + alpha * (theta - x[t]) * dt
                    + sigma * np.sqrt(dt) * rng.normal())
    return x

steps = 2000
theta = 5.0       # shared adaptive optimum
alpha = 1.0       # strength of selection toward the optimum
sigma = 0.3       # stochastic noise

lineage_a = simulate_ou(x0=0.0,  theta=theta, alpha=alpha, sigma=sigma, steps=steps)
lineage_b = simulate_ou(x0=10.0, theta=theta, alpha=alpha, sigma=sigma, steps=steps)

d_start = abs(lineage_a[0] - lineage_b[0])
d_end = abs(lineage_a[-1] - lineage_b[-1])
d_max = np.max(np.abs(lineage_a - lineage_b))

print(f"Starting distance: {d_start:.2f}")
print(f"Maximum distance:  {d_max:.2f}")
print(f"Final distance:    {d_end:.2f}")
print(f"C1-style index:    {1 - d_end / d_max:.2f}")
```

**Output**

The starting distance is 10.00, and it is also the maximum distance because the lineages begin far apart and are then pulled toward the same optimum. The final distance is small, typically well below 1, because both trajectories fluctuate around $\theta = 5$ with stationary standard deviation $\sigma/\sqrt{2\alpha} \approx 0.21$. The C1-style index is therefore close to 0.9 or higher. Exact values depend on the random seed and the numpy version. The simulation illustrates how a shared optimum causes convergence, and it does not model a full phylogeny or inference of the optimum.

#### Example 4: Testing a Convergence Hypothesis on a Tree

**Example**

Suppose a phylogeny shows that long, sticky tongues occur in four mammal lineages: giant anteater, pangolin, aardvark, and echidna, and that none of these four are sister groups.

1. Reconstruct the trait on the tree using ancestral state methods. If the reconstructed ancestors of the nearest shared nodes lack the trait, then four independent origins are implied (or fewer origins with losses).
2. Compare alternatives: a tree on which these four are a clade would require many extra steps in other characters (hair, teeth, skeleton, and many molecular characters), so the single-origin hypothesis is rejected by congruence.
3. Examine other aspects: the tongues of the four lineages differ in anatomy and in the muscles that attach them. These differences support independent origins.

The conclusion, that the anteater-like habit is convergent, rests on congruence with other independent characters and on differences in underlying structure.

### Convergence, Contingency, and Predictability

A long-standing question is whether evolution is **repeatable** or **contingent**. Convergence is used as evidence that evolution is often constrained and predictable. Gould (1989) argued that if "the tape of life" were replayed, outcomes would differ because of historical contingency. Conway Morris (2003) argued that repeated convergence suggests that many outcomes are robust and limited in number.

| Perspective | Claim | Evidence |
| --- | --- | --- |
| **Constraint and determinism** | Selection and physical laws repeatedly produce similar outcomes | Ecomorphs in *Anolis*, repeated eyes and wings, replicated lake radiations, parallel mutations in experimental populations |
| **Contingency** | Historical accidents and the order of mutations influence the path | The citrate-using *E. coli* lineage in the long-term evolution experiment (Blount et al., 2008, 2012), non-repeating outcomes in other experiments |
| **Intermediate view** | Both matter. Repeatability depends on the trait, the genetic architecture, and the strength of selection | Experimental evolution and comparative studies show a mix of parallel and divergent genetic solutions |

How much of evolution is predictable is still a matter of active research [debated, and conclusions depend on the trait and system studied].

### Limits and Complications

1. **Ambiguity of the level of comparison**: similarity can be homologous at one level and convergent at another, as with bat and bird wings or with the *Pax6* regulatory gene underlying analogous eyes.
2. **Convergence versus parallelism**: the distinction is continuous and depends on how closely related the lineages are, so strict classification can be arbitrary.
3. **Hemiplasy**: a single origin on a gene tree that disagrees with the species tree can mimic independent origins. This can happen when speciation events are close together, and it has been shown to affect conclusions about molecular and trait convergence (Hahn & Nakhleh, 2016; Mendes et al., 2016).
4. **Introgression and horizontal transfer**: transfer of adaptive alleles between lineages produces similar traits through shared genetic material, which resembles convergence at the phenotype level but has a different origin.
5. **Weak or absent signal**: molecular convergence signals can reflect rate variation, shared background constraint, or relaxed selection, and not adaptive convergence. Statistical control for these factors is required.
6. **Incomplete convergence**: lineages are rarely identical, and differences in ancestry leave signatures, such as the inverted vertebrate retina versus the cephalopod retina.
7. **Sampling and fossil record**: convergent origins depend on accurate phylogenies, and poor fossil or taxon sampling can mask or exaggerate convergence.

### Practical Tools and Resources

| Tool | Use |
| --- | --- |
| R packages `ape`, `phytools`, `geiger` | Tree handling, ancestral state reconstruction, comparative methods |
| `SURFACE`, `l1ou`, `bayou` | Detect adaptive regime shifts and convergent optima using OU models |
| `convevol` | Quantify morphological convergence (Stayton's measures) |
| `slouch`, `OUwie` | Fit OU models with multiple selective regimes |
| PAML, HyPhy | Codon models and tests for selection and convergent substitutions |
| IQ-TREE, RAxML-NG, MrBayes | Phylogenetic inference, including site-heterogeneous models |
| Ancestral sequence reconstruction tools | Infer ancestral states for convergence tests |

Software defaults and behavior vary by version, and analysis settings and versions should be recorded.

### Common Misconceptions

1. **"Convergent evolution means species become more closely related."** Convergence produces similar traits only. The lineages stay as distantly related as before.
2. **"Convergence implies a goal or direction in evolution."** Similar outcomes result from similar selection acting on variation, with no foresight.
3. **"Analogous structures have no genetic similarity."** They can share genes, regulatory networks, or even mutations, as in deep homology and parallel molecular evolution.
4. **"Convergence and parallel evolution are completely distinct."** The distinction is a matter of degree and of the level of analysis.
5. **"Convergent structures are identical."** They differ in detail because of different ancestry, as in the retinas of vertebrates and cephalopods.
6. **"Convergent traits are useless for phylogenetics."** Convergent characters are informative about adaptation and selection, and recognizing them improves tree inference.
7. **"Shared molecular changes in unrelated lineages prove adaptive convergence."** They can arise by chance, constraint, or hemiplasy, and require appropriate statistical tests.
8. **"Convergence always means the same solution."** Different lineages can evolve different solutions to the same problem, such as the many ways of achieving flight, venom, or cold tolerance.

### Study Questions

1. Distinguish convergence from parallelism using two examples, and explain why the boundary between them is not sharp.
2. A character has $m = 1$ and requires $s = 4$ steps on the best tree. Calculate the CI and explain what it implies about convergence.
3. Why are bat and bird wings described as both homologous and analogous? Which level of comparison is each term referring to?
4. Describe how a phylogenetic analysis could show that anteater-like body forms evolved independently in several mammal lineages.
5. What is hemiplasy, and how can it be mistaken for convergence?
6. Why is *Prestin* a contested example of molecular convergence in echolocating mammals?
7. What does the *Anolis* ecomorph pattern show about the predictability of evolution?

**Conclusion**

Convergent evolution is the repeated, independent evolution of similar traits, driven by similar selective pressures, physical constraints, and shared developmental routes. It appears at all levels, from whole-organism form to single amino-acid sites, and it supplies strong evidence that natural selection shapes adaptation in repeatable ways. For systematics, convergence is a source of homoplasy that must be separated from homology by testing characters for congruence with independent data and by using appropriate models. Quantitative tools, including ancestral state reconstruction, OU models, and convergence indices, allow convergence to be detected and measured, though conclusions depend on the model, the data, and the level of comparison. Convergence also informs the broader debate over how repeatable and predictable evolution is.

**Related Topics**

- Homology, analogy, and homoplasy
- Parallel evolution and genetic hotspots of adaptation
- Adaptive radiation and ecomorphs
- Deep homology and evolutionary developmental biology
- Molecular convergence and tests for adaptive evolution
- Ornstein–Uhlenbeck models and phylogenetic comparative methods
- Hemiplasy, incomplete lineage sorting, and gene-tree discordance
- Long-branch attraction and systematic error in phylogenetics
- Experimental evolution and repeatability
- Historical contingency and predictability in evolution
- Ancestral state reconstruction