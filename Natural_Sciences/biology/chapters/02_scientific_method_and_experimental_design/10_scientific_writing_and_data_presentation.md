## Scientific Writing and Data Presentation


### Overview

Scientific writing and data presentation encompass the conventions, structures, and best practices for communicating biological research clearly, accurately, and reproducibly to other scientists. Effective scientific communication is not merely a stylistic concern — it directly affects whether research findings can be correctly understood, critically evaluated, and reproduced by others, making it an integral component of rigorous scientific practice.

### Principles of Scientific Writing

**Key Points**

- Scientific writing prioritizes clarity, precision, and objectivity over stylistic elaboration.
- Claims should be explicitly supported by data or citations; unsupported assertions weaken scientific credibility.
- Writing should be reproducible in the sense that a knowledgeable reader could, in principle, replicate the described methods based on the information provided.

#### Core Stylistic Conventions

| Convention | Description |
| --- | --- |
| Precision | Use specific, quantitative language rather than vague qualifiers (e.g., "increased by 23%" rather than "increased significantly") |
| Objectivity | Minimize subjective or emotionally loaded language; let data support conclusions |
| Passive vs. active voice | Historically, passive voice ("the samples were collected") was standard; many modern journals now encourage active voice ("we collected the samples") for clarity, though conventions vary by journal and field |
| Past tense for methods/results | Describe what was done and found using past tense, since these refer to completed actions |
| Present tense for established facts | Use present tense when referring to generally accepted scientific knowledge (e.g., "DNA is a double helix") |
| Consistent terminology | Use the same term consistently for a given concept throughout a document, rather than varying vocabulary for stylistic effect |
| Defined abbreviations | Spell out all abbreviations and acronyms at first use, followed by the abbreviation in parentheses |

### Structure of a Scientific Manuscript (IMRaD)

As detailed under primary literature evaluation, most biological research manuscripts follow the standard **IMRaD** structure:

- **Introduction** — establishes background, rationale, and the specific research question/hypothesis
- **Methods** — describes procedures in sufficient detail for replication
- **Results** — reports findings objectively, generally without interpretation
- **Discussion** — interprets findings, addresses limitations, and situates results within the broader field

Additional standard components include the **Title**, **Abstract**, **Acknowledgments**, and **References**.

### Writing an Effective Abstract

**Key Points**

- The abstract is typically the most-read portion of a paper and must independently convey the study's purpose, approach, key findings, and significance in a concise format (often 150–300 words, depending on journal requirements).
- A well-structured abstract generally follows a mini-IMRaD format: brief background/rationale, methods summary, key results, and a concluding statement of significance.

### Writing the Methods Section

**Key Points**

- The Methods section must provide sufficient procedural detail — including experimental design, subjects/samples, reagents/equipment, and statistical analyses — to allow an independent researcher to replicate the study (directly connecting to reproducibility; see: Reproducibility and Research Integrity).
- Statistical methods should be explicitly stated, including which tests were used and why, rather than only reporting final p-values in the Results.

### Writing the Results Section

**Key Points**

- Results should be presented in a logical order (often following the sequence of experiments/questions established in the Introduction), reporting what was found without extensive interpretation.
- Data should be presented using appropriate combination of text, tables, and figures — avoiding unnecessary redundancy between these formats (e.g., not restating every numerical value from a table in the body text).

### Writing the Discussion Section

**Key Points**

- The Discussion should interpret results in the context of the original hypothesis and existing literature, address study limitations candidly, and avoid overstating conclusions beyond what the data support.
- A well-constructed discussion explicitly distinguishes established conclusions from speculative interpretation, and — per the accuracy standards of rigorous scientific communication — labels genuinely uncertain claims appropriately rather than presenting speculation as fact.

### Principles of Effective Data Presentation

#### Tables

- Used to present precise numerical data, particularly when readers may need exact values.
- Should include clear column/row headers, units of measurement, and a descriptive caption/title.
- Statistical summary values (mean, standard deviation, sample size) should be clearly labeled.

#### Figures

