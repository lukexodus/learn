## Reading Primary Scientific Literature


### Overview and Learning Path

**Primary scientific literature** consists of original reports of research written by the people who did the work. In biology, the standard form is the peer-reviewed **research article**. Reading these articles is a skill separate from reading a textbook: textbooks present settled conclusions, while articles present specific evidence, methods, and arguments that the reader must evaluate.

**Learning progression:**

1. Prerequisites: the vocabulary needed to read an article.
2. Concrete first look: what a primary article is and how it differs from other sources.
3. Anatomy of an article, section by section.
4. A staged reading strategy.
5. Reading figures, methods, and statistics.
6. Evaluating claims, evidence, and limitations.
7. Worked annotation example, note-taking, and common pitfalls.

---

### Prerequisites

We need these first, because every later section assumes them.

| Term | Definition | Why it is needed |
| --- | --- | --- |
| **Hypothesis** | A testable, tentative explanation for an observation. | Articles are organized around testing hypotheses. |
| **Prediction** | A specific, observable outcome expected if the hypothesis is true. | Experiments are designed to check predictions. |
| **Variable** | A factor that can change. The **independent variable** is manipulated; the **dependent variable** is measured. | Needed to read any experimental design. |
| **Control** | A condition that differs from the experimental condition only in the factor being tested (or that receives no treatment). | Lets readers judge whether an effect is real. |
| **Sample** and **replicate** | A sample is the set of individuals or measurements taken. A replicate is a repeat of a measurement or experiment. | Needed to interpret statistics. |
| **Data** and **evidence** | Data are recorded observations or measurements. Evidence is data used to support or refute a claim. | The article's central argument links the two. |
| **Model system** | A species or preparation chosen for study (e.g., *E. coli*, *Drosophila*, mouse, cultured cell line). | Determines how far results can be generalized. |
| **Peer review** | Evaluation of a manuscript by independent experts before publication. | Affects how much trust to place in a source (see limits below). |

---

### Starting Concretely: Three Sources, One Topic

Consider three descriptions of the same finding about a drug that slows bacterial growth:

| Source | Example statement | Type |
| --- | --- | --- |
| Introductory textbook | "Some antibiotics block bacterial cell wall synthesis." | Tertiary source (general summary) |
| Review article | "Over the last decade, studies have described several resistance mechanisms to cell-wall-targeting antibiotics." | Secondary source (synthesizes many studies) |
| Research article | "Treating *E. coli* strain X with 4 µg/mL compound Y reduced colony counts by 90% compared with untreated controls (n = 3)." | Primary source (original data) |

**Observations to extract:**

- The primary source is the most specific. It names the organism, the dose, the comparison, and the number of replicates.
- The more specific the claim, the more a reader can check it.
- A claim in a textbook usually traces back to one or more primary articles.

**Principle:** A primary article is a package of a question, a method, data, and an argument. Reading it means reconstructing that package and judging whether the argument follows from the data.

---

### Source Types

| Type | Definition | Examples | Typical use |
| --- | --- | --- | --- |
| **Primary** | Original research reported by those who conducted it | Research articles, preprints, theses, conference papers presenting new data | Evaluating evidence directly |
| **Secondary** | Interprets and synthesizes primary sources | Review articles, meta-analyses, systematic reviews | Getting an overview, finding primary sources |
| **Tertiary** | Compiles information from primary and secondary sources | Textbooks, encyclopedias, databases | Learning foundations |

Some article types blur the lines. A **meta-analysis** statistically combines results of many primary studies and is usually considered a secondary source, although it generates new quantitative results. A **methods paper** or **data/resource paper** is primary but reports tools or datasets instead of testing a hypothesis. A **case report** describes a single instance (common in clinical literature).

**Preprints** are manuscripts posted publicly before peer review (for biology, bioRxiv and medRxiv are widely used servers). They are primary sources but have not been through formal peer review, so readers should check whether a peer-reviewed version has been published and whether the content changed.

---

### Anatomy of a Research Article

Most biology articles follow the **IMRaD** structure: **I**ntroduction, **M**ethods, **R**esults, **a**nd **D**iscussion. Exact section names and order vary by journal (for example, some journals place Methods at the end).

```mermaid
flowchart TD
    T["Title and Abstract: the whole story in brief"] --> I["Introduction: the question and why it matters"]
    I --> M["Methods: how the data were produced"]
    M --> R["Results: what was observed"]
    R --> D["Discussion: what it means and its limits"]
    D --> RF["References: where claims originate"]
    D --> S["Supplementary materials: extra data and details"]
```

