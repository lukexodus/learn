## Diversity Indices

### Overview

Diversity indices are mathematical formulas that combine species richness and relative abundance (evenness) into a single summary statistic describing the diversity of a biological community. They allow quantitative comparison of diversity across sites, time points, or treatments in a way that raw species counts alone cannot achieve, since they account for how individuals are distributed among species rather than simply how many species are present.

### Why Composite Indices Are Needed

Species richness alone treats a community with 10 species at nearly equal abundance identically in "richness terms" to a community with 10 species in which one species comprises 90% of individuals — despite these being intuitively very different in diversity character. Composite diversity indices resolve this by mathematically incorporating the proportional abundance ($p_i$) of each species $i$, where $p_i = n_i / N$ ($n_i$ = number of individuals of species $i$; $N$ = total individuals in the sample), alongside richness ($S$, the total number of species).

### Shannon Diversity Index (Shannon-Wiener Index)

$$H' = -\sum_{i=1}^{S} p_i \ln(p_i)$$

Originally derived from information theory (as a measure of uncertainty/entropy), $H'$ increases with both greater species richness and greater evenness. $H'$ has no fixed upper bound; its value depends on both $S$ and the evenness of the $p_i$ distribution, with a theoretical maximum of $\ln(S)$ occurring when all species are perfectly equally abundant.

**Key Points**

- Typical values for most natural communities fall between approximately 1.5 and 3.5, though the index is unbounded and values outside this range are possible depending on richness and evenness. [Inference] These typical ranges are commonly cited rules of thumb rather than fixed mathematical limits, and appropriate reference ranges vary by taxon and habitat type.
- $H'$ is comparatively sensitive to the presence of rare species (since even a rare species contributes to the summation, though its small $p_i$ limits its individual contribution), making it a commonly preferred index when rare-species representation is of particular interest.
- The natural logarithm ($\ln$) is the most common base used, though $\log_2$ or $\log_{10}$ are also used in some studies; the choice of logarithm base changes the numerical value obtained but not the underlying ranking of communities compared using the same base consistently.

### Simpson's Diversity Index

$$D = \sum_{i=1}^{S} p_i^2$$

$D$ represents the probability that two individuals randomly selected (with replacement) from the community belong to the same species. Because higher $D$ therefore indicates lower diversity (a higher chance of drawing two same-species individuals, consistent with strong dominance), $D$ is typically transformed for reporting as a diversity-oriented metric:

- **Simpson's Index of Diversity**: $1 - D$, representing the probability that two randomly selected individuals belong to different species.
- **Simpson's Reciprocal Index**: $1/D$, representing the effective number of equally abundant species that would produce the observed value of $D$.

**Key Points**

- Simpson's index is comparatively more heavily weighted toward the abundance of common/dominant species (since squaring $p_i$ disproportionately emphasizes larger values), making it less sensitive to rare-species richness than the Shannon index.
- A sample-based correction (replacing $p_i^2$ with $\frac{n_i(n_i-1)}{N(N-1)}$ in the summation) is commonly used for finite sample sizes to reduce small-sample bias in the estimate.

### Pielou's Evenness Index

$$J' = \frac{H'}{\ln(S)} = \frac{H'}{H'_{max}}$$

Normalizes the observed Shannon index value against $H'_{max}$ (the maximum Shannon diversity achievable for the observed richness $S$, occurring under perfect evenness), yielding a value bounded between 0 and 1 that isolates the evenness component of diversity, independent of richness.

```mermaid
flowchart TD
    A["Diversity index selection"] --> B{"Primary concern?"}
    B -->|Rare species
    representation| C["Shannon Index (H'):
    sensitive to rare species"]
    B -->|Dominance/common
    species structure| D["Simpson's Index (D or 1/D):
    sensitive to dominant species"]
    B -->|Evenness specifically,
    independent of richness| E["Pielou's Evenness (J'):
    normalized H' / ln(S)"]
    C --> F["Report alongside
    raw richness (S) for
    full interpretability"]
    D --> F
    E --> F
```

