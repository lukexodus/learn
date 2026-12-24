## Viral Evolution and Origins


Viral evolution is the study of how viruses change genetically over time, how those changes are shaped by mutation, recombination, reassortment and selection, and how the major viral lineages arose. Viruses are the most abundant biological entities on Earth, with estimates of the global virosphere in the range of $10^{31}$ particles (mostly bacteriophages), and they show the widest diversity of genome types of any group of replicators: dsDNA, ssDNA, dsRNA, (+)ssRNA, (−)ssRNA and reverse-transcribing forms. Two questions are usually separated. **Short-term evolution** concerns how populations of a virus adapt within hosts, between hosts and during epidemics (hours to centuries). **Deep evolution (origins)** concerns where viruses came from and how the major lineages are related (millions to billions of years). The first question is largely tractable with sequence data and experiments, whereas the second relies on indirect inference, because viruses leave no fossil record.

**Key Points**

- Viral evolution is driven by **mutation**, **recombination**, **reassortment**, **gene gain and loss** (including host gene capture), **genetic drift** and **natural selection**.
- RNA viruses have error rates of about $10^{-6}$ to $10^{-4}$ per nucleotide per replication round, giving rapid evolution and **quasispecies** populations. Most DNA viruses mutate $10^{2}$ to $10^{4}$ times more slowly, though ssDNA viruses can approach RNA virus rates [values vary by virus and method].
- Substitution rates measured over years to decades in sampled virus populations are often much higher than rates inferred from deep phylogenies, because purifying selection removes many mutations over long timescales (the **time-dependent rate phenomenon**).
- Three main hypotheses are proposed for the origin of viruses: **virus-first** (or progressive/primordial), **escape (progressive)** and **reduction (regressive)**. None is established, and the lineages may have arisen by more than one route [Speculation].
- RNA viruses with an RNA-dependent RNA polymerase (RdRp) are placed in the realm *Riboviria*, and phylogenies of the RdRp, reverse transcriptase and some capsid proteins reveal relationships between viruses that share almost no other sequence similarity.
- Emerging viruses mainly arise through **zoonotic spillover** followed by adaptation, and by recombination or reassortment that creates new genotypes.
- Quantitative figures such as rates, divergence times and ages are model-dependent and carry wide uncertainty.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| Mutation | Change in the genome sequence (substitution, insertion, deletion) arising from replication error or damage |
| Substitution | A mutation that has become fixed or sampled in a lineage, typically measured per site per year |
| Recombination | Exchange of genetic material between genomes of the same or different viruses during co-infection |
| Reassortment | Exchange of whole genome segments between co-infecting segmented viruses |
| Quasispecies | A cloud of closely related variants maintained by mutation-selection balance within a host |
| Genetic drift | Random change in variant frequencies, strong during transmission bottlenecks |
| Positive (diversifying) selection | Selection favoring amino acid changes, for example immune escape |
| Purifying (negative) selection | Selection removing harmful changes, which usually dominates in viral genomes |
| Fitness | Relative ability to replicate and transmit in a given environment |
| Host switching | Establishment of a virus in a new host species |
| Spillover | Single or repeated cross-species infection, which may or may not lead to onward transmission |
| Molecular clock | Assumption that substitutions accumulate at a measurable rate, allowing dating of divergence events |
| Endogenous viral element (EVE) | Viral sequence integrated into a host germline genome and inherited |

### Sources of Genetic Variation

#### Mutation

**Error rates.** Viral polymerases differ in fidelity. Most RNA-dependent polymerases lack a 3′→5′ proofreading exonuclease, and retroviral reverse transcriptase lacks one too. Coronaviruses are the main exception, with the nsp14 exoribonuclease that corrects some errors. DNA viruses use host or viral DNA polymerases that usually proofread.

| Virus group | Approximate mutation rate (per nucleotide per replication) | Genome length | Notes |
| --- | --- | --- | --- |
| Retroviruses (HIV-1) | $10^{-5}$ to $10^{-4}$ | about 9.7 kb | RT lacks proofreading, recombination is frequent |
| Picornaviruses and other (+)ssRNA viruses (poliovirus, HCV) | $10^{-5}$ to $10^{-4}$ | 7 to 10 kb | High diversity within hosts |
| Influenza A | about $10^{-5}$ | 13.5 kb (8 segments) | Reassortment adds large jumps |
| Coronaviruses | about $10^{-6}$ to $10^{-7}$ (lower than other RNA viruses) | 26 to 32 kb | Proofreading by nsp14-ExoN |
| ssDNA viruses (parvoviruses, circoviruses, geminiviruses) | Substantial, sometimes near RNA virus levels | 1.7 to 6 kb | Rapid evolution reported [mechanisms are debated] |
| dsDNA viruses (herpesviruses, poxviruses, adenoviruses) | about $10^{-8}$ to $10^{-6}$ | 30 to 300 kb | Proofreading polymerases |