#### Section-by-Section Guide

| Section | What it contains | Key questions to ask |
| --- | --- | --- |
| **Title** | The main subject, sometimes the main claim | Is it descriptive ("X affects Y") or a stated conclusion? Does the strength of wording match the evidence? |
| **Authors and affiliations** | Who did the work, where, and often their contributions | Is the group established in this area? Are there stated funding sources or competing interests? |
| **Abstract** | A short summary of question, methods, results, and conclusions | Use it to decide whether to read on. Never treat it as a substitute for the full text. |
| **Introduction** | Background, the knowledge gap, and the study's aim or hypothesis | What was known? What specific gap is being filled? What exactly is being asked? |
| **Methods** | Organisms, materials, procedures, measurements, and statistical analysis | Could someone repeat this? Are controls appropriate? How was the sample size chosen? |
| **Results** | Observations, usually organized around figures and tables | What was actually measured? What do the numbers show before any interpretation? |
| **Discussion** | Interpretation, comparison to earlier work, limitations, and future directions | Do the conclusions follow from the results? Are alternative explanations considered? |
| **Acknowledgments, funding, and conflict-of-interest statements** | Support and potential biases | Could the funder benefit from a particular result? |
| **References** | Cited sources | Are key claims supported by primary sources? |
| **Supplementary materials** | Additional figures, tables, raw data, protocols | Do the details support what the main text claims? |

**Key distinction:** The **Results** section reports *what was found*. The **Discussion** section reports *what the authors think it means*. Keeping these two separate is one of the central skills of critical reading.

---

### A Staged Reading Strategy

Experienced scientists rarely read a paper linearly from the first line to the last. A staged approach saves time and improves understanding.

```mermaid
flowchart TD
    A["Stage 1: Survey - title, abstract, headings, figures, conclusion"] --> B{"Relevant to your purpose?"}
    B -- "No" --> X["Set aside or record citation"]
    B -- "Yes" --> C["Stage 2: Question - read Introduction, state the question in your own words"]
    C --> D["Stage 3: Evidence - study figures and tables with the Methods"]
    D --> E["Stage 4: Interpretation - read Discussion, compare with your own conclusions"]
    E --> F["Stage 5: Evaluate - strengths, limitations, alternatives"]
    F --> G["Stage 6: Record and connect - notes, summary, links to other papers"]
```

#### Stage 1: Survey (5 to 10 minutes)

- Read the title and abstract.
- Skim headings and subheadings.
- Look at every figure and table with its caption.
- Read the final paragraph of the Introduction and the opening of the Discussion.
- Decide whether the article is relevant to your purpose.

#### Stage 2: Question

- Read the Introduction.
- Write one sentence for each: the **gap** (what is unknown), the **question or hypothesis**, and the **approach**.

#### Stage 3: Evidence

- Work through the figures one at a time (see the figure-reading section below).
- Consult the Methods only as needed to understand how each figure's data were produced.
- Before reading the authors' text, write your own one-sentence interpretation of each figure.

#### Stage 4: Interpretation

- Read the Discussion.
- Compare the authors' interpretation to yours. Where do they differ, and why?

#### Stage 5: Evaluate

- Apply the evaluation checklist below.

#### Stage 6: Record and Connect

- Write a short summary and keep structured notes (see the note-taking section).

**Reading purpose changes the depth.** A quick check for a background fact needs only Stage 1. Critiquing a paper or building on its methods needs all six stages.

---

### Handling Vocabulary and Density

Primary articles are dense, and unfamiliar terms are normal at first.

- **Underline unfamiliar terms** during Stage 1, then look up the ones that block understanding. Use a textbook, glossary, or a recent review article.
- **Expand abbreviations** the first time they appear. Many papers define abbreviations once and never repeat them. A running glossary in your notes helps.
- **Read gene and protein names correctly.** Conventions differ across organisms. In many model organisms, gene symbols are italicized and protein symbols are not (e.g., a gene may be written in italics and its protein product in regular type). Capitalization rules vary by species, so check the journal or database convention.
- **Do not skip Methods entirely.** Even if you cannot follow every technique, you can usually identify the organism, the groups compared, what was measured, and how many replicates were used.
- **Use a review article first** if the field is entirely new to you. Reading a review gives background so the primary article makes more sense.

---

### Reading Figures and Tables

