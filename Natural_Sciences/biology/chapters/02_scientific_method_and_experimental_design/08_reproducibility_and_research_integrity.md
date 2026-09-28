## Reproducibility and Research Integrity


### Overview

Reproducibility and research integrity together constitute the methodological and ethical foundation that ensures scientific findings can be trusted, built upon, and appropriately applied. Reproducibility concerns whether independent researchers can obtain consistent results using the same or comparable methods, while research integrity encompasses the broader set of ethical principles and practices governing honest, transparent, and responsible conduct of scientific research.

### Reproducibility, Replicability, and Repeatability

**Key Points**

- These related terms are sometimes used inconsistently across the scientific literature, but a commonly adopted distinction (following frameworks such as that used by the U.S. National Academies of Sciences) separates them as follows.

| Term | Definition | Example |
| --- | --- | --- |
| Repeatability | The same researcher, using the same methods, equipment, and data, obtains consistent results | A single lab re-runs its own assay on the same samples and gets the same reading |
| Reproducibility | An independent researcher, using the original data and methods/code, obtains the same results | A different lab re-analyzes the original dataset with the original statistical code and gets the same conclusions |
| Replicability | An independent researcher, collecting new data using the same general methods, obtains consistent findings/conclusions | A different lab conducts a new, independent experiment testing the same hypothesis and finds a similar effect |

[Inference] Because terminology conventions differ somewhat between disciplines and organizations, some sources use "reproducibility" and "replicability" in the reverse sense from the definitions above; students should attend to how a specific textbook or field defines these terms.

### Why Reproducibility Matters

- Reproducible findings provide the foundation for cumulative scientific progress — subsequent research builds on prior results with confidence.
- Reproducibility acts as a safeguard against both honest error and research misconduct, since independently repeated failures to replicate a finding prompt scrutiny.
- Non-reproducible findings that inform real-world applications (e.g., clinical treatments, drug development, public policy) can have serious practical consequences if acted upon prematurely.

### The "Reproducibility Crisis"

Beginning in the early 2010s, systematic efforts to replicate published findings — particularly in psychology, but extending into portions of biomedical and preclinical biological research — revealed that a substantial proportion of published results could not be successfully replicated by independent research teams. This phenomenon became widely known as the **reproducibility crisis** (or replication crisis).

**Key Points**

- Large-scale, coordinated replication projects (e.g., systematic attempts to replicate landmark studies) found notably lower replication success rates than would be expected if all original findings reflected true, robust effects.
- The reproducibility crisis prompted substantial methodological reform across multiple scientific fields, including calls for larger sample sizes, pre-registration of study designs, and greater data/code transparency.

[Inference] The precise scope and severity of the reproducibility crisis, and the degree to which it applies uniformly across different biological subfields (e.g., basic cell biology versus large-scale ecological studies versus clinical trials), remains an area of ongoing methodological discussion; some fields and subfields have documented replication issues more extensively than others.

### Contributing Factors to Reproducibility Problems

| Factor | Description |
| --- | --- |
| Underpowered studies | Small sample sizes increase the risk that a statistically significant result reflects chance rather than a true effect |
| Publication bias | Preferential publication of positive/significant findings distorts the overall evidence base and can indirectly incentivize practices that inflate apparent effects |
| p-hacking | Exploiting flexibility in data analysis (e.g., testing multiple statistical approaches until a significant result is found) without disclosing this exploratory process |
| HARKing | "Hypothesizing After Results are Known" — presenting a post-hoc explanation as though it had been the original, pre-specified hypothesis |
| Lack of methodological detail | Insufficient reporting of experimental protocols, reagents, or statistical methods, making independent replication difficult |
| Lack of data/code sharing | Original data and analysis code not made available, preventing independent verification |
| Biological/reagent variability | Genuine variability in biological materials (e.g., cell line contamination, antibody specificity issues) contributing to inconsistent results across labs |

### Research Integrity: Core Principles

Research integrity refers to the ethical conduct of research, encompassing honesty, transparency, accountability, and responsible practices throughout the research process.

**Key Points**

- Widely referenced frameworks for research integrity typically emphasize several core values: honesty, rigor, transparency, fairness, and accountability, though specific formulations vary by institution and organization.

#### Research Misconduct