### Hill Numbers: A Unifying Framework

**Hill numbers** (also called the effective number of species) provide a mathematically unifying framework in which Shannon, Simpson, and species richness itself are special cases of a single general formula, parameterized by an order $q$ that determines the relative sensitivity to rare versus common species:

$$^{q}D = \left(\sum_{i=1}^{S} p_i^{q}\right)^{1/(1-q)}$$

- At $q=0$: $^{0}D = S$ (species richness; all species weighted equally regardless of abundance).
- As $q \to 1$: $^{1}D = e^{H'}$ (the exponential of the Shannon index — the "Shannon diversity" expressed as an effective species number).
- At $q=2$: $^{2}D = 1/D$ (Simpson's reciprocal index — the "Simpson diversity" expressed as an effective species number).

**Key Points**

- Hill numbers are expressed in consistent units (effective number of equally abundant species), which makes them more directly and intuitively comparable across different orders $q$ and across different studies than comparing raw $H'$ and $D$ values, which are on different numerical scales and are not simple linear transformations of one another.
- Increasing use of the Hill number framework in the more recent ecological literature is intended in part to address inconsistencies and interpretive difficulties associated with directly comparing raw index values (e.g., $H'$ and $D$) that do not share common units or straightforward proportional relationships. [Inference] The degree to which this framework has fully supplanted traditional index reporting varies by subfield and journal convention.

### Rarefaction and Sample-Size Sensitivity

All diversity indices are influenced to varying degrees by total sample size ($N$), since richness (a component of most indices) is itself sampling-effort dependent. **Rarefaction** — statistically standardizing samples to a common, smaller size before calculating diversity — is the standard method for making index-based comparisons valid across samples of unequal size; comparing raw index values calculated from very differently sized samples without this correction can produce misleading conclusions about relative diversity.

### Choosing and Reporting an Index

**Key Points**

- No single index is universally "correct"; the choice should be guided by the specific ecological question (rare-species conservation concern → Shannon-type index; dominance/functional-structure concern → Simpson-type index; evenness specifically → Pielou's $J'$).
- Best practice in diversity reporting generally includes presenting richness ($S$), an evenness measure, and a composite index together (or the full Hill number profile across several values of $q$) rather than relying on a single composite number alone, since a single index value cannot be uniquely decomposed back into its underlying richness and evenness contributions.
- Statistical comparison of diversity index values between sites or treatments (e.g., via bootstrap confidence intervals or specific hypothesis-testing frameworks for diversity indices) is necessary to determine whether an observed difference is likely to reflect a real ecological difference versus sampling variation, rather than comparing point estimates alone.

### Applied Uses

- **Biomonitoring**: diversity indices are widely used as ecological health indicators in water quality assessment (e.g., benthic macroinvertebrate diversity as an indicator of stream health), habitat disturbance monitoring, and restoration-outcome tracking.
- **Comparative community ecology**: used to compare diversity across habitat types, along environmental or disturbance gradients, or across time in long-term ecological monitoring programs.
- **Conservation prioritization**: diversity metrics inform (though do not alone determine) site prioritization decisions, generally in combination with other considerations such as rarity/endemism, threatened species presence, and beta-diversity contribution to regional (gamma) diversity.

**Conclusion**

Diversity indices provide standardized, quantitative tools for summarizing community diversity by combining species richness and relative abundance information, with the Shannon and Simpson indices representing the two most widely used traditional approaches, differing primarily in their relative sensitivity to rare versus dominant species. Pielou's evenness index isolates the abundance-distribution component specifically, while the Hill number framework offers a more recent, unifying approach that expresses richness, Shannon, and Simpson diversity as special cases of a single general formula in consistent, directly comparable units.

**Related Topics**

- Species richness and evenness
- Rarefaction and richness estimation
- Alpha, beta, and gamma diversity
- Rank-abundance curves and species abundance distribution models
- Hill numbers and effective species number
- Biomonitoring and bioindicator species
- Biodiversity-ecosystem-function relationships