Figures are usually the core of the evidence. A systematic routine prevents misreading.

#### The Figure Reading Routine

1. **Read the title and legend** to learn what the panel shows.
2. **Identify the axes**: what is on x and y, what are the units, and is the scale linear or logarithmic?
3. **Identify the groups or conditions**: what does each color, symbol, or bar represent?
4. **Find the controls** and the comparison being made.
5. **Look at the data shape**: trend, spread, outliers, and number of points.
6. **Check for error bars** and read the legend to see what they represent (standard deviation, standard error of the mean, or confidence interval).
7. **Note the sample size** ($n$) and how many independent experiments it represents.
8. **Write your own interpretation** before reading the authors' description.

#### Common Figure Types in Biology

| Figure type | What it displays | What to check |
| --- | --- | --- |
| **Bar chart** | Group means or counts | Individual data points may be hidden; check error bars and $n$ |
| **Box plot** | Median, quartiles, and range | Check what the whiskers represent (this differs between conventions) |
| **Scatter plot** | Relationship between two numerical variables | Pattern, outliers, whether a fitted line is justified |
| **Line graph / time course** | Change over time | Number of time points and sampling intervals |
| **Dose-response curve** | Effect as a function of concentration | Whether the curve saturates; the dose range tested |
| **Survival (Kaplan-Meier) curve** | Proportion surviving over time | Group sizes and number of events |
| **Gel or blot image** | Separation of DNA, RNA, or protein | Loading control, replicate blots, whether bands were quantified |
| **Microscopy image** | Cell or tissue structure, localization | Scale bar, whether images are representative, whether quantification is provided |
| **Heat map** | Matrix of values by color | Color scale, normalization, clustering method |
| **Phylogenetic tree** | Inferred evolutionary relationships | Support values on branches, outgroup used |
| **Schematic / model figure** | The authors' proposed mechanism | A model is an interpretation, not data |

#### Error Bars

Different error bars represent different things.

| Error bar | Meaning | Note |
| --- | --- | --- |
| **Standard deviation (SD)** | Spread of the individual measurements | Describes variability of the data |
| **Standard error of the mean (SEM)** | Uncertainty of the estimated mean | Smaller than SD for the same data when $n > 1$ |
| **Confidence interval (CI)** | Range that is expected to contain the true value with a stated procedure and confidence level | The 95% CI is common |

The relationship between SD and SEM is:

$$SEM = \frac{SD}{\sqrt{n}}$$

**Worked Example:** If $SD = 6$ and $n = 9$, then $SEM = 6/\sqrt{9} = 2$. The same data would be drawn with error bars three times smaller if SEM were plotted instead of SD. For this reason, always read the legend before judging how large the variation appears.

---

### Reading Methods Critically

The Methods section tells you how much to trust the Results.

**Questions to ask:**

- **Model system:** Which organism, cell line, or preparation was used? How closely does it relate to the question (e.g., a cultured cell line versus an intact animal)?
- **Design:** What was manipulated (independent variable), and what was measured (dependent variable)?
- **Controls:** Were there negative controls (expected no effect), positive controls (expected effect), and vehicle or sham controls?
- **Randomization and blinding:** Were subjects assigned to groups at random? Were measurements made by someone unaware of group identity?
- **Sample size:** How many individuals or independent experiments? Was there a justification such as a power calculation?
- **Replication:** Distinguish **biological replicates** (independent samples from different individuals or independent cultures) from **technical replicates** (repeated measurements of the same sample). Technical replicates measure the precision of a procedure, not biological variability.
- **Pseudoreplication:** Treating non-independent measurements as independent (for example, counting many cells from one culture dish as if each were an independent experiment) inflates apparent sample size.
- **Reagents and data availability:** Are materials (antibodies, strains, software versions) identified? Are raw data or code deposited in a public repository?
- **Ethics:** Is there a statement of ethical approval for animal or human work?

---

### Reading Statistics

You do not need to be a statistician to read results, but you need a working grasp of a few ideas.

#### Core Concepts

- **Null hypothesis ($H_0$):** the default assumption that there is no effect or difference.
- **$p$-value:** the probability of obtaining results at least as extreme as those observed, *assuming the null hypothesis is true*. It is **not** the probability that the null hypothesis is true, and it is not the probability that the result occurred "by chance alone" in a simple sense.
- **Significance threshold ($\alpha$):** a pre-chosen cutoff, often $0.05$, below which results are called statistically significant. The value 0.05 is a widely used convention, not a law of nature.
- **Effect size:** the magnitude of the difference. Statistical significance does not tell you whether the difference is biologically important.
- **Confidence interval:** conveys the range of plausible values for an effect, giving more information than a $p$-value alone.

