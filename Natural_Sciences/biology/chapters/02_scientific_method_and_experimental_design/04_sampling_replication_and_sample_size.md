## Sampling, Replication, and Sample Size

### Overview

Sampling, replication, and sample size are interconnected statistical and methodological concepts that determine how reliably an experiment or observational study reflects the true underlying biological phenomenon being investigated. Since biologists can rarely study every individual organism within a population, careful sampling design and appropriate replication are essential for drawing valid, generalizable conclusions from a limited dataset.

### Populations and Samples

**Key Points**

- A **population**, in the statistical sense, refers to the entire group of individuals, organisms, or units about which conclusions are to be drawn (distinct from, but related to, the ecological definition of "population" as a group of interbreeding organisms of the same species).
- A **sample** is a subset of the population that is actually measured or observed in a study.
- Statistical inference uses sample data to estimate characteristics (parameters) of the broader population.

**Example:** A researcher studying the average leaf size of a tree species across a national park cannot measure every leaf on every tree (the population); instead, they measure a representative sample (e.g., 200 leaves from 50 randomly selected trees).

### Sampling Methods

| Sampling Method | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Simple random sampling | Every individual has an equal chance of selection | Minimizes selection bias | May be impractical for large/dispersed populations |
| Systematic sampling | Individuals selected at fixed intervals (e.g., every 10th plant along a transect) | Easy to implement in field settings | Can introduce bias if a hidden periodic pattern aligns with sampling interval |
| Stratified sampling | Population divided into subgroups (strata) by relevant characteristic (e.g., habitat type), then randomly sampled within each | Ensures representation of important subgroups | Requires prior knowledge of relevant strata |
| Cluster sampling | Entire naturally occurring groups (clusters) are randomly selected, then all individuals within selected clusters are sampled | Efficient for geographically dispersed populations | Less precise than simple random sampling for a given sample size |
| Convenience sampling | Individuals sampled based on ease of access | Fast, low-cost | High risk of selection bias; often not representative |

**Key Points**

- Random sampling methods are strongly preferred in biological research because they minimize systematic selection bias and support the validity of statistical inference to the broader population.
- Convenience sampling, while common in preliminary or exploratory work, substantially limits how confidently results can be generalized.

**Example:** A field ecologist studying insect diversity across a forest might use stratified sampling — dividing the forest into strata by canopy height (understory, midstory, canopy) and randomly sampling insect traps within each stratum — to ensure adequate representation across all vertical habitat zones.

### Replication

Replication refers to repeating a measurement, treatment, or entire experiment multiple times to assess the consistency (reliability) of results and to distinguish a true biological effect from random variation or measurement error.

#### Types of Replication

| Type | Description | Purpose |
| --- | --- | --- |
| Biological replicates | Independent biological subjects/samples subjected to the same treatment (e.g., separate individual organisms, separate cell cultures) | Captures natural biological variability between individuals |
| Technical replicates | Repeated measurements of the *same* biological sample under identical conditions | Assesses precision/consistency of the measurement technique itself |

**Key Points**

- Biological and technical replicates address different sources of variability and are not interchangeable — a study with only technical replicates (e.g., measuring the same blood sample five times) cannot support conclusions about variability between individual organisms.
- Adequate biological replication is essential for generalizing results beyond the specific individuals studied.

**Example:** In a gene expression study, sequencing the same RNA extract three times (technical replicates) confirms measurement precision, whereas sequencing RNA extracted independently from three different mice given the same treatment (biological replicates) confirms that the observed expression change is consistent across individual organisms, not an artifact of one animal's unique physiology.

### Sample Size

Sample size ($n$) refers to the number of independent observations, subjects, or replicates included in a study.

**Key Points**

- Larger sample sizes generally increase the precision of estimates (narrower confidence intervals) and the statistical power to detect a true effect if one exists.
- Insufficient sample size increases the risk of a **Type II error** (failing to detect a real effect — a false negative).
- Excessively large, unnecessary sample sizes can raise ethical concerns (e.g., unnecessary use of animal subjects) and resource costs without proportionally improving conclusions.

#### Statistical Power

Statistical power is the probability that a study will correctly detect a true effect (i.e., correctly reject a false null hypothesis) when one genuinely exists. Power is influenced by:

1. Sample size (larger $n$ → higher power)
2. Effect size (larger true effects are easier to detect)
3. Variability within the data (lower variability → higher power)
4. Significance threshold chosen (commonly $\alpha = 0.05$)

**Key Points**

- A common convention in biological and biomedical research targets a statistical power of at least 0.80 (80% probability of detecting a true effect of a specified size), though the appropriate target can vary by field and study context.

### Sources of Error Related to Sampling

| Error Type | Description |
| --- | --- |
| Sampling error | Natural, unavoidable difference between a sample statistic and the true population parameter, due to only measuring a subset rather than the whole population |
| Selection bias | Systematic error introduced when the sampling method causes certain individuals to be over- or under-represented |
| Measurement error | Inaccuracy introduced by the measuring instrument or method itself |

**Key Points**

- Sampling error can be reduced (though never fully eliminated) by increasing sample size and using proper random sampling methods.
- Selection bias is a systematic problem that increasing sample size alone does *not* correct — it must be addressed through proper sampling design.

### Diagram: Sampling and Replication Workflow (svg_diagram)

```mermaid
flowchart TD
    A["Target Population (svg_diagram)"] --> B{Sampling Method}
    B -->|Random / Stratified / etc.| C["Sample (n individuals)"]
    C --> D["Biological Replicates
independent subjects per group"]
    D --> E["Technical Replicates
repeated measurement per sample"]
    E --> F["Statistical Analysis"]
    F --> G["Inference back to
Target Population"]
```

### Worked Example: Determining Adequate Sample Size

**Scenario:** A researcher wants to test whether a new supplement increases growth rate in fish.

| Design Consideration | Application |
| --- | --- |
| Biological replicates | Multiple individual fish per group (not just one large tank measured once) |
| Technical replicates | Repeating the weight measurement of each fish 2–3 times to reduce measurement error |
| Sampling method | Randomly assign fish from a common stock population to treatment vs. control groups |
| Sample size determination | Use a power analysis (based on expected effect size and variability from pilot data or prior literature) to calculate the minimum $n$ needed to reliably detect the expected effect |

### Common Pitfalls

- **Pseudoreplication**: Treating multiple non-independent measurements (e.g., several measurements from a single tank shared by many fish, or multiple samples from one animal) as if they were independent biological replicates — this artificially inflates the apparent sample size and can lead to false conclusions of statistical significance.
- **Underpowered studies**: Studies with too few biological replicates may fail to detect true effects, and, if they do report significant findings, may substantially overestimate the true effect size.
- **Non-representative sampling**: Even a large sample size cannot correct for a fundamentally biased sampling method (e.g., only sampling from one unusually favorable habitat and generalizing to an entire species' range).

[Inference] The specific minimum sample size or replicate number considered acceptable varies considerably by biological subfield (e.g., molecular biology experiments, field ecology surveys, and clinical trials each have different conventional standards and practical constraints), and is typically determined through formal power analysis rather than a single universal rule.

**Next Steps**

- Variables and Experimental Controls
- Statistical Significance and Hypothesis Testing
- Correlation vs. Causation
- Data Collection and Types of Bias
- Peer Review and Scientific Publication
- Descriptive vs. Inferential Statistics