For a genome of length $L$ and per-site error rate $\mu$, the expected number of new mutations per copy is $\mu L$. If errors are independent (Poisson), the probability that a copy has exactly $k$ new mutations is

$$P(k) = \frac{(\mu L)^k e^{-\mu L}}{k!}$$

and the probability of an exact copy is $P(0) = e^{-\mu L}$. Because $\mu L$ for many RNA viruses is near 1 or higher, a large fraction of progeny carry at least one new mutation.

**Mutation spectrum.** Not all changes are equally likely. Transitions (A↔G, C↔U) usually outnumber transversions. Host editing enzymes add directional bias: **APOBEC3** cytidine deaminases cause C→U (G→A on the opposite strand) changes in retroviral and other viral genomes, and **ADAR** enzymes cause A→I (read as G) editing in dsRNA. Both can be antiviral and mutagenic.

**Fitness effects.** Most mutations are deleterious or neutral, and a minority are beneficial. Studies of RNA viruses find that a large share of random single-nucleotide changes reduces fitness, and a sizable fraction is lethal [the precise proportions depend on the virus and assay].

#### Recombination

Recombination exchanges sequences between genomes during co-infection.

| Type | Mechanism | Examples |
| --- | --- | --- |
| Copy-choice (template switching) | The polymerase leaves one template and resumes on another during synthesis | Coronaviruses, picornaviruses, retroviruses (two RNA copies per virion) |
| Break-and-join (non-replicative) | RNA or DNA is cut and rejoined | Some picornaviruses, plant and DNA viruses |
| Homologous recombination (DNA viruses) | Host or viral recombination machinery | Herpesviruses, poxviruses, bacteriophages, geminiviruses |

Recombination can:

- Combine beneficial mutations from different lineages and remove deleterious ones.
- Generate new genotypes at once, as in recombinant vaccine-derived polioviruses that regain neurovirulence by exchanging sequences with related enteroviruses, and in recombinant HIV-1 circulating forms (CRFs).
- Complicate phylogenetic analysis, because different parts of a genome have different histories, so recombination must be detected and modeled before building trees.

#### Reassortment

Segmented viruses (influenza, rotavirus, bunyaviruses, arenaviruses, reoviruses) can swap whole segments. With $n$ segments, there are $2^n$ possible gene constellations in progeny of a co-infection from two parents, of which $2^n - 2$ differ from both parental types:

$$N_{\text{reassortants}} = 2^n - 2$$

For influenza A ($n = 8$) this gives 254, and for rotavirus ($n = 11$) it gives 2046. Many combinations will be nonviable because segments must be compatible in packaging and protein function.

**Antigenic shift** is the abrupt appearance of a new surface antigen combination. The 1957 (H2N2) and 1968 (H3N2) influenza pandemics involved reassortment of avian and human viral segments, and the 2009 (H1N1) pandemic virus had segments from swine, avian and human origins.

#### Gene Gain, Loss and Horizontal Transfer

- **Host gene capture.** Large DNA viruses acquire host genes and use them to modulate immunity. Examples include viral cytokine homologs (poxviruses, herpesviruses), viral Bcl-2 and chemokine receptor homologs, and the viral thymidine kinase. Retroviral oncogenes (*v-src*) are captured host genes (proto-oncogenes).
- **Gene loss.** Viruses in stable niches may discard unneeded genes, leading to reductive evolution (as in some poxviruses adapted to a single host, such as variola virus relative to related orthopoxviruses).
- **Module exchange between lineages.** Many viruses are mosaics. Tailed bacteriophages are famously mosaic, with modules for lysis, head assembly and tail assembly exchanged between lineages. Plant and animal viruses share movement or fusion proteins across otherwise unrelated families.
- **Overlapping reading frames and de novo gene origin.** Compact genomes can create new genes by evolving a new reading frame within an existing gene (for example, potyvirus P3N-PIPO and HBV overlapping genes).

### Population Dynamics of Viral Evolution

#### Quasispecies and the Error Threshold

An RNA virus population within a host is a swarm of related genomes. The **quasispecies** concept (Eigen and Schuster) predicts that selection acts on the whole mutant cloud as a unit, and a master sequence is maintained only if the mutation rate stays below an **error threshold**. A simple approximation gives the maximum genome length that can be maintained:

$$L_{\max} \approx \frac{\ln \sigma}{\mu}$$

Here $\sigma$ is the selective advantage (superiority) of the master sequence and $\mu$ is the per-site error rate. If $\mu L$ exceeds $\ln \sigma$, information is lost (**error catastrophe**). The model is theoretical, and real viruses may differ because of recombination, finite populations, and the structure of fitness landscapes. It supports the rationale for **lethal mutagenesis** with mutagenic nucleoside analogues such as ribavirin and molnupiravir [clinical mechanisms are still being studied].

