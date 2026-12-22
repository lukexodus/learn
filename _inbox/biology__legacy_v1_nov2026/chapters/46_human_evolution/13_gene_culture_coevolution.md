## Gene Culture Coevolution


### Overview

Gene culture coevolution (also called dual inheritance theory or gene–culture coevolutionary theory) is the study of how genetic evolution and cultural evolution influence each other. Culture here means information acquired from other individuals by social learning, such as skills, practices, norms, and technologies. Cultural practices can change the environment in which genes are selected, alter population structure, and shape which behaviours are learned. Genetic variation, in turn, shapes the capacity to learn, the biases that guide learning, and the physiology on which cultural environments act.

**Key Points**

- Two inheritance systems operate in humans: genetic inheritance (DNA) and cultural inheritance (social learning). They evolve on different timescales and interact through feedback.
- Culture can act on genes in two main ways: by changing selection pressures (for example, dairying and lactase persistence) and by changing demography and mating structure (for example, residence rules, endogamy, and variance in male reproductive success).
- Genes can act on culture by shaping the psychological machinery of learning, such as imitation, teaching, conformity, and prestige bias, whose evolution can be modelled with population-genetic and game-theoretic methods.
- The best-supported examples are variants whose frequencies track a well-documented cultural practice and show signatures of recent selection, with convergent origins in different populations. Lactase persistence is the leading case.
- Many proposed examples remain contested or speculative, including amylase copy number, alcohol metabolism variants, and genetic effects on cognition. Evidence must separate selection from drift, demographic history, and pleiotropy.
- A classic theoretical result, Rogers' paradox, shows that simple social learning does not by itself raise mean fitness at equilibrium. Resolving it requires conditions such as selective copying or critical social learning.
- Gene–culture coevolution does not imply genetic determinism of behaviour, nor does it support claims of genetic hierarchies among populations. Most behavioural variation among groups is cultural, and claims linking recent selection to group differences in cognition or behaviour lack robust support.

### Conceptual Foundations

#### Definitions and Terminology

| Term | Meaning |
| --- | --- |
| Social learning | Learning influenced by observation of, or interaction with, others or their products |
| Cultural variant | A socially transmitted unit such as a technique, belief, norm, or recipe |
| Dual inheritance theory | Population-level framework treating genes and culture as parallel inheritance systems with formal models |
| Cultural niche construction | Activities of organisms, mediated by culture, that modify their selective environment |
| Ecological inheritance | The legacy of modified environments passed to descendants, in addition to genes |
| Baldwin effect | A learned or plastic response becomes favoured by selection and may become genetically assimilated or canalised |
| Genetic assimilation | Evolution of a once-environmentally induced trait into a genetically fixed one |
| Selective sweep | Rapid rise in frequency of a beneficial allele that reduces nearby genetic variation |
| Cultural drive | A proposal that cultural innovations create selection for cognitive abilities that support learning, and thus accelerate anatomical evolution |
| Evolutionary mismatch | A trait shaped by past cultural and ecological environments functions poorly in a changed one |

#### Pathways of Interaction

| Pathway | Description | Example |
| --- | --- | --- |
| Culture alters selection on genes | A practice changes diet, pathogen exposure, or climate exposure, so fitness differences among genotypes change | Dairying and lactase persistence alleles |
| Culture alters other evolutionary forces | Cultural rules change mating patterns, migration, and effective population size, affecting drift, inbreeding, and gene flow | Residence rules, caste endogamy, polygyny |
| Genes shape learning and culture | Genetic variation in perception, memory, motivation, and learning biases changes which variants are acquired and spread | Evolved biases such as conformity or prestige-based copying |
| Genes and culture jointly shape phenotypes | Cultural environments shape development, and parental genotype influences offspring via the cultural environment | Genetic nurture effects on educational attainment |

```mermaid
flowchart TD
    A["Cultural practice emerges and spreads"] --> B["Altered environment: diet, disease, climate exposure, social structure"]
    B --> C["Changed selection pressures and population structure"]
    C --> D["Shifts in allele frequencies"]
    D --> E["Altered physiology, learning capacity, or reproductive patterns"]
    E --> F["Cultural practice becomes more beneficial, easier, or more costly"]
    F --> A
    G["Cultural transmission biases and learning mechanisms (genetically influenced)"] --> A
    D --> G
```