#### Worked Example: Reading a Comparison

An article reports that treated mice weighed on average 2.1 g less than control mice (95% CI: 0.3 to 3.9 g; $p = 0.03$; $n = 10$ per group).

- The difference is statistically significant at $\alpha = 0.05$.
- The CI is wide: the true difference could plausibly be as small as 0.3 g (perhaps biologically trivial) or as large as 3.9 g.
- With only 10 animals per group, the estimate is imprecise.
- Reasonable conclusion: there is some evidence of an effect, but its size is uncertain.

#### Common Statistical Concerns

| Concern | Description |
| --- | --- |
| **Multiple comparisons** | Running many tests raises the chance of at least one false positive. Corrections (e.g., Bonferroni, false discovery rate) should be applied. |
| **Small sample size** | Low power, wide uncertainty, and exaggerated estimated effects among results that pass the threshold. |
| **Selective reporting** | Reporting only analyses that "worked." Look for pre-registration or a clear analysis plan. |
| **Wrong test for the data** | Using a test whose assumptions (e.g., independence, approximate normality) are not met. |
| **Correlation versus causation** | An association does not show that one variable causes another. Causal claims need an appropriate design, such as manipulation of the variable. |
| **Multiple testing in omics studies** | Studies measuring thousands of genes or proteins need explicit control of false discoveries. |

**Rule of thumb:** Ask "How big is the effect, how uncertain is it, and how many independent samples support it?" before asking "Is $p < 0.05$?"

---

### Claims, Evidence, and Reasoning

A research article makes an argument. To evaluate it, separate its parts.

| Element | Definition | Example |
| --- | --- | --- |
| **Claim** | A statement the authors want you to accept | "Protein P is required for cell migration." |
| **Evidence** | The data offered in support | "Cells lacking P migrated 70% less distance than control cells in a scratch assay (Figure 3)." |
| **Reasoning** | The logic connecting evidence to claim | "Because loss of P reduced migration and re-expressing P restored it, P is required." |
| **Alternative explanations** | Other ways the data could be explained | "The knockdown method may have had off-target effects; cells may have been less healthy overall." |

**Strength of evidence:** Different designs support different strengths of conclusion. In general:

- *Necessity* claims ("X is required for Y") are supported by loss-of-function experiments.
- *Sufficiency* claims ("X is enough for Y") are supported by gain-of-function experiments.
- *Rescue* experiments (restoring the lost factor reverses the effect) strengthen specificity.
- *Correlational* observations alone support association, not mechanism.

**Scope of conclusions:** Check that the conclusions match the system studied. A result in cultured cells does not automatically apply to whole organisms, and a result in one species does not automatically apply to another.

---

### Evaluation Checklist

Use these questions after the six-stage reading.

| Area | Questions |
| --- | --- |
| **Question** | Is the question clear and significant? Is the hypothesis testable? |
| **Design** | Does the design actually address the question? Are the controls adequate? |
| **Data quality** | Are sample sizes adequate? Are replicates biological? Are data shown clearly, ideally with individual data points? |
| **Analysis** | Are statistical methods appropriate and fully described? Are corrections for multiple tests applied? |
| **Interpretation** | Do conclusions follow from the results without overreaching? Are alternatives considered? |
| **Limitations** | Do the authors discuss weaknesses honestly? What did you notice that they did not? |
| **Transparency** | Are data, code, and materials available? Are funding and conflicts of interest declared? |
| **Context** | How does this fit with other studies? Do other groups report similar results? |
| **Significance** | What does this change about what is known? What would be the next experiment? |

---

### Beyond the Single Paper

A single article is rarely the final word.

- **Replication:** Independent reproduction of a result increases confidence. Failure to replicate does not automatically mean the original was wrong, but it signals a need for caution.
- **Weight of evidence:** Conclusions are strongest when multiple independent studies, using different methods, converge.
- **Peer review limits:** Peer review is a quality filter, not a guarantee of correctness. Reviewers usually work from the submitted manuscript and do not repeat the experiments.
- **Corrections and retractions:** Journals publish corrections (errata) and retractions. Check the journal page or a retraction database before relying heavily on a paper.
- **Journal prestige is not a measure of correctness.** Impact factor describes average citation rates of a journal, not the quality of an individual article.
- **Predatory journals** charge fees without providing genuine peer review. Check whether a journal is indexed in recognized databases and whether it follows publishing ethics guidelines.
- **Publication bias:** Studies with positive or striking results are more likely to be published than null results, which can distort the literature.
- **Citation checking:** Look at who cites the paper and whether later work supports, qualifies, or contradicts it.