Figures are generally preferred over tables when the goal is to convey a trend, pattern, comparison, or relationship visually rather than exact numerical values.

| Figure Type | Best Used For |
| --- | --- |
| Bar graph | Comparing discrete categories or group means |
| Line graph | Showing trends or changes over a continuous variable (e.g., time) |
| Scatter plot | Showing the relationship between two continuous variables |
| Box plot | Displaying data distribution, median, quartiles, and outliers |
| Histogram | Displaying the frequency distribution of a single continuous variable |
| Pie chart | Showing proportional composition (used sparingly in scientific writing; often considered less precise than bar graphs for comparison) |

**Key Points**

- Every figure and table should include a self-contained caption that allows it to be understood independently of the main text, including what was measured, sample size, and any statistical notation used (e.g., error bars, significance markers).
- Axes must be clearly labeled with the variable name and units of measurement.
- Error bars (e.g., standard deviation, standard error, or confidence intervals) should be included where appropriate, and the specific type of error bar used should be explicitly stated in the caption.

### Diagram: Structure of a Scientific Manuscript (svg_diagram)

```mermaid
flowchart TD
    A["Title & Abstract (svg_diagram)"] --> B["Introduction
Background, rationale, hypothesis"]
    B --> C["Methods
Detailed, replicable procedures"]
    C --> D["Results
Objective findings: text, tables, figures"]
    D --> E["Discussion
Interpretation, limitations, significance"]
    E --> F["References"]
```

### Citing Sources and Avoiding Plagiarism

**Key Points**

- All ideas, data, and direct language drawn from other sources must be properly cited, following the citation format required by the target journal or publication (e.g., author-date or numbered reference systems).
- Paraphrasing another author's work without proper citation, or reproducing text closely without quotation and attribution, constitutes plagiarism — a serious breach of research integrity (see: Reproducibility and Research Integrity).

### Statistical Reporting Conventions

| Element | Reporting Convention |
| --- | --- |
| p-values | Typically reported with the specific value (e.g., "$p = 0.023$") rather than only as "significant" or "not significant" |
| Effect size | Increasingly expected alongside p-values, since statistical significance alone does not indicate the magnitude or practical importance of an effect |
| Confidence intervals | Often reported to convey the precision/uncertainty of an estimate (e.g., "mean difference = 4.2 units, 95% CI [2.1, 6.3]") |
| Sample size | Explicitly reported for each analysis (e.g., "$n = 45$ per group") |

### Common Weaknesses in Scientific Writing

- **Vague or unsupported claims**: Asserting a conclusion without corresponding data or citation.
- **Overstating significance**: Conflating statistical significance with large or biologically meaningful effect size.
- **Poor figure/table design**: Missing axis labels, units, legends, or unclear captions that force the reader to search the main text for basic interpretation.
- **Redundancy**: Repeating the same information across text, tables, and figures unnecessarily.
- **Inconsistent terminology**: Using multiple different terms for the same concept, creating ambiguity for the reader.
- **Burying the main finding**: Failing to clearly and prominently state the key result, particularly in the abstract and discussion.

### Data Visualization Best Practices

**Key Points**

- Visualizations should accurately represent the underlying data without visually exaggerating or minimizing effects (e.g., truncated y-axes can visually distort the apparent magnitude of a difference and should be used cautiously and transparently, if at all).
- Color and formatting choices should prioritize clarity and accessibility (e.g., colorblind-friendly palettes) over decorative appeal.
- Avoid unnecessary visual complexity ("chartjunk") — such as excessive 3D effects or decorative elements — that does not add informational value and can obscure the underlying data pattern.

[Inference] Specific formatting requirements (citation style, figure formatting, word limits, statistical reporting conventions) vary considerably between individual journals and disciplines within biology; authors are generally expected to consult and follow the specific author guidelines of their target publication venue.

**Next Steps**

- Reading and Evaluating Primary Literature
- Reproducibility and Research Integrity
- Statistical Significance and Hypothesis Testing
- Peer Review and Scientific Publication
- Descriptive vs. Inferential Statistics
- Correlation vs. Causation