#### Timescales and Rate Mismatch

- Cultural change can occur within years, whereas allele frequency change typically requires tens to hundreds of generations (about 25 years each in humans).
- If a cultural practice is stable for many generations, it acts as a stable selective environment, and genetic adaptation can follow. If it fluctuates quickly, genetic tracking is limited, and plastic or learning-based responses are favoured.
- Cultural change can outpace genetic change, producing mismatch between inherited physiology and contemporary environments, such as diets and sedentary lifestyles.

#### Historical Development

- Early quantitative models of cultural transmission combined with population genetics appeared in the 1970s and 1980s, including treatments of lactose absorption and dairying.
- Book-length syntheses formalised dual inheritance, gene–culture coevolutionary theory, and the coevolution of genes and cultural diversity.
- Niche construction theory (1990s–2000s) emphasised organisms as modifiers of their selective environments and introduced ecological inheritance.
- Genomic data from the 2000s onward enabled genome-wide scans for recent selection, and ancient DNA from the 2010s onward enabled direct tracking of allele frequencies through time, which tests gene–culture hypotheses against archaeology.

### Mathematical Framework

#### Selection from Allele Frequency Change

For a variant with selective advantage $s$, using a haploid-style approximation with allele frequency $q$:

$$q'=q+s\,q(1-q)$$

On the log-odds scale, change is linear in time:

$$\ln\frac{q_t}{1-q_t}=\ln\frac{q_0}{1-q_0}+st$$

An estimate of the selection coefficient from two frequencies separated by $T$ generations is therefore:

$$s=\frac{1}{T}\ln\frac{q_T/(1-q_T)}{q_0/(1-q_0)}$$

For diploids with additive effects, $s$ here corresponds roughly to the per-allele advantage, and dominance, population structure, and fluctuating selection require fuller models. The probability that a new beneficial mutation escapes loss by drift is approximately $2s$ for a small additive advantage, so most beneficial mutations are lost even when favoured. A rough scale for the total duration of a sweep (including the stochastic early phase) is:

$$T_{sweep}\approx\frac{2}{s}\ln(2N_es)$$

For $s=0.03$ and $N_e=10{,}000$, this is about 430 generations, or roughly 10,700 years. These figures are order-of-magnitude approximations.

#### Coupled Gene–Culture Dynamics

Let $q$ be the frequency of an allele that is beneficial when a cultural practice is present, and $c$ the frequency of the practice. A minimal coupled model has:

- **Culture acts on genes**: the benefit of the allele scales with the prevalence of the practice, $s(c)=s_0c$, so



  $$q'=q+s_0\,c\,q(1-q)$$
- **Genes act on culture**: the net payoff advantage of the practice rises with allele frequency, $b(q)=b_0+b_1q$, and payoff-biased copying produces



  $$c'=c+b(q)\,c(1-c)$$

If $b_0<0$ (the practice is costly for non-carriers) and $b_1>0$, positive feedback creates a threshold at $q^*=-b_0/b_1$. Below it, the practice declines and the allele stays rare. Above it, the practice and the allele spread together. This captures an important qualitative property: coevolutionary outcomes can depend on initial conditions and on the history of the population. The model is a stylised illustration, not a calibrated model of any specific trait. [Inference]

**Example**

```python
def coevolve(q0, c0, s0, b0, b1, gens):
    q, c = q0, c0
    traj = [(0, q, c)]
    for t in range(1, gens + 1):
        b = b0 + b1 * q
        q_new = q + s0 * c * q * (1 - q)
        c_new = c + b * c * (1 - c)
        q, c = q_new, c_new
        traj.append((t, q, c))
    return traj

params = dict(s0=0.03, b0=-0.02, b1=0.10, gens=600)   # threshold q* = 0.2
for name, q0, c0 in (("A low-LP start", 0.02, 0.30), ("B high-LP start", 0.30, 0.30)):
    tr = coevolve(q0, c0, **params)
    print(name)
    for t in (0, 50, 100, 200, 300, 400, 600):
        _, q, c = tr[t]
        print(f"  gen {t:>3}: q={q:.3f} c={c:.3f}")
```