---

### Finding and Managing Literature

#### Where to Search

| Resource | Notes |
| --- | --- |
| **PubMed / MEDLINE** | Large database of biomedical and life science literature, with controlled vocabulary (MeSH) terms |
| **Google Scholar** | Broad, multi-disciplinary search with citation counts |
| **Web of Science / Scopus** | Subscription databases with citation tracking |
| **bioRxiv / medRxiv** | Preprint servers for biology and medicine |
| **PubMed Central, Europe PMC, and open-access journals** | Sources of free full-text articles |
| **Discipline-specific databases** | Such as GenBank, UniProt, or organism databases for data and annotated records |

#### Search Strategy

1. Start with a **review article** on the topic to learn key terms and find landmark primary papers.
2. Use **keywords and synonyms** combined with Boolean operators (AND, OR, NOT).
3. Use **filters** such as date, article type, and species.
4. Practice **citation chaining**: follow the references backward (older works) and "cited by" links forward (newer works).
5. Record the citation details immediately.

#### Reference Management

Reference managers (for example, Zotero, Mendeley, or EndNote) store citations, attach PDFs, and format bibliographies. Choose one early and use it consistently.

#### Citation Basics

Different fields use different citation formats. Two common patterns:

- **Author-date** (e.g., Smith and Jones, 2020).
- **Numbered** (e.g., [1], with a numbered reference list).

Follow the format your course or journal requires.

---

### Worked Annotation Example (Fictional Article)

The following is a **fictional** example created for teaching. The article, data, and conclusions are invented for illustration only.

**Fictional abstract:**

> "Gene *rtx1* is expressed in zebrafish fin tissue. Fin amputation increases *rtx1* expression. Morpholino knockdown of *rtx1* reduced fin regrowth by 60% at 7 days post-amputation compared with a control morpholino ($n = 20$ fish per group). We conclude that *rtx1* is required for fin regeneration."

**Annotation using the claim–evidence–reasoning approach:**

| Component | Annotation |
| --- | --- |
| **Gap / question** | Is the gene *rtx1* involved in fin regeneration? |
| **Claim** | *rtx1* is required for fin regeneration. |
| **Evidence cited** | Expression rises after amputation (correlational); knockdown reduces regrowth by 60% compared with control (loss-of-function). |
| **Reasoning** | If a gene is needed, reducing it should impair regeneration, and it did. |
| **Strengths to note** | A control morpholino was used; a quantitative outcome was measured; $n = 20$ per group. |
| **Questions to raise** | Was measurement blinded? Is $n = 20$ fish, or 20 fish from one clutch (a possible pseudoreplication issue)? Was knockdown efficiency verified? Were off-target effects excluded (for example, by a second non-overlapping morpholino or a rescue experiment)? Was fish survival and general health affected? |
| **Scope** | The conclusion is stated for fin regeneration in zebrafish at the tested time point. Generalization to other tissues or species would require more evidence. |
| **Wording check** | "Required" is a necessity claim. The evidence shown supports a necessity claim only if the knockdown is specific, which is not yet demonstrated in this abstract. |

This example shows that a detailed claim can be partly supported while key checks remain open. The annotated questions give the reader a list of things to look for in the full Methods and Results.

---

### Note-Taking and Summarizing

#### A Structured Note Template

```plaintext
Citation: Authors, year, title, journal, DOI
Purpose of reading: why I am reading this paper
Question / hypothesis: one sentence
Model system and approach: organism, key methods
Main findings (one line per figure): 
  Fig 1: ...
  Fig 2: ...
Authors' conclusion: one or two sentences
My assessment: strengths, limitations, alternative explanations
Open questions / next experiments: ...
Link to other papers or my own work: ...
Terms to look up: ...
```

#### Writing a Summary

A good summary of a primary article answers five questions in a short paragraph, in your own words:

1. **What** was the question?
2. **How** was it addressed?
3. **What** was found?
4. **What** do the authors conclude?
5. **What** are the main limitations or open questions?

Paraphrase rather than copying phrases from the article, and cite the source. Copying text without attribution is plagiarism, even if a few words are changed.

---