#### Drift, Bottlenecks and Founder Effects

Transmission, entry into a new organ, and spread through a host can pass only a small number of genomes forward. Such bottlenecks reduce diversity, allow deleterious mutations to rise by chance (**Muller's ratchet** in asexual populations without recombination), and can fix mutations that would otherwise be unlikely. Large populations within hosts nevertheless allow selection to act efficiently inside a host.

#### Selection

| Type of selection | Pressure | Example |
| --- | --- | --- |
| Immune escape (positive selection) | Neutralizing antibodies and T cell responses | Antigenic drift in influenza HA head, HIV Env variable loops, SARS-CoV-2 spike receptor-binding domain changes |
| Receptor adaptation | Host receptor compatibility | Influenza HA changes shifting binding from α2,3- to α2,6-linked sialic acid, SARS-CoV-2 spike adaptation to ACE2 |
| Drug resistance | Antiviral drug pressure | HIV (M184V, K103N), influenza neuraminidase H275Y, herpes thymidine kinase mutants |
| Replication fitness | Polymerase efficiency and temperature | Influenza PB2 E627K for mammalian airway temperature |
| Host restriction factor evasion | Antagonism of APOBEC3G, tetherin, TRIM5α, SAMHD1 | HIV Vif, Vpu, Vpx |
| Transmission fitness | Shedding and stability | Increased transmissibility of some SARS-CoV-2 variants |

Population sampling shows that most sites in viral genomes are under purifying selection, with diversifying selection concentrated at antibody-exposed regions. Measures such as the ratio of nonsynonymous to synonymous substitutions per site ($d_N/d_S$ or $\omega$) are used to detect selection:

$$\omega = \frac{d_N}{d_S}$$

where $\omega < 1$ indicates purifying selection, $\omega = 1$ neutrality, and $\omega > 1$ positive selection. Averaging over a whole gene can hide positive selection at a few sites, so site-specific methods are used.

#### Epistasis and Fitness Landscapes

Effects of mutations often depend on the genetic background (epistasis). A **fitness landscape** maps genotype to fitness. Some mutations are only tolerated after compensatory changes, and the order of acquisition matters. Experimental deep mutational scanning (for example of influenza HA, HIV Env, and SARS-CoV-2 spike) measures the effect of thousands of single mutations on binding, expression and escape, enabling prediction of likely evolutionary paths.

### Measuring Evolution: Phylogenetics and Molecular Clocks

#### Phylogenetic Analysis

Typical workflow:

1. Collect sequences (with sampling dates and locations).
2. Align them (for example, MAFFT, MUSCLE).
3. Test for and handle recombination.
4. Select an evolutionary model (such as GTR+Γ for nucleotides).
5. Infer trees by maximum likelihood (IQ-TREE, RAxML) or Bayesian methods (BEAST, MrBayes).
6. Assess support (bootstrap or posterior probability).
7. Date the tree with a molecular clock and interpret it with tools for transmission and selection.

#### The Molecular Clock

If substitutions accumulate at rate $r$ (substitutions per site per year), the expected genetic distance $d$ between two sequences that diverged $t$ years ago, each evolving along its own lineage, is

$$d = 2rt$$

For a root-to-tip regression with contemporaneous or serially sampled tips, the divergence from the root $d_i$ at sampling time $t_i$ is approximately linear:

$$d_i = r\,(t_i - t_{\text{root}})$$

so the slope estimates the rate and the x-intercept estimates the date of the most recent common ancestor (TMRCA). Strict clocks assume one rate for all lineages. **Relaxed clocks** allow rates to vary among branches (uncorrelated lognormal or exponential models). Tip-dating with serially sampled sequences (heterochronous data) calibrates the clock from the sampling dates, which suits fast-evolving viruses such as influenza, HIV, SARS-CoV-2 and Ebola.

**Substitution rates (representative):**

| Virus | Approximate evolutionary rate (substitutions/site/year) |
| --- | --- |
| Influenza A HA | about $10^{-3}$ to $4\times10^{-3}$ |
| HIV-1 (within-host, env) | about $10^{-3}$ to $10^{-2}$ |
| SARS-CoV-2 | about $10^{-3}$ (around 20 to 30 substitutions per genome per year in early studies) |
| Dengue virus | about $5\times10^{-4}$ |
| Hepatitis B virus | about $10^{-5}$ to $10^{-4}$ (rates inferred over short and long periods differ widely) |
| Herpesviruses | Much lower, about $10^{-8}$ to $10^{-7}$ over deep timescales (co-divergence with hosts) |

Rates measured in sampled populations are typically orders of magnitude higher than rates inferred from deep timescales, because of purifying selection, saturation of sites and the time-dependent rate phenomenon. Consequently, dating of deep viral divergences (for example of whole families) is highly uncertain.

#### Phylodynamics and Genomic Epidemiology

**Phylodynamics** connects phylogenetic tree shape with transmission dynamics. Coalescent and birth-death models estimate growth rates, effective population size and the reproduction number $R_0$ from sequences. In an exponentially growing epidemic, the growth rate $r$ relates to the generation time distribution, and for a simple SIR-type model with generation time $T_g$:

$$R_0 \approx 1 + r\,T_g$$

(an approximation for a roughly exponential generation interval, with details depending on the distribution used). Genomic epidemiology of Ebola (2013–2016), Zika, SARS-CoV-2 and others has traced introductions, spread between regions, and the emergence of variants.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, sans-serif" font-size="13">
<title>Root-to-Tip Regression for a Molecular Clock (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#888">Root-to-Tip Regression for a Molecular Clock (svg_diagram)</text>
<line x1="80" y1="300" x2="700" y2="300" stroke="#444" stroke-width="2" marker-end="url(#arre)" />
<line x1="80" y1="300" x2="80" y2="50" stroke="#444" stroke-width="2" marker-end="url(#arre)" />
<text x="390" y="338" text-anchor="middle" fill="#111">Sampling date (years)</text>
<text x="28" y="175" text-anchor="middle" fill="#111" transform="rotate(-90 28 175)">Root-to-tip genetic distance</text>
<line x1="80" y1="276" x2="680" y2="86" stroke="#b91c1c" stroke-width="3" />
<circle cx="140" cy="262" r="6" fill="#1d4ed8" />
<circle cx="200" cy="250" r="6" fill="#1d4ed8" />
<circle cx="250" cy="226" r="6" fill="#1d4ed8" />
<circle cx="310" cy="222" r="6" fill="#1d4ed8" />
<circle cx="370" cy="190" r="6" fill="#1d4ed8" />
<circle cx="430" cy="178" r="6" fill="#1d4ed8" />
<circle cx="490" cy="150" r="6" fill="#1d4ed8" />
<circle cx="540" cy="148" r="6" fill="#1d4ed8" />
<circle cx="600" cy="116" r="6" fill="#1d4ed8" />
<circle cx="650" cy="104" r="6" fill="#1d4ed8" />
<line x1="80" y1="276" x2="80" y2="300" stroke="#15803d" stroke-width="3" />
<text x="130" y="288" fill="#15803d">Intercept gives root date</text>
<text x="440" y="120" fill="#b91c1c">Slope = evolutionary rate</text>
<circle cx="560" cy="48" r="6" fill="#1d4ed8" />
<text x="574" y="52" fill="#111">Sampled sequence</text>
</svg>

### Evolution of Specific Virus Groups

#### Influenza A

- **Antigenic drift:** Point mutations in HA and NA, selected by population immunity, cause gradual change and require frequent updates to seasonal vaccines. The HA of seasonal H3N2 shows a ladder-like phylogeny, with a single dominant lineage descending from the previous season's lineage, a pattern that reflects continual immune-driven selection.
- **Antigenic shift:** Reassortment introduces new HA or NA subtypes (there are 18 HA and 11 NA subtypes known, most circulating in wild birds).
- **Reservoirs:** Wild aquatic birds are the natural reservoir. Swine, with receptors for both avian and human viruses, are often described as potential mixing vessels, although other hosts can also serve [the relative importance of different hosts is debated].
- **Host adaptation:** Changes in HA receptor binding, PB2 and NP determine whether avian viruses can transmit among mammals.

#### HIV

HIV-1 arose from several independent cross-species transmissions of simian immunodeficiency viruses (SIV) from African primates to humans. **HIV-1 group M**, which causes the global pandemic, derives from SIVcpz in chimpanzees (*Pan troglodytes troglodytes*) in southeastern Cameroon, and phylogenetic dating places the origin of group M around the early twentieth century, with estimates centered near the 1900s to 1920s [estimates depend on the model]. HIV-2 derives from SIVsmm of sooty mangabeys. Within a patient, HIV-1 evolves rapidly, escaping antibodies and CTLs, and populations diversify through mutation and recombination. Subtypes (clades) A to K and circulating recombinant forms differ by 15 to 30% in the envelope gene.

#### SARS-CoV-2 and Other Coronaviruses

- Coronaviruses are widely distributed in bats. SARS-CoV, MERS-CoV and SARS-CoV-2 are examples of spillover to humans, with possible intermediate hosts in some cases (civets for SARS-CoV, dromedary camels for MERS-CoV).
- SARS-CoV-2 evolved over time into **variants of concern** (Alpha, Beta, Gamma, Delta, Omicron and descendants), each carrying clusters of spike and other mutations. Some variants (notably Omicron) arose after a long period of accumulated mutation, possibly in chronically infected immunocompromised individuals or in an unsampled reservoir, and this origin is debated [Unverified]. Recombination between lineages has produced recombinant lineages.
- Coronavirus proofreading lowers the point mutation rate but does not stop rapid adaptation.

#### Hepatitis Viruses, Herpesviruses and Others

- **HCV** shows rapid within-host evolution and has several genotypes that diverged over a long period.
- **Herpesviruses** show strong **co-divergence** with vertebrate hosts, with deep splits (alpha-, beta- and gammaherpesvirus subfamilies) that date back hundreds of millions of years [dates are model-dependent] and species-specific lineages tracking host speciation, so substitution rates over deep timescales are very low.
- **Poxviruses:** Variola virus lost genes through evolution and adapted to humans, whereas related orthopoxviruses retain wider host ranges.
- **Papillomaviruses** show long-term co-divergence with hosts together with occasional host switches.
- **Measles virus** is closely related to rinderpest virus (a morbillivirus of cattle), and the two are thought to share an ancestor that diverged some time between the early centuries CE and the medieval period, though estimates vary widely [Unverified for specific dates].

### Cross-Species Transmission and Emergence

Most emerging viral diseases of humans have animal origins (**zoonoses**). The emergence of a new human virus passes through stages:

```mermaid
flowchart TD
    A["Virus circulating in animal reservoir"] --> B["Exposure of humans or other new host"]
    B --> C{"Productive infection?"}
    C -->|"No"| D["Dead-end exposure, no establishment"]
    C -->|"Yes"| E["Spillover: sporadic cases"]
    E --> F{"Human-to-human transmission?"}
    F -->|"No or limited"| G["Short chains of transmission and stuttering outbreaks"]
    F -->|"Sustained"| H["Epidemic or pandemic spread"]
    G --> I["Adaptive mutations may arise"]
    I --> F
    H --> J["Endemic circulation and ongoing adaptation"]
```

| Stage | Description | Example |
| --- | --- | --- |
| Stage 1 | Pathogen only in animals | Many bat coronaviruses |
| Stage 2 | Animal pathogen causes occasional human infection, no onward transmission | H5N1 avian influenza (to date, limited human-to-human spread), rabies |
| Stage 3 | Limited human-to-human transmission and short chains | MERS-CoV, Nipah virus (some strains), Ebola in small outbreaks |
| Stage 4 | Sustained human-to-human transmission with outbreaks | Ebola epidemic of 2013–2016, SARS-CoV, mpox in recent outbreaks |
| Stage 5 | Exclusively human pathogen | Measles, HIV, SARS-CoV-2 (now with human-to-human endemic circulation), smallpox (eradicated) |

Factors that favor emergence include:

- **Reservoir diversity and viral prevalence.** Bats (an order with exceptional species diversity and long lifespans), rodents and birds host many viruses.
- **Receptor similarity** between host species.
- **Viral traits:** High mutation rate, segmented genomes, broad receptor usage.
- **Ecological and human factors:** Deforestation, agriculture, wildlife trade, urbanization, travel and climate change.
- **Barriers:** Receptor incompatibility, host restriction factors and innate immunity.

The number of mutations needed to jump varies. Some viruses need only a few changes (for example, adaptation of a receptor-binding protein), and others rely on pre-existing compatibility, which means that predicting which viruses will emerge is difficult.

### Co-evolution of Viruses and Hosts

Viruses and hosts are in an evolutionary arms race, often called the **Red Queen** dynamic.

- **Host side:** Restriction factors (APOBEC3, TRIM5α, tetherin, SAMHD1, MX proteins) show strong signatures of positive selection in primates, evidence of long-standing conflicts with viruses.
- **Viral side:** Antagonist proteins (Vif, Vpu, Vpx, Nef, NS1 and others) evolve to counter them.
- **Co-divergence and long-term association:** Viruses such as papillomaviruses, herpesviruses and polyomaviruses show phylogenies that broadly mirror host phylogenies, alongside occasional host switching.
- **Endogenous viral elements:** About 8% of the human genome consists of endogenous retroviral sequences. Sequences from non-retroviral RNA viruses (bornaviruses, filoviruses), parvoviruses and hepadnaviruses are also found in animal genomes. Some have been **co-opted** for host functions, for example the ERV-derived **syncytin** genes involved in placental development, and ERV-derived *Fv1* restriction factor in mice. Endogenous elements serve as molecular "fossils" that provide minimum ages for the viral lineage, since the integration must predate the divergence of host species that share it.

### The Origins of Viruses

There is no direct fossil record of viruses, so hypotheses are based on comparative genomics, structure and biology.

#### Three Classical Hypotheses

| Hypothesis | Core idea | Supporting observations | Difficulties |
| --- | --- | --- | --- |
| **Virus-first (primordial replicators)** | Viruses descend from self-replicating molecules of the pre-cellular RNA world, and precede or co-existed with cells | Ancient RNA replicators, viroids and ribozyme-like elements, structural folds shared across hosts of different domains | Modern viruses depend on cellular machinery, so they would have had to co-evolve with cells. Shared folds do not prove pre-cellular origin. |
| **Escape (progressive)** | Viruses derive from genetic elements (plasmids, transposons, mobile genes) that escaped from cells and gained a capsid | Many viral genes resemble host genes, retroviruses relate to LTR retrotransposons, some phage proteins resemble cellular ones | Hard to explain viral capsid proteins with no cellular homologs |
| **Reduction (regressive)** | Viruses descend from parasitic cellular organisms that lost genes | Giant viruses encode translation and repair genes, and obligate intracellular bacteria (*Rickettsia*, *Chlamydia*) show gene loss | No known intermediate between a cell and a virus, and the capsid lacks cellular ancestors |

Modern views often suggest that **different viral groups have different origins** and that a single origin for all viruses is unlikely. Several researchers propose a "chimeric" or "coevolution" scenario in which viruses and cellular life co-evolved from the earliest replicators, and viral genomes continuously exchanged modules with cellular genomes [Speculation].

#### Evidence from Structure and Protein Folds

Viral capsid proteins fold into a limited number of structural architectures, and these folds are shared by viruses that infect different domains of life even when sequence similarity is undetectable.

| Capsid fold | Viruses | Implication |
| --- | --- | --- |
| **HK97-fold** (major capsid protein) | Tailed bacteriophages (*Caudoviricetes*), archaeal tailed viruses, herpesviruses | Common ancestry between phages and herpesviruses (realm *Duplodnaviria*) |
| **Double jelly-roll** (vertical) | Adenoviruses, giant viruses (*Nucleocytoviricota*), PRD1-like phages, virophages, polinton-like elements | A lineage spanning bacteria, archaea and eukaryotes (realm *Varidnaviria*) |
| **Single jelly-roll** | Many ssRNA viruses (picornaviruses, plant icosahedral viruses, leviviruses, nodaviruses), parvoviruses | Widespread fold among small viruses |
| **Helical nucleocapsid proteins** | Many (−)ssRNA viruses | Several unrelated lineages |

Because capsid structure is conserved more strongly than sequence, structural similarity can reveal relationships older than those detectable by sequence alone, though convergent evolution and structural constraints complicate the interpretation.

#### Evidence from Replication Proteins and Taxonomy

- **RdRp phylogeny.** All RNA viruses (excluding reverse-transcribing viruses) with an RdRp are placed in the realm *Riboviria* (kingdom *Orthornavirae*), which suggests a single origin for this enzyme, probably dating to deep history. RdRps resemble reverse transcriptases structurally, suggesting a shared ancestor of RNA-dependent polymerases possibly related to the RNA world [Speculation].
- **Reverse transcriptase.** Retroviruses, hepadnaviruses, caulimoviruses, LTR retrotransposons and non-LTR retrotransposons share reverse transcriptase homology. Reverse-transcribing viruses are placed in the kingdom *Pararnavirae* within *Riboviria*.
- **Rolling-circle replication initiators (Rep).** Many ssDNA viruses (the realm *Monodnaviria*) use HUH-endonuclease Rep proteins similar to those of bacterial plasmids, supporting an origin from plasmids with captured capsid genes.
- **DNA polymerase and other core proteins.** Large nucleocytoplasmic DNA viruses share a set of core genes.

The ICTV classifies viruses within a hierarchy from realm to species. As of recent releases, six realms were recognized (*Riboviria*, *Monodnaviria*, *Varidnaviria*, *Duplodnaviria*, *Adnaviria* and *Ribozyviria*), and more taxa are added with new data, so the current release should be checked.

| Realm | Genome | Hallmark gene | Example members |
| --- | --- | --- | --- |
| *Duplodnaviria* | dsDNA | HK97-fold major capsid protein, terminase | Herpesviruses, tailed bacteriophages |
| *Varidnaviria* | dsDNA | Double jelly-roll major capsid protein | Adenoviruses, poxviruses, giant viruses, PRD1-like phages |
| *Monodnaviria* | ssDNA (mostly) | HUH-endonuclease Rep | Parvoviruses, geminiviruses, circoviruses, microphages |
| *Riboviria* | RNA, and RT viruses | RdRp or reverse transcriptase | Most RNA viruses, retroviruses, hepadnaviruses |
| *Adnaviria* | dsDNA (archaeal filamentous viruses) | Unique SIRV2-like capsid fold | Archaeal filamentous viruses |
| *Ribozyviria* | Circular ssRNA with ribozymes | Delta antigen, ribozymes | Hepatitis delta virus and relatives |

#### Giant Viruses and the Origin Debate

Giant viruses (*Mimiviridae*, *Pandoraviridae*, *Pithoviridae*) have genomes of 0.5 to 2.5 Mb and encode components of translation, DNA repair and metabolism. Their discovery (mimivirus, 2003) sparked proposals that they descend from a reduced cellular ancestor (reduction hypothesis) or alternatively that their large genomes result from extensive gene acquisition from hosts and other viruses (accretion hypothesis). Phylogenetic analyses of their translation-related genes support acquisition from eukaryotic hosts in several cases, and current evidence leans toward gene gain over cellular descent [the debate is ongoing]. They also host **virophages** (small viruses that parasitize viral factories) and **polintons** (self-synthesizing transposons that probably relate to ancient dsDNA virus ancestors).

#### Viruses and the Origin of Cells and Eukaryotic Features

Several hypotheses link viruses to major events in cellular evolution [all are speculative and debated]:

- **Viral eukaryogenesis:** The idea that a large DNA virus contributed to the origin of the eukaryotic nucleus.
- **Viral origin of DNA:** The suggestion that DNA first evolved in viruses as a defense against host nucleases that degraded RNA genomes.
- **Placenta and syncytins:** Domesticated endogenous retroviral *env* genes are involved in placental formation in mammals, and they evolved independently several times in different lineages.
- **CRISPR and defense:** Bacteria and archaea acquire phage sequences into CRISPR arrays, and some defense systems seem to derive from mobile elements.

### Theoretical Frameworks

#### Evolution of Virulence

The notion that parasites evolve toward harmlessness is not general. The **trade-off hypothesis** argues that virulence is associated with transmission, so selection favors intermediate virulence. With the basic reproduction number written as

$$R_0 = \frac{\beta N}{\alpha + \gamma + \mu}$$

(where $\beta$ is the transmission rate, $\alpha$ the disease-induced mortality, $\gamma$ the recovery rate and $\mu$ the background mortality), an increase in $\beta$ that is linked to higher $\alpha$ gives an optimum at intermediate $\alpha$. Exceptions occur when transmission does not depend on host health (vector-borne, environmentally persistent, or presymptomatic transmission), so high virulence may persist. The case of myxoma virus in Australian rabbits (released in 1950) is a classic example: virulence initially declined to an intermediate level, and both the virus and the rabbits evolved, with resistance rising in rabbits.

#### Within-Host and Between-Host Selection

Selection within a host favors fast replication, whereas selection between hosts favors transmission. They can conflict. Examples include HIV, where viruses that dominate late in infection are not always the ones that are transmitted, and transmitted/founder viruses show features distinct from those found in chronic infection, with a strong genetic bottleneck at transmission.

#### Neutral Theory and Adaptive Evolution

Many substitutions in viral populations are consistent with near-neutral evolution and drift, and adaptive changes are concentrated at a minority of sites. Applying neutral theory, the substitution rate equals the mutation rate for strictly neutral sites:

$$k = \mu$$

while for sites under purifying selection, $k < \mu$, and for positively selected sites, $k > \mu$.

### Practical Applications and Tools

| Application | Description | Examples |
| --- | --- | --- |
| Vaccine strain selection | Predict future antigenic variants | Seasonal influenza (WHO strain selection twice a year), SARS-CoV-2 vaccine updates |
| Drug resistance monitoring | Track resistance mutations | HIV genotyping, influenza neuraminidase inhibitor surveillance |
| Outbreak investigation | Link cases and detect introductions | Ebola, mpox, SARS-CoV-2 genomic surveillance |
| Variant nomenclature | Standardized naming of lineages | Pango lineages, Nextstrain clades, WHO Greek-letter labels |
| Source attribution | Identify animal reservoirs and spillover events | Zoonotic coronaviruses, avian influenza |
| Metagenomics and virus discovery | Find new viruses in environmental and clinical samples | RNA virus diversity surveys, phage discovery |
| Directed evolution and engineering | Evolve phage or vectors for new properties | Phage therapy, AAV capsid engineering |
| Experimental evolution | Serial passage to study adaptation | Phage φX174, vesicular stomatitis virus, poliovirus |

Common software includes **BEAST** (Bayesian evolutionary analysis), **IQ-TREE** and **RAxML** (maximum likelihood trees), **Nextstrain** (real-time tracking), **HyPhy** (selection analysis), **RDP** (recombination detection) and **MAFFT** (alignment).

**Example**

This Python script illustrates three calculations: the chance of an exact copy for several genomes, the number of reassortants, and a root-to-tip regression that estimates a rate and a root date from simulated sampling data.

```python
import math

genomes = {
    "HIV-1": (3e-5, 9700),
    "Influenza A": (2e-5, 13500),
    "SARS-CoV-2": (1e-6, 29900),
    "Herpes simplex virus": (1e-8, 152000),
}
for name, (mu, L) in genomes.items():
    lam = mu * L
    print(f"{name:22s} mu*L = {lam:.4f}  P(exact copy) = {math.exp(-lam):.4f}")

for n in (3, 8, 11):
    print(f"{n} segments -> {2**n - 2} reassortants")

# Root-to-tip regression with simulated data
dates = [2000, 2002, 2004, 2006, 2008, 2010, 2012, 2014]
dist = [0.0120, 0.0159, 0.0199, 0.0238, 0.0281, 0.0320, 0.0359, 0.0401]

n = len(dates)
mx = sum(dates) / n
my = sum(dist) / n
slope = sum((x - mx) * (y - my) for x, y in zip(dates, dist)) / sum((x - mx) ** 2 for x in dates)
intercept = my - slope * mx
root_date = -intercept / slope
print(f"Estimated rate: {slope:.5f} substitutions/site/year")
print(f"Estimated root date: {root_date:.1f}")
```

**Output**

```plaintext
HIV-1                  mu*L = 0.2910  P(exact copy) = 0.7475
Influenza A            mu*L = 0.2700  P(exact copy) = 0.7634
SARS-CoV-2             mu*L = 0.0299  P(exact copy) = 0.9706
Herpes simplex virus   mu*L = 0.0015  P(exact copy) = 0.9985
3 segments -> 6 reassortants
8 segments -> 254 reassortants
11 segments -> 2046 reassortants
Estimated rate: 0.00200 substitutions/site/year
Estimated root date: 1994.0
```

The regression of distance against sampling date gives a slope of about 0.002 substitutions per site per year, and the x-intercept (the date where the distance is zero) estimates the root at about 1994. The error rates and sampling data are illustrative, and real analyses must account for recombination, rate variation among lineages and sampling bias.

### Limits and Uncertainties

- **Time-dependent rates:** Short-term rates overestimate long-term divergence rates, so deep dates are very uncertain.
- **Saturation:** At deep divergences, repeated substitutions at the same site hide the true distance.
- **Recombination and horizontal transfer:** A single tree may not describe the history of the whole genome.
- **Sampling bias:** Sequences are concentrated in humans, domestic animals and well-funded regions, and wild reservoirs remain poorly sampled. The known virosphere is probably a small portion of the real diversity.
- **No fossil record:** Deep origin hypotheses depend on indirect evidence and are not directly testable, so they remain largely speculative.
- **Prediction:** Forecasting which variant or virus will emerge next is limited by epistasis, chance events and incomplete knowledge of fitness landscapes.

### Common Misconceptions

- **"Viruses evolve to become harmless."** Evolution of virulence depends on how it relates to transmission, and there is no general trend to mildness.
- **"Mutation means a virus is becoming more dangerous."** Most mutations are neutral or harmful to the virus. Effects on transmission or severity depend on the particular changes.
- **"Viruses evolve because they need to."** Variation arises at random, and selection acts on it. There is no goal.
- **"All viruses share one common ancestor."** Evidence indicates several independent origins, with no single universal viral ancestor.
- **"Viruses are the oldest life forms" or "viruses are not living, so they do not evolve."** Whether viruses are alive is a matter of definition, but virus populations clearly undergo Darwinian evolution. Their relative age compared with cells is not settled.
- **"RNA viruses lack proofreading, so all mutate at the same speed."** Rates vary by orders of magnitude, and coronaviruses encode proofreading.
- **"Reassortment and recombination are the same."** Reassortment swaps whole segments of segmented genomes, and recombination exchanges parts of continuous nucleic acid molecules.
- **"A virus jumping species means it is adapted to humans."** Spillover is often a dead end, and sustained transmission usually needs further adaptation or favorable ecology.

**Conclusion**

Viral evolution is shaped by rapid mutation (especially in RNA and some ssDNA viruses), frequent recombination and reassortment, gene exchange with hosts and other viruses, and strong selection by host immunity, receptors and drugs. These processes explain antigenic drift and shift, drug resistance, zoonotic emergence and the formation of new variants, and they can be measured with phylogenetics, molecular clocks and experiments. Questions of origins are harder: structural, genomic and phylogenetic evidence points to several independent origins, to ancient relationships that span all domains of life, and to a continual exchange of genetic material between viruses and cells, but the three classical hypotheses (virus-first, escape and reduction) remain unresolved.

**Related Topics**

- Baltimore classification and ICTV taxonomy of viruses
- Quasispecies theory and error catastrophe
- Antigenic drift and antigenic shift in influenza
- Emerging zoonotic diseases and One Health surveillance
- Endogenous retroviruses and domestication of viral genes
- Giant viruses and the origin of eukaryotes
- RNA world hypothesis and the origin of replicators
- Host restriction factors and virus–host arms races
- Phylogenetics, molecular clocks and genomic epidemiology
- Viroids, satellites and defective viral genomes
- Bacteriophage evolution and CRISPR defense