**Output**

```text
A low-LP start
  gen   0: q=0.020 c=0.300
  gen  50: q=0.028 c=0.150
  gen 100: q=0.032 c=0.070
  gen 200: q=0.036 c=0.014
  gen 300: q=0.036 c=0.003
  gen 400: q=0.036 c=0.001
  gen 600: q=0.037 c=0.000
B high-LP start
  gen   0: q=0.300 c=0.300
  gen  50: q=0.429 c=0.483
  gen 100: q=0.666 c=0.836
  gen 200: q=0.974 c=1.000
  gen 300: q=0.999 c=1.000
  gen 400: q=1.000 c=1.000
  gen 600: q=1.000 c=1.000
```

Starting below the threshold ($q_0=0.02<0.2$), the cultural practice fades and the allele remains rare. Starting above it ($q_0=0.30$), both rise to near fixation. The recursions are deterministic, and the numbers are reproducible for these parameter values.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<rect x="0" y="0" width="700" height="360" fill="#ffffff" stroke="#999999" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Coupled Allele and Cultural Practice Dynamics (svg_diagram)</text>
<text x="20" y="48" font-family="Arial, sans-serif" font-size="11" fill="#444444">Stylised model: s0 = 0.03, b0 = -0.02, b1 = 0.10 (threshold allele frequency 0.2); not calibrated to data</text>
<line x1="70" y1="270" x2="650" y2="270" stroke="#444444" stroke-width="1" />
<line x1="70" y1="70" x2="70" y2="270" stroke="#444444" stroke-width="1" />
<text x="44" y="274" font-family="Arial, sans-serif" font-size="11" fill="#444444">0</text>
<text x="34" y="174" font-family="Arial, sans-serif" font-size="11" fill="#444444">0.5</text>
<text x="34" y="74" font-family="Arial, sans-serif" font-size="11" fill="#444444">1.0</text>
<text x="66" y="290" font-family="Arial, sans-serif" font-size="11" fill="#444444">0</text>
<text x="250" y="290" font-family="Arial, sans-serif" font-size="11" fill="#444444">100</text>
<text x="443" y="290" font-family="Arial, sans-serif" font-size="11" fill="#444444">200</text>
<text x="636" y="290" font-family="Arial, sans-serif" font-size="11" fill="#444444">300</text>
<text x="330" y="310" font-family="Arial, sans-serif" font-size="11" fill="#444444">Generations</text>
<polyline points="70,210 118.3,199.2 166.7,184.2 215,163.4 263.3,136.8 311.7,110.6 360,91.6 408.3,80.8 456.7,75.2 505,72.4 553.3,71.2 601.7,70.6 650,70.2" fill="none" stroke="#2a6fb0" stroke-width="2.5" />
<polyline points="70,210 118.3,196.2 166.7,173.4 215,139.6 263.3,102.8 311.7,79.6 360,71.8 408.3,70.2 456.7,70 505,70 553.3,70 601.7,70 650,70" fill="none" stroke="#3d9970" stroke-width="2.5" stroke-dasharray="6,3" />
<polyline points="70,210 166.7,240 263.3,256 456.7,267.2 650,269.4" fill="none" stroke="#d9822b" stroke-width="2" stroke-dasharray="2,3" />
<polyline points="70,266 166.7,264.4 263.3,263.6 456.7,262.8 650,262.8" fill="none" stroke="#888888" stroke-width="2" stroke-dasharray="2,3" />
<line x1="90" y1="326" x2="120" y2="326" stroke="#2a6fb0" stroke-width="2.5" />
<text x="126" y="330" font-family="Arial, sans-serif" font-size="11" fill="#111111">B: allele q</text>
<line x1="210" y1="326" x2="240" y2="326" stroke="#3d9970" stroke-width="2.5" stroke-dasharray="6,3" />
<text x="246" y="330" font-family="Arial, sans-serif" font-size="11" fill="#111111">B: practice c</text>
<line x1="340" y1="326" x2="370" y2="326" stroke="#d9822b" stroke-width="2" stroke-dasharray="2,3" />
<text x="376" y="330" font-family="Arial, sans-serif" font-size="11" fill="#111111">A: practice c</text>
<line x1="470" y1="326" x2="500" y2="326" stroke="#888888" stroke-width="2" stroke-dasharray="2,3" />
<text x="506" y="330" font-family="Arial, sans-serif" font-size="11" fill="#111111">A: allele q</text>
</svg>