### Common Pitfalls and How to Avoid Them

| Pitfall | Description | Remedy |
| --- | --- | --- |
| **Reading only the abstract** | The abstract simplifies and may omit limitations. | Read the figures and Results for any claim you rely on. |
| **Reading linearly without a purpose** | Slow, with low retention. | Use the staged strategy and set a purpose. |
| **Accepting the Discussion as fact** | The Discussion is interpretation. | Form your own conclusion from the Results first. |
| **Ignoring controls** | Without controls, effects cannot be interpreted. | Always identify the control for each comparison. |
| **Equating significance with importance** | Small effects can be statistically significant, and large effects can be non-significant in small samples. | Look at effect size and confidence intervals. |
| **Overgeneralizing** | Applying results from a model system to everything. | Restate the claim limited to the system tested. |
| **Confusing correlation and causation** | Association is not mechanism. | Look for manipulation (intervention) experiments. |
| **Treating one paper as definitive** | Single studies can be wrong or limited. | Seek independent confirmation and reviews. |
| **Skipping supplements** | Key controls and raw data are often in the supplement. | Check the supplementary materials for crucial claims. |
| **Giving up over vocabulary** | Jargon is a barrier, not a verdict on your ability. | Build a glossary and read a review first. |
| **Paraphrasing too closely** | Leads to unintentional plagiarism. | Write from your notes, not from the text. |

---

### Using AI Tools and Summaries Responsibly

AI-based tools can produce summaries or explanations of articles. These can help with orientation, but general behavior of such tools is a point where caution is justified. [Inference] Based on commonly reported patterns, automated summaries may omit limitations, misstate numbers, or invent details such as citations, so they should be verified against the article itself. This is a general observation about observed patterns and not a measured claim about any specific tool. Treat any summary, whether human-written or automated, as a starting point and check key claims against the original text.

---

### Practice Exercise

**Task:** Choose any open-access research article in biology and complete these steps.

1. Read only the title and abstract. Predict what the main figures will show.
2. Write the gap, question, and approach in three sentences after reading the Introduction.
3. For each main figure, write your own interpretation before reading the authors' text.
4. Identify each control and the sample size ($n$) for every figure.
5. Write one claim, the supporting evidence, and one alternative explanation.
6. Complete the structured note template and write a five-sentence summary.

**Self-check:** If you can explain the paper's question, evidence, and limitations to a classmate without looking at the text, you have understood it.

---

### Summary Table

| Topic | Core idea |
| --- | --- |
| Source types | Primary sources report original data; secondary sources synthesize; tertiary sources compile. |
| IMRaD structure | Introduction, Methods, Results, and Discussion organize most research articles. |
| Staged reading | Survey, question, evidence, interpretation, evaluate, record. |
| Figures | Read axes, groups, controls, error bars, and $n$ before the authors' text. |
| Methods | Check model system, controls, replication type, blinding, and sample size. |
| Statistics | Consider effect size and uncertainty, not only $p$-values. |
| Claims and evidence | Separate the claim, the evidence, the reasoning, and alternatives. |
| Beyond one paper | Replication, convergence of evidence, and awareness of bias matter. |

**Key Points**

- A primary article is an argument supported by data, and reading it means reconstructing and evaluating that argument.
- Read in stages and with a purpose; study figures and Methods before accepting the Discussion.
- Always identify controls, sample size, the type of replicates, and what error bars represent.
- Weigh effect size and uncertainty alongside statistical significance.
- No single paper is definitive; confidence grows through independent replication and converging evidence.

**Conclusion**

Reading primary literature is a trainable skill built on a small set of habits: set a purpose, survey before reading in depth, interpret the data yourself before reading the authors' interpretation, and judge the strength of the evidence against the size of the claim. Over time, familiarity with a field's vocabulary and methods makes articles faster to read, but the evaluative habits remain the same.

**Next Steps**

- Practice the staged reading strategy on two or three open-access articles in an area of interest.
- Learn the basics of experimental design and common statistical tests.
- Practice writing structured summaries and short critiques.

**Related Topics**

- The Scientific Method and Hypothesis Testing
- Experimental Design, Controls, and Replication
- Descriptive and Inferential Statistics for Biology
- Data Visualization and Figure Design
- Literature Search Strategies and Databases
- Scientific Writing and Citation Practices
- Research Ethics, Reproducibility, and Open Science
- Peer Review, Retractions, and Publication Bias
- Meta-Analysis and Systematic Reviews