Formal definitions of research misconduct (e.g., as used by U.S. federal research integrity offices) typically center on three specific categories:

| Category | Definition |
| --- | --- |
| Fabrication | Making up data or results that were never actually collected |
| Falsification | Manipulating research materials, equipment, processes, or altering/omitting data such that the research is not accurately represented |
| Plagiarism | Presenting another person's ideas, results, or words as one's own without appropriate credit |

**Key Points**

- Honest error and legitimate differences of scientific interpretation or judgment are explicitly distinguished from research misconduct in most formal definitions — misconduct requires intentional or reckless deviation from accepted research practices.

### Questionable Research Practices (QRPs)

Distinct from formal misconduct, questionable research practices refer to a broader set of behaviors that, while not always classified as outright fabrication or falsification, undermine the reliability and integrity of research findings.

- Selective reporting of only favorable results (while omitting non-significant findings from the same study)
- Inappropriate authorship practices (e.g., honorary authorship, ghost authorship)
- Insufficiently disclosed conflicts of interest
- Data manipulation short of outright falsification (e.g., excluding inconvenient data points without justification)
- Duplicate publication of the same data/findings across multiple papers without disclosure

### Diagram: Threats to and Safeguards for Research Integrity (svg_diagram)

```mermaid
flowchart TD
    A["Research Process (svg_diagram)"] --> B[Study Design]
    B --> C[Data Collection]
    C --> D[Data Analysis]
    D --> E[Reporting/Publication]
    B -.->|Threat: underpowered design| F[Reduced Reproducibility]
    D -.->|Threat: p-hacking, HARKing| F
    E -.->|Threat: publication bias,
selective reporting| F
    B ===|Safeguard: pre-registration| G[Improved Integrity
& Reproducibility]
    D ===|Safeguard: transparent,
pre-specified analysis| G
    E ===|Safeguard: open data/code,
peer review| G
```

### Practices That Promote Reproducibility and Integrity

| Practice | Description |
| --- | --- |
| Pre-registration | Publicly documenting the hypothesis, methods, and planned analysis before data collection begins, reducing opportunities for post-hoc alteration |
| Open data | Making raw datasets publicly available for independent verification and reanalysis |
| Open/shared code | Sharing analysis scripts and computational workflows to enable exact reproduction of statistical results |
| Detailed methods reporting | Providing sufficiently detailed protocols (reagents, equipment, conditions) to enable independent replication |
| Adequate statistical power | Using appropriately large sample sizes, informed by power analysis, to reduce the risk of spurious findings |
| Replication studies | Conducting and publishing independent replication attempts, including studies that fail to replicate prior findings |
| Peer review | Independent expert evaluation of study design, methods, and conclusions prior to publication |
| Registered reports | A publishing format in which study design and analysis plan are peer-reviewed and accepted for publication *before* results are known, reducing publication bias |

### The Role of Peer Review

Peer review — the evaluation of a research manuscript by independent experts in the field prior to publication — serves as a key (though imperfect) quality-control mechanism, intended to identify methodological flaws, unsupported conclusions, or ethical concerns before findings are disseminated to the broader scientific community.

**Key Points**

- Peer review does not guarantee reproducibility or catch all instances of misconduct or error, but functions as one layer within a broader system of checks that includes post-publication scrutiny, replication efforts, and correction/retraction mechanisms.

### Correcting the Scientific Record

When errors, irreproducibility, or misconduct are identified after publication, several formal mechanisms exist to correct the scientific record:

- **Correction/erratum** — a published notice correcting a specific error while the main findings remain valid
- **Retraction** — formal withdrawal of a publication due to serious errors, irreproducibility, or misconduct that undermines the validity of the findings
- **Expression of concern** — a formal notice alerting readers to potential (but not yet fully resolved) issues with a publication

[Inference] The rate at which reproducibility issues are ultimately identified and formally corrected likely varies considerably depending on a study's visibility, field, and the resources available for replication efforts — many irreproducible findings in the broader literature may go undetected or uncorrected due to the practical difficulty and limited direct incentive for conducting replication studies.

**Next Steps**

- Peer Review and Scientific Publication
- Statistical Significance and Hypothesis Testing
- Bias, Confounding, and Blinding
- Sampling, Replication, and Sample Size
- Bioethics and Ethical Frameworks in Biology
- Data Collection and Analysis in Biological Research