#### Balancing Selection Modulated by Culture

For a heterozygote-advantage locus such as the sickle-cell polymorphism, with fitnesses $w_{AA}=1-s$, $w_{AS}=1$, and $w_{SS}=1-t$, the equilibrium frequency of the S allele is:

$$\hat{q}=\frac{s}{s+t}$$

**Example**

If the severe homozygous disadvantage is $t=0.8$ and the disadvantage of the normal homozygote under malaria is $s=0.05$, then $\hat{q}\approx0.059$. If cultural change (for example, land clearance that favours mosquito breeding) raises malaria exposure so that $s=0.15$, then $\hat{q}\approx0.158$. A cultural shift that changes $s$ moves the equilibrium without any change in the genetic system. The values are illustrative, not measured selection coefficients.

#### Evolution of Learning: Rogers' Paradox

Consider a population in which a fraction $p$ are social learners (copy a random adult) and the rest are individual learners (always acquire the correct behaviour at cost $c$). The environment changes with probability $u$ each generation, after which previously correct behaviours become wrong. Correct behaviour yields benefit $b$. At equilibrium the proportion of adults with the correct behaviour is:

$$a=\frac{1-p}{1-p(1-u)}$$

Fitnesses are $W_I=1+b-c$ for individual learners and $W_S=1+b(1-u)a$ for social learners. Equating them gives the equilibrium share of social learners, with $r=c/b$:

$$p=\frac{r-u}{r(1-u)}\quad(\text{for }r>u)$$

At this point $W_S=W_I=1+b-c$, so mean population fitness is the same as in a population of pure individual learners. Social learning is favoured when rare, but it spreads until its advantage disappears. This is Rogers' paradox.

**Example**

```python
import math

def rogers_p(b, c, u):
    r = c / b
    return (r - u) / (r * (1 - u))

b, c, u = 1.0, 0.5, 0.2
p = rogers_p(b, c, u)
a = (1 - p) / (1 - p * (1 - u))
W_S = 1 + b * (1 - u) * a
W_I = 1 + b - c
print(f"social learner share p = {p:.3f}, adapted share a = {a:.3f}")
print(f"W_social = {W_S:.3f}, W_individual = {W_I:.3f}")

# selection coefficient from allele-frequency change (haploid approximation)
q0, q1, T = 0.01, 0.5, 300
s = math.log((q1 / (1 - q1)) / (q0 / (1 - q0))) / T
print(f"s = {s:.4f}")

# expected shared haplotype length per flank for an allele of age t generations
for t in (300, 1000):
    L_cM = 100 / (2 * t)
    print(f"t = {t}: {L_cM:.3f} cM per flank (about {L_cM * 1000:.0f} kb at 1 cM/Mb)")
```

**Output**

```text
social learner share p = 0.750, adapted share a = 0.625
W_social = 1.500, W_individual = 1.500
s = 0.0153
t = 300: 0.167 cM per flank (about 167 kb at 1 cM/Mb)
t = 1000: 0.050 cM per flank (about 50 kb at 1 cM/Mb)
```

Proposed resolutions include **critical social learning** (copy first, then test and refine by individual learning), **payoff-biased or selective copying** (copy only when the model is successful), **cumulative culture** (socially transmitted information is too costly to rediscover individually), and **environmental structure** that makes social information more accurate than the simple model assumes. Under these conditions, social learning can raise mean fitness above the individual-learning baseline. The haplotype-length figures come from the approximation that two chromosomes sharing a recent common ancestor $t$ generations ago have shared segments per flank of mean $1/(2t)$ Morgans, which ignores selection, demography, and mutation. [Inference]

#### Detecting Selection and Estimating Age

