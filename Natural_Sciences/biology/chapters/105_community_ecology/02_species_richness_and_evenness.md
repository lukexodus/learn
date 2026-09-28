## Species Richness and Evenness

### Overview

Species richness and species evenness are the two fundamental, complementary components underlying nearly all measures of community diversity. Richness quantifies how many distinct species are present in a community; evenness quantifies how equitably individuals are distributed among those species. A full characterization of a community's diversity generally requires both, since two communities can share identical richness values while differing dramatically in how dominance is distributed among their constituent species.

### Species Richness

Species richness ($S$) is simply the count of distinct species present within a defined sampling unit, community, or area, without reference to how many individuals belong to each species.

**Key Points**

- Richness is the simplest diversity metric conceptually, but is highly sensitive to sampling effort: larger samples (more individuals, larger area, longer survey duration) generally detect more species, particularly rare ones, so raw richness values are only directly comparable between samples of equivalent sampling effort.
- **Observed richness** (the number of species actually detected in a sample) is typically a downward-biased estimate of **true richness** (the actual total number of species present in the community, including undetected rare species), since some rare species will always escape detection at finite sampling effort.
- **Species richness estimators** (e.g., Chao1, jackknife estimators) use the frequency distribution of rare species in a sample (particularly singletons and doubletons — species represented by only one or two individuals) to statistically project an estimate of true total richness beyond what was directly observed.

### Standardizing Richness Comparisons: Rarefaction and Accumulation Curves

Because richness is sampling-effort-dependent, valid comparison across sites or studies requires standardization:

- **Species accumulation curve**: cumulative richness plotted against cumulative sampling effort (number of individuals, samples, or area); characteristically rises steeply at first (each new sample adds many new species) and decelerates toward an asymptote as effort increases and most detectable species have already been recorded.
- **Rarefaction**: a resampling-based statistical technique that estimates the expected richness a smaller, standardized sample size would have yielded, allowing richness to be validly compared between samples of unequal size by "rarefying" the larger sample(s) down to a common effort level.

```mermaid
flowchart TD
    A["Richness measurement challenge:
    observed richness depends
    on sampling effort"] --> B["Species accumulation curve:
    richness vs. effort,
    approaches asymptote"]
    A --> C["Rarefaction:
    standardize richness
    to common sample size
    for valid comparison"]
    A --> D["Richness estimators
    (e.g., Chao1):
    use rare-species frequency
    to project true richness"]
```

### Species Evenness

Species evenness describes how equally individuals are distributed among the species present, independent of how many species there are. A community in which all species have roughly equal abundance has high evenness; a community dominated by one or a few species with the remainder rare has low evenness (high dominance).

**Pielou's Evenness Index ($J'$)**, the most widely used evenness metric, is calculated by normalizing the Shannon diversity index against the maximum possible diversity value for the observed richness:

$$J' = \frac{H'}{\ln(S)}$$

where $H'$ is the Shannon diversity index value calculated for the community and $S$ is the observed species richness. $\ln(S)$ represents $H'_{max}$, the theoretical maximum Shannon diversity that would occur if all $S$ species were perfectly equally abundant. $J'$ therefore ranges from near 0 (extremely uneven, strongly dominated) to 1 (perfectly even, all species equally abundant).

**Key Points**