- **Extended haplotype homozygosity (EHH)** measures how far a haplotype around a core allele stays identical among carriers. For $n$ chromosomes carrying the core allele, with $n_i$ chromosomes sharing the $i$-th distinct extended haplotype out to distance $x$:

$$EHH(x)=\frac{\sum_i\binom{n_i}{2}}{\binom{n}{2}}$$

A rapidly rising allele carries a long haplotype because recombination has had little time to break it down.

- **iHS** integrates EHH decay for ancestral and derived alleles and compares them: $iHS=\ln(iHH_A/iHH_D)$, which is then standardised across allele-frequency bins. **XP-EHH** compares EHH between populations.
- **Singleton density score** (SDS) and other methods use patterns of rare variants to detect very recent selection, over roughly the last 2,000 years.
- **Ancient DNA time series** estimate selection by fitting allele-frequency trajectories with Wright–Fisher-style likelihoods, directly linking changes to dated archaeological periods.
- **Soft sweeps**, in which selection acts on standing variation or multiple independent copies, leave weaker haplotype signatures, so absence of a hard-sweep signal does not rule out selection.

### Case Studies in Humans

| Trait | Cultural practice | Genetic response | Evidence strength |
| --- | --- | --- | --- |
| Lactase persistence | Dairying and pastoralism | Regulatory variants near *LCT* (in *MCM6*) maintaining adult lactase expression | Strong for selection and convergent origins. Selective pressures debated |
| Sickle-cell and other malaria alleles | Agriculture, forest clearance, and altered vector ecology | HbS (*HBB*), G6PD deficiency variants, Duffy-null | Strong for malaria selection. Cultural trigger plausible but indirect |
| FADS fatty-acid metabolism | Shifts between plant-based, marine, and animal-based diets | Variation at the *FADS1/2* cluster | Moderate. Ancient DNA and population data support diet-linked selection, with details debated |
| Amylase copy number | Starch-rich diets | Variation in *AMY1* copy number | Contested |
| Alcohol metabolism | Fermentation or rice cultivation (proposed) | *ADH1B* and *ALDH2* variants in East Asia | Speculative regarding cultural cause |
| Immune genes | Dense settlement, livestock contact, and trade | HLA and other immune loci | Moderate for selection. Specific cultural links vary |
| Skin pigmentation | Dietary shifts affecting vitamin D intake (proposed) | Lightening alleles such as *SLC24A5* | Hypothesis. Latitude and ultraviolet exposure are central |
| Y-chromosome diversity | Patrilineal competition and reproductive skew | Lower effective population size of Y lineages | Moderate. Interpretation debated |
| Founder effects in endogamous groups | Caste or community endogamy | High frequency of specific recessive alleles | Strong for demographic effect |

#### Lactase Persistence

- Most mammals downregulate lactase after weaning. In some human populations, regulatory variants keep lactase active into adulthood (lactase persistence, LP).
- Several independent variants cause LP, including the −13910*T variant in Europeans and distinct variants in East African, Arabian, and North African pastoralists. Such convergent evolution of the same phenotype from different mutations is strong evidence of selection.
- LP frequencies today are high in northern Europe and among many pastoralist groups, and low in much of East Asia, although frequencies vary regionally.
- Ancient DNA shows that the European LP allele was rare or absent in early Neolithic farmers and rose to high frequency later.
- Estimates of the selection coefficient range from about 0.01 to about 0.2 depending on the method, population, and assumptions. A moderate value is consistent with the allele rising from rarity to a high frequency over several thousand years.
- The cultural driver was long assumed to be fresh milk consumption supplying calories and calcium. Archaeological analyses of milk residues in pottery found dairying long before LP rose to high frequency, and one analysis reported no simple relation between milk use and LP frequency. Proposed alternatives include selection acting under famine or high pathogen load, when milk consumption by lactose-intolerant individuals could cause harmful diarrhoea. [Inference] The selective mechanism remains debated even though the coevolutionary association is well established.

#### Malaria Resistance and Agriculture

- A classic hypothesis proposes that slash-and-burn farming in West Africa created standing water and favoured mosquito vectors, raising malaria exposure and selection for the sickle-cell allele (HbS).
- Multiple HbS haplotype backgrounds in different regions are consistent with independent origins or gene flow with recurrent selection. Other malaria-protective variants, including certain G6PD deficiency alleles and Duffy-null, show selection with estimated ages within roughly the last several thousand to ten thousand years.
- Interpretation is nuanced: malaria selection is strongly established, but the exact contribution of agriculture to changing exposure is inferred from ecology and archaeology.

#### Diet and Metabolism

- The *FADS* gene cluster influences synthesis of long-chain polyunsaturated fatty acids. Ancient and present-day data indicate that haplotype frequencies changed in different directions in populations with different diets, including European farmers and Arctic populations. Direction and magnitude of selection depend on the dietary context and population.
- Amylase gene copy number correlates with starch intake in some comparisons. Later studies in larger and more diverse samples found weaker or inconsistent associations, and analyses of ancient and archaic genomes indicate that copy-number variation existed before agriculture. [Inference] The adaptive interpretation of copy number remains unresolved.
- Cooking and food processing are proposed to have reduced the need for large guts and strong chewing, with changes in jaw muscle genes cited as an example. The timing and functional interpretation are contested.

#### Pathogens, Immunity, and Cultural Environments

- Sedentary living, higher population density, and livestock contact increased exposure to infectious disease, creating selection on immune genes. Ancient DNA studies have reported shifts in immune-related loci across the Neolithic and later periods, and one study linked variation at an antigen-processing gene to survival during a historic plague pandemic. [Inference] Replication and interpretation of individual cases remain debated.
- Cultural practices such as cooking, hygiene, quarantine, and medicine can reduce pathogen selection, and vaccination and antibiotics change selection pressures again.

#### Mating Systems, Kinship, and Demography

- **Residence patterns**: patrilocal and matrilocal societies show contrasting patterns of mitochondrial DNA and Y-chromosome diversity within and between communities, because one sex moves between communities more than the other.
- **Reproductive skew**: a decline in Y-chromosome diversity some thousands of years ago, not matched in mitochondrial DNA, has been interpreted as a cultural shift toward greater variance in male reproductive success, for example through patrilineal clan competition. [Inference] Alternative demographic explanations are possible.
- **Endogamy**: communities that maintain strict marriage boundaries for many generations, such as some caste and religious communities, accumulate founder effects and elevated frequencies of specific recessive diseases. This gives rise to population-specific disease genes and offers opportunities for gene discovery.
- **Language and genes**: correlations between genetic and linguistic structure largely reflect shared population history and geography, not causal effects of language on genes.

#### Social Genetics and Cultural Transmission of Genetic Effects

- **Genetic nurture**: parental genotypes can influence offspring outcomes through the environment they create, even for alleles not transmitted. In one large study of educational attainment, effects of non-transmitted parental alleles were roughly 30% of the direct effect of transmitted alleles. This shows that genetic associations with behavioural outcomes partly operate through cultural and family environments.
- **Assortative mating** (preferential mating among similar individuals, for example by education) alters the genetic covariance among traits and inflates apparent genetic effects.
- **Population stratification**: genetic ancestry correlates with cultural and environmental differences, which can confound genome-wide association studies of behavioural traits. Within-family designs help separate direct genetic effects from indirect and confounded ones.

### Theoretical Perspectives on the Evolution of Learning

Genetic evolution shaped, and was shaped by, the machinery of cultural transmission.

| Learning feature | Evolutionary logic | Notes |
| --- | --- | --- |
| Social learning in general | Cheaper than individual trial and error in stable or moderately variable environments | Constrained by Rogers' paradox unless copying is selective or critical |
| Conformist transmission | Adopting the majority variant filters out errors in spatially variable environments | Models show conditions for evolution. Evidence for genetic basis is limited |
| Payoff and success bias | Copying successful individuals indirectly samples adaptive variants | Common in experiments |
| Prestige bias | A shortcut for identifying skilled models when success cannot be observed | Supported by developmental and field studies |
| Teaching and pedagogy | Increases fidelity of transmission of complex skills | Associated with cumulative culture. Genetic underpinnings are not established |
| Over-imitation and norm psychology | Faithful copying of opaque practices supports cultural adaptations | Arises from interaction of general learning and cultural experience [Inference] |

#### Cumulative Culture and Brain Evolution

- The **cultural brain hypothesis** proposes that when adaptive knowledge is acquired through social learning, selection favours larger brains and greater sociality to acquire and store more of it, creating a positive feedback between brain size and culture.
- The **cultural drive** idea proposes that innovation and social learning accelerate anatomical evolution by exposing populations to new selection pressures.
- Support comes mainly from comparative analyses across primates and from models. Direct genetic evidence for gene–culture feedback on cognition in humans remains limited. [Inference]

#### Hominin-Scale Hypotheses

| Hypothesis | Proposed cultural driver | Proposed genetic or anatomical response | Status |
| --- | --- | --- | --- |
| Cooking hypothesis | Controlled fire and cooked food | Smaller gut and teeth, larger brain | Plausible but timing of habitual fire use debated |
| Stone-tool use | Manufacture and use of tools | Hand and thumb anatomy, motor control | Hard to disentangle from other pressures |
| Language and cumulative culture | Reliance on social learning and communication | Vocal control, social cognition | Debated |
| Cooperative breeding and food sharing | Allocare and provisioning | Slower development, social cognition | Inferential |
| Human self-domestication | Selection against reactive aggression through social norms | Cranio-facial and temperament changes | Speculative |

### Gene–Culture Coevolution in Other Species

| System | Cultural trait | Genetic consequence | Notes |
| --- | --- | --- | --- |
| Killer whales | Learned, group-specific foraging specialisations and matrilineal social structure | Genetic differentiation among ecotypes and low mitochondrial diversity. Reported selection on diet-related genes | Associations may involve demographic as well as selection effects |
| Sperm whales | Matrilineal clan-specific vocal dialects and behaviour | Low mitochondrial DNA diversity relative to nuclear diversity | Interpreted as cultural hitchhiking of mitochondrial lineages |
| Songbirds | Learned song and local dialects | Possible effects on mating and divergence between populations | Mixed evidence |
| Primates | Social learning of foraging traditions | Limited evidence of genetic responses | Mostly unexplored |

These examples show that interplay between social learning and genetic structure is not unique to humans. Studies of non-human cases are typically correlational and often cannot exclude non-cultural explanations.

### Methods and Evidence

| Method | What it contributes | Limitations |
| --- | --- | --- |
| Selection scans (iHS, XP-EHH, composite statistics, SDS) | Candidate regions of recent adaptation | Confounded by demography and background selection. Identify regions, not causes |
| Ancient DNA time series | Direct allele frequency trajectories and timing | Sparse sampling, population structure, and continuity assumptions |
| Functional assays (reporter assays, expression studies) | Establish mechanism of causal variants | In vitro conditions may not reflect natural settings |
| Archaeology and chemistry (residues, isotopes, starch grains, faunal remains) | Date and characterise the cultural practice | Indirect and incomplete |
| Cross-cultural and ethnographic data linked to allele frequencies | Test associations between cultural variables and genotype | Shared ancestry and spatial autocorrelation. Requires phylogenetic or spatial controls |
| Mathematical and simulation models | Explore feasibility, thresholds, and dynamics | Results depend on assumptions |
| Experimental studies of social learning | Test learning biases and their cognitive basis | Mostly modern, often WEIRD samples |
| Within-family genetic designs | Separate direct from indirect genetic effects | Large samples are needed |

```mermaid
flowchart TD
    A["Candidate variant with selection signal"] --> B{"Convergent or independent origins?"}
    B -->|Yes| C["Stronger support for selection"]
    B -->|No| D["Test demography, drift, linked selection"]
    C --> E["Functional evidence: variant changes expression or protein"]
    D --> E
    E --> F["Archaeological evidence: practice predates frequency rise"]
    F --> G["Ancient DNA: timing matches cultural practice"]
    G --> H["Quantify fitness effect and mechanism"]
    H --> I["Conclude coevolution plausible; document alternatives"]
```

A credible gene–culture claim usually meets several criteria: a defined cultural practice with independent dating, a candidate variant with functional evidence, a signature of selection exceeding neutral expectations, temporal order consistent with the cultural trigger, and ideally convergent evidence in independent populations.

### Applications and Implications

- **Medicine and nutrition**: LP and other diet-related variants affect tolerance to specific foods and may influence metabolic responses. Associations are population-dependent, so genotype-based dietary recommendations require caution and rigorous evidence.
- **Evolutionary mismatch**: variants shaped by past cultural environments may influence risk of metabolic and other diseases in modern environments, although hypotheses such as "thrifty genes" have been contested.
- **Genomic study design**: cultural stratification and indirect genetic effects must be accounted for in association studies, and within-family designs help avoid confounding.
- **Population history**: cultural practices leave genetic signatures useful for reconstructing migration, marriage patterns, and social structure.
- **Ethics and interpretation**: findings about selection do not imply that genetic differences explain cultural differences or measure the worth of groups. Claims that recent selection produced group differences in complex behaviours or cognition are not robustly supported and are widely disputed. [Unverified]

### Controversies and Limitations

- **Adaptationism and alternatives**: selection signals can arise from drift, demographic change, background selection, or archaic introgression, and require careful statistical and biological support.
- **Causality and direction**: it can be unclear whether the cultural practice drove genetic change, genetic variation made the practice easier to adopt, or both. Lactase persistence shows the practice can precede the allele spread but does not settle mechanisms.
- **Measurement of culture**: cultural variables in databases are often coarse, and links to allele frequencies are susceptible to spatial and phylogenetic confounds.
- **Strength of evidence for cognition**: genetic evolution of cognitive learning mechanisms is supported by theory and comparative analyses, but identifying specific human variants responsible is difficult and results are often not replicated.
- **Rate of recent human evolution**: some argue that cultural environments accelerated recent adaptation, while others emphasise that most adaptation occurs through small shifts at many loci (polygenic adaptation), which is hard to detect.
- **Overextension**: terms such as "coevolution" may be applied loosely. Strict usage requires reciprocal feedback between genetic and cultural change.

### Common Misconceptions

| Misconception | More accurate picture |
| --- | --- |
| Culture frees humans from genetic evolution | Culture changes the selection pressures acting on humans and can accelerate genetic change at specific loci |
| Gene–culture coevolution means genes determine culture | Feedback runs both ways. Most differences among groups in behaviour are cultural |
| Lactase persistence arose because people deliberately chose to drink milk | The allele arose by mutation and was favoured by selection in populations with a milk-related practice. The exact selective mechanism is debated |
| Any allele frequency difference among populations reflects selection | Drift, founder effects, and demography can also generate differences |
| Social learning always raises population fitness | In the simplest model, social learning does not increase mean fitness at equilibrium (Rogers' paradox) |
| Cultural evolution is too fast for genes to respond | Strong and sustained selection can change allele frequencies within hundreds of generations |
| Evidence of recent selection supports biological hierarchies of populations | Selection signals describe adaptation to specific environments and do not imply ranking of populations |

**Conclusion**

Gene culture coevolution describes reciprocal feedback between two inheritance systems. Cultural practices alter the selective environment and population structure, and genetic variation shapes the capacities and biases through which cultural information is acquired. The strongest evidence comes from traits with an identifiable cultural driver, functional variants, convergent origins, and ancient DNA timing, with lactase persistence as the leading example. Theory shows that coevolutionary outcomes can be threshold-dependent and history-dependent, and that the evolution of social learning is constrained by trade-offs such as Rogers' paradox. Many proposed examples remain uncertain, so rigorous testing against demographic and neutral alternatives is essential. Interpretations must also avoid genetic determinism and unsupported claims about group differences.

**Related Topics**

- Niche construction and ecological inheritance
- Dual inheritance theory and cultural transmission models
- Lactase persistence and the genetics of diet adaptation
- Selection scans, haplotype-based statistics, and ancient DNA time-series methods
- Cultural group selection and the evolution of cooperation
- Social learning strategies and Rogers' paradox
- Human population genetics: founder effects, endogamy, and mating systems
- Polygenic adaptation and genetic nurture
- Evolutionary mismatch and human health
- Animal culture and cultural hitchhiking in whales