- Evenness is a distinct dimension from richness: a two-species community with a 50/50 abundance split has maximum possible evenness ($J' = 1$) for that richness level, regardless of how low its absolute richness is; a 100-species community could have very low evenness if 95% of individuals belong to just one dominant species.
- Because $J'$ is normalized to $\ln(S)$, it allows evenness to be compared across communities with different richness values, isolating the "distributional equity" component that a raw richness count or an unnormalized diversity index would otherwise conflate with richness itself.

### Relating Richness and Evenness to Composite Diversity Indices

Most composite diversity indices (covered more fully under community diversity broadly) mathematically combine richness and evenness into a single number, meaning that the same index value can, in principle, arise from different combinations of the two components — an important caveat when interpreting or comparing index values alone without also examining richness and evenness separately.

- **Shannon Index ($H'$)**: $H' = -\sum p_i \ln(p_i)$ — increases with both greater richness and greater evenness; comparatively more sensitive to the presence and relative abundance of rare species.
- **Simpson's Index ($D$)**: $D = \sum p_i^2$ (with diversity typically reported as $1-D$ or $1/D$) — also increases (in its diversity-oriented form) with richness and evenness, but is comparatively more heavily weighted by the abundance of the most common species present, making it less sensitive than Shannon's index to rare-species richness specifically.

**Example**

Consider two communities, each with $S=4$ species and 100 total individuals:

- Community A: 25, 25, 25, 25 individuals per species (perfectly even) → $J' = 1.0$
- Community B: 91, 3, 3, 3 individuals per species (strongly dominated) → $J'$ is substantially lower, despite identical richness ($S=4$) in both communities.

This illustrates why richness alone is an incomplete descriptor: both communities have the same species count, but very different diversity character once abundance distribution is considered.

### Rank-Abundance Curves as a Visual Tool

A **rank-abundance curve** (Whittaker plot) plots species ranked from most to least abundant (x-axis) against their log-transformed proportional or absolute abundance (y-axis). The curve's overall shape jointly conveys richness (the length of the x-axis, i.e., how many species/ranks are plotted) and evenness (the steepness of the curve's decline: a flatter curve indicates higher evenness, while a steeply declining curve indicates low evenness/high dominance), making it a useful single visualization for both components simultaneously.

### Species Abundance Distribution Models and Evenness Patterns

Different theoretical models of community assembly predict characteristically different evenness patterns:

- The **geometric series (niche pre-emption) model** predicts low evenness, since it assumes sequential, unequal pre-emption of available resources/niche space by successively less-dominant species, often associated with harsh, stressful, or early-successional environments with reduced niche differentiation opportunity.
- The **broken-stick model** predicts comparatively higher evenness, reflecting more simultaneous and equitable niche/resource partitioning among community members.
- **Log-normal distributions**, commonly observed in large, well-sampled, more mature communities, typically fall at an intermediate evenness level between these two extremes.

[Inference] As with community diversity modeling broadly, the fit of any specific community's actual abundance/evenness pattern to one of these theoretical models is an empirical question specific to that community, and should not be assumed a priori based on habitat type alone.

### Ecological and Applied Significance

- **Ecosystem function**: some research has linked higher evenness (independent of richness) to more stable ecosystem functioning under environmental variability, on the reasoning that a more equitable distribution of function-performing biomass across species reduces the risk that loss of any single dominant species will disproportionately disrupt ecosystem processes. [Inference] The strength and generality of this relationship (the biodiversity-ecosystem-function relationship, more broadly) remains an active area of ecological research and is not fully settled across all systems and functions studied.
- **Disturbance and dominance monitoring**: declining evenness (increasing dominance by one or a few species) at otherwise stable richness is often used as an early indicator of community stress, disturbance, or the early stages of a shift toward competitive exclusion, since richness itself can remain temporarily unchanged even as underlying dominance structure shifts.
- **Conservation assessment**: richness alone is an incomplete basis for prioritizing sites for conservation, since a species-rich but highly uneven (dominance-skewed) community may harbor many rare species at population sizes vulnerable to stochastic local extinction, information that an evenness-blind richness count alone would not reveal.

**Conclusion**

Species richness and species evenness together provide a more complete description of community diversity than either component alone: richness captures how many species are present, while evenness captures how equitably those species share the community's individuals. Both require careful attention to sampling effort (via rarefaction and accumulation curves for richness) and to how they combine mathematically within composite diversity indices, since indices such as Shannon's and Simpson's conflate the two components in ways that differ in their relative sensitivity to rare versus dominant species.

**Related Topics**

- Community diversity indices (Shannon, Simpson, Pielou)
- Rank-abundance curves and species abundance distribution models
- Rarefaction and species richness estimation
- Alpha, beta, and gamma diversity
- Biodiversity-ecosystem-function relationships
- Competitive exclusion and dominance structure
- Intermediate disturbance hypothesis