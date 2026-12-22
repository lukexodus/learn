## Scientific Writing and Communication


### Overview

**Scientific writing and communication** is the discipline of reporting biological research, in written, oral, and visual forms, so that results can be understood, evaluated, reproduced, and built upon. Communication is the final step of the scientific process and the mechanism by which individual findings become collective knowledge. Research that is not communicated clearly cannot be critiqued, replicated, or integrated into the wider body of evidence.

| Dimension | Purpose | Typical Output |
| --- | --- | --- |
| Primary literature | Report original research with methods and data | Research article, short communication, preprint |
| Secondary literature | Synthesize and interpret published work | Review article, meta-analysis, textbook |
| Grant and proposal writing | Justify and plan future research | Specific aims, research plan, budget justification |
| Oral communication | Present work to live audiences | Conference talk, seminar, thesis defense |
| Visual communication | Convey results compactly | Poster, figure, graphical abstract |
| Public communication | Convey science to non-specialists | Lay summary, news article, outreach, policy brief |
| Data and code sharing | Enable reproducibility | Repositories, data papers, protocols |

**Key Points**

- Scientific writing prioritizes **clarity, precision, accuracy, and brevity** over literary style.
- Claims must be proportionate to the evidence, and uncertainty must be stated explicitly.
- Writing is both a communication task and a thinking tool: drafting often exposes gaps in logic and analysis.
- Standards vary across journals, disciplines, and funders, so authors must consult the specific author guidelines for each venue.

### The Scientific Communication Cycle

```mermaid
flowchart TD
    A["Research question and data"] --> B["Draft manuscript"]
    B --> C["Internal review by co-authors"]
    C --> D["Preprint (optional)"]
    C --> E["Journal submission"]
    D --> E
    E --> F["Editorial screening"]
    F -->|"Reject"| G["Revise and resubmit elsewhere"]
    F -->|"Send for review"| H["Peer review"]
    H --> I{"Decision"}
    I -->|"Accept"| J["Publication"]
    I -->|"Revise"| K["Revision and response to reviewers"]
    K --> H
    I -->|"Reject"| G
    G --> E
    J --> L["Data reuse, replication, citation, critique"]
    L --> A
```

### Part 1: Principles of Effective Scientific Writing

#### Core Qualities

| Quality | Meaning | Practical Technique |
| --- | --- | --- |
| Clarity | The reader understands the point on first reading | One main idea per paragraph, topic sentences |
| Precision | Words and numbers mean exactly what is intended | Define terms, give units and uncertainty |
| Concision | No unnecessary words | Remove filler and redundancy |
| Accuracy | Statements match the data | Check every number against source output |
| Objectivity | Evidence drives conclusions | Avoid loaded language and overstatement |
| Logical flow | Ideas progress in a justified order | Signposting, transitions, consistent terminology |

#### Sentence-Level Guidance

- **Prefer active voice when the actor matters**, and use passive voice deliberately when the object or process is the focus (for example, methods descriptions). Modern style guides generally accept first-person pronouns ("we measured") where they improve clarity, although some journals and fields still prefer impersonal phrasing.
- **Put the subject and verb close together** and place the most important information at the end of the sentence (the "stress position").
- **Use concrete verbs** rather than nominalizations.
- **Use consistent terminology.** Changing a term midway (for example, "sample," then "specimen," then "replicate") signals to the reader that a different thing is meant.
- **Avoid unexplained jargon and abbreviations.** Define each abbreviation at first use, and limit their number.

**Example**

| Weak | Improved |
| --- | --- |
| "An investigation of the inhibition of enzyme activity was performed." | "We tested whether the compound inhibits enzyme activity." |
| "It is believed by many that the results are due to temperature." | "Temperature likely explains the results (see Discussion)." |
| "The data show a big increase in growth." | "Growth increased by 42% (95% CI: 35–49%)." |
| "Due to the fact that the cells were stressed, they died." | "Stressed cells died." |

**Conclusion:** The improved versions are shorter, state the actor and action, and replace vague qualifiers with measured values.

#### Hedging and Claim Strength

Claims should be matched to the strength of evidence.

| Evidence Level | Appropriate Language |
| --- | --- |
| Direct, replicated, experimental | "demonstrates," "shows," "causes" (if causal design supports it) |
| Strong but observational | "is associated with," "is consistent with," "suggests" |
| Indirect or preliminary | "may," "could," "is compatible with" |
| Speculative | "we speculate that," clearly labeled as such |

Overhedging (qualifying every statement) is as problematic as overclaiming, because it obscures what is actually supported.

#### Paragraph Structure

A well-formed paragraph typically follows a pattern:

1. **Topic sentence** stating the main point.
2. **Support** with evidence, data, or reasoning.
3. **Interpretation** explaining why the evidence matters.
4. **Transition** linking to the next idea.

#### Common Grammar and Usage Points in Biology

| Issue | Guidance |
| --- | --- |
| Latin binomials | Italicize genus and species. Capitalize the genus only (*Escherichia coli*). Abbreviate the genus after first use (*E. coli*). |
| Gene versus protein symbols | Conventions vary by organism. For example, human gene symbols are italicized uppercase (*BRCA1*) and protein symbols are non-italic uppercase (BRCA1), while mouse genes use italicized capitalized symbols (*Brca1*). Follow the relevant nomenclature committee. |
| "Data" | Traditionally plural ("the data show"), though singular usage is increasingly accepted. Follow journal style. |
| "Significant" | Reserve for statistical significance, and state the test and $p$-value. Use "substantial" or "marked" for non-statistical magnitude. |
| Units | Use SI units with a space between number and unit (for example, 5 mL, 37 °C). |
| Numbers | Many styles spell out numbers under ten in prose but use numerals with units. Follow journal style. |
| "Which" versus "that" | "That" introduces restrictive clauses, and "which" introduces non-restrictive clauses set off by commas. |
| Dangling modifiers | "Using PCR, the gene was amplified" implies the gene used PCR. Prefer "Using PCR, we amplified the gene." |

### Part 2: Structure of a Research Article (IMRaD)

Most experimental and observational biology papers follow the **IMRaD** format: Introduction, Methods, Results, and Discussion, preceded by a title and abstract and followed by references.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-label="The hourglass structure of a scientific paper">
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Hourglass Structure of a Research Paper (svg_diagram)</text>
<polygon points="60,50 580,50 450,110 190,110" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<text x="320" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Introduction</text>
<text x="320" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#37474f">broad context, narrowing to the specific question</text>
<rect x="190" y="110" width="260" height="40" fill="#fff59d" stroke="#f9a825" stroke-width="1.5" />
<text x="320" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Methods</text>
<rect x="190" y="150" width="260" height="40" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="320" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Results (narrowest point)</text>
<polygon points="190,190 450,190 580,260 60,260" fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5" />
<text x="320" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Discussion</text>
<text x="320" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#37474f">specific findings, widening to broad implications</text>
<text x="320" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Scope narrows from general to specific, then widens again.</text>
</svg>

#### Title

- Informative and specific, stating the system and main finding or approach.
- Avoid unnecessary phrases ("A study of..."), unexplained abbreviations, and excessive length.
- Include key terms that aid discoverability in search engines and databases.

| Weak Title | Stronger Title |
| --- | --- |
| "A Study of Plants and Drought" | "Deep Root Architecture Increases Drought Survival in Wild Barley Populations" |
| "Effects of Drug X" | "Drug X Reduces Tumor Growth in a Mouse Xenograft Model of Pancreatic Cancer" |

#### Abstract

An abstract is a self-contained summary, typically 150–300 words (limits vary by journal). A structured abstract commonly contains:

| Component | Content |
| --- | --- |
| Background | The gap or problem, in one or two sentences |
| Objective | The specific aim or hypothesis |
| Methods | Design, sample, key techniques |
| Results | Principal quantitative findings with effect sizes and uncertainty |
| Conclusion | Main interpretation and significance |

Abstracts should not contain information absent from the main text, should avoid citations (in most styles), and should be written last.

#### Introduction

The introduction justifies the study. A common three-move structure (often called the CARS model):

1. **Establish the territory:** Why is the topic important?
2. **Establish the niche:** What is unknown, contested, or unresolved?
3. **Occupy the niche:** State the objective, hypothesis, and approach.

Keep the review of literature focused on what the reader needs to understand the question, and end with a clear statement of aims or hypotheses.

#### Methods

The methods section must enable **reproducibility**: a competent researcher should be able to repeat the work. Typical subsections include study site or organisms, experimental design, materials and reagents, procedures, and data analysis.

**Methods checklist**

| Element | Details to Report |
| --- | --- |
| Organisms and samples | Species, strain or genotype, source, age, sex, sample size, collection permits |
| Ethics | Institutional approvals for animal or human research, consent procedures |
| Reagents and equipment | Supplier, catalog or version numbers, concentrations |
| Procedures | Sequential steps, temperatures, durations, controls |
| Design | Randomization, blinding, replication, unit of replication |
| Statistics | Tests used, software and version, significance threshold, handling of outliers and missing data |
| Data and code | Accession numbers and repository locations |

Cite established methods rather than repeating them in full, but describe any modifications.

#### Results

The results section presents findings **without interpretation** (interpretation belongs in the Discussion, although some journals use combined "Results and Discussion").

- Organize results by question or hypothesis, not by chronological order of experiments.
- Direct the reader to figures and tables, and state the key observation rather than merely pointing to the figure.
- Report effect sizes, uncertainty, sample sizes, and test statistics.
- Include negative and unexpected results relevant to the question.
- Do not repeat every number from a table in the text.

**Example**

| Weak | Improved |
| --- | --- |
| "Figure 2 shows the results." | "Treated plants grew 31% taller than controls (Fig. 2A; $t_{22} = 4.1$, $p < 0.001$, Cohen's $d = 1.7$)." |

#### Discussion

The discussion interprets the findings and places them in context.

1. Restate the principal finding briefly.
2. Compare with prior work, explaining agreement and disagreement.
3. Propose mechanisms or explanations, labeling speculation as such.
4. Acknowledge **limitations** honestly (sample size, confounding, generalizability).
5. State implications and future directions.
6. End with a concise conclusion.

#### Acknowledgments, Funding, Conflicts, and Author Contributions

Reporting should include funding sources, competing interests, and individual author contributions. Many journals use the **CRediT** (Contributor Roles Taxonomy) system, with 14 defined roles such as conceptualization, data curation, formal analysis, and writing.

#### Other Article Types

| Type | Characteristics |
| --- | --- |
| Review article | Synthesizes literature, identifies gaps, may be narrative or systematic |
| Systematic review and meta-analysis | Pre-specified search, inclusion criteria, and quantitative pooling, reported following guidelines such as PRISMA |
| Short communication or letter | Brief report of a focused finding |
| Methods or protocol paper | Detailed procedure, emphasizing reproducibility |
| Data descriptor | Describes a dataset and how it was generated |
| Registered report | Methods and analysis plan peer-reviewed before data collection |
| Case report | Detailed description of a single case, common in clinical biology |
| Commentary or perspective | Opinion and interpretation, clearly distinguished from data |

### Part 3: Presenting Data in Text, Tables, and Figures

#### Choosing the Format

| Content | Best Format |
| --- | --- |
| A few numbers (about three or fewer) | In the text |
| Many precise values for lookup | Table |
| Patterns, trends, comparisons, distributions | Figure |
| Relationships among components or processes | Diagram or schematic |

#### Principles for Figures

- Each figure should make **one clear point** and be interpretable with its legend alone.
- Show the **data** where possible (individual points, distributions) rather than only summary bars. Bar charts of means hide distribution shape and sample size.
- Label axes with the variable name and units. Start axes at zero for bar charts, and indicate when axes are truncated or log-scaled.
- Define error bars in the legend (standard deviation, standard error, or confidence interval) and give $n$.
- Use color palettes that are distinguishable by people with color-vision deficiency (for example, colorblind-safe palettes), and do not rely on color alone.
- Keep text legible at final print size, and use consistent fonts, scales, and colors across related figures.
- Avoid chartjunk: heavy gridlines, 3D effects, and decorative elements that do not carry information.
- Do not manipulate images beyond uniform adjustments of brightness and contrast applied to the whole image, and disclose such adjustments. Selective alteration of images (for example, western blots or micrographs) is research misconduct.

**Anatomy of a figure legend**

| Part | Content |
| --- | --- |
| Title sentence | A statement of the main finding |
| Description | What each panel shows, the experimental conditions |
| Statistics | Sample sizes, error bar definition, tests, significance symbols |
| Abbreviations | Any not defined elsewhere |

#### Principles for Tables

- Use a clear title (above the table by convention in many styles) and informative column headings with units.
- Round to a meaningful number of significant digits, consistent with measurement precision.
- Keep tables as simple as possible, with minimal vertical lines.
- Explain abbreviations and symbols in footnotes.

#### Reporting Numbers and Statistics

| Convention | Guidance |
| --- | --- |
| Significant figures | Match precision of measurement. Do not report 12.3456 mm if the ruler resolves 1 mm. |
| Descriptive statistics | Report mean with SD (spread of data) or median with interquartile range for skewed data. |
| Inferential statistics | Report test statistic, degrees of freedom, exact $p$-value (unless very small, where $p < 0.001$ is typical), effect size, and confidence interval. |
| Uncertainty of an estimate | Use confidence intervals or standard error, and state which. |
| Percentages | Give the numerator and denominator ($n/N$), especially for small samples. |

The standard error of the mean is:

$$SE = \frac{s}{\sqrt{n}}$$

and the 95% confidence interval for large samples is approximately $\bar{x} \pm 1.96 \times SE$. Standard deviation describes variability among individuals, whereas standard error describes the precision of the estimated mean, so they should not be used interchangeably.

**Example: Producing a publication-quality figure**

```python
import numpy as np
import matplotlib.pyplot as plt

rng = np.random.default_rng(seed=42)
control = rng.normal(loc=10.0, scale=2.0, size=15)
treated = rng.normal(loc=13.0, scale=2.5, size=15)

groups = ["Control", "Treated"]
data = [control, treated]
colors = ["#0072B2", "#D55E00"]  # colorblind-friendly palette (Okabe-Ito subset)

fig, ax = plt.subplots(figsize=(3.5, 3.5), dpi=300)

for i, (values, color) in enumerate(zip(data, colors)):
    x = rng.normal(loc=i, scale=0.05, size=len(values))   # horizontal jitter
    ax.scatter(x, values, s=18, alpha=0.7, color=color, zorder=2)
    mean = values.mean()
    ci = 1.96 * values.std(ddof=1) / np.sqrt(len(values))  # approximate 95% CI
    ax.errorbar(i, mean, yerr=ci, fmt="_", color="black",
                markersize=18, capsize=4, linewidth=1.5, zorder=3)

ax.set_xticks([0, 1])
ax.set_xticklabels(groups)
ax.set_ylabel("Shoot length (cm)")
ax.set_title("Individual values with mean and 95% CI", fontsize=9)
for spine in ("top", "right"):
    ax.spines[spine].set_visible(False)

fig.tight_layout()
fig.savefig("figure1.pdf")   # vector output preferred for line art
```

**Conclusion:** Plotting individual observations alongside the mean and confidence interval shows sample size, spread, and overlap, which a bar chart of means would conceal. Vector formats (PDF, SVG, EPS) preserve line art quality, whereas high-resolution raster formats (TIFF, PNG) are suited to images. Exact journal requirements vary.

### Part 4: Citing and Using the Literature

#### Finding and Evaluating Sources

| Resource | Use |
| --- | --- |
| PubMed / MEDLINE | Biomedical and life science literature |
| Web of Science, Scopus | Multidisciplinary citation indexing |
| Google Scholar | Broad search, citation tracking |
| Discipline repositories (for example, bioRxiv, arXiv q-bio) | Preprints |
| Databases (for example, GenBank, UniProt, Protein Data Bank) | Primary data and annotated records |

**Evaluating a source:**

- Is it **primary** (original data) or secondary (interpretation)?
- Was it peer reviewed, and in what kind of venue? Predatory or low-quality journals exist, so checking the journal's indexing, editorial board, and transparency is advisable.
- Are the methods sound, the sample adequate, and the conclusions supported?
- Has it been replicated, corrected, or retracted? (Retraction databases can be checked.)
- Are there conflicts of interest?

#### Citation Practice

- Cite **primary sources** for specific findings wherever possible, and cite reviews for broad background.
- Cite what you have actually read, and read the paper rather than relying on another paper's description of it.
- Common styles in biology include author–date (for example, APA, Harvard, CSE name–year), numbered (Vancouver, CSE citation-sequence), and journal-specific formats. Follow the target journal's style exactly.
- Reference managers (for example, Zotero, Mendeley, EndNote) automate formatting, and the BibTeX format is common in LaTeX workflows.

**Example BibTeX entry**



```
@article{Watson1953,
  author  = {Watson, J. D. and Crick, F. H. C.},
  title   = {Molecular structure of nucleic acids: a structure for deoxyribose nucleic acid},
  journal = {Nature},
  year    = {1953},
  volume  = {171},
  pages   = {737--738},
  doi     = {10.1038/171737a0}
}
```

Persistent identifiers (DOIs, PubMed IDs, ORCID iDs for authors) make works and people unambiguously findable.

#### Paraphrasing, Quotation, and Avoiding Plagiarism

**Plagiarism** is presenting another's words, data, or ideas as one's own. It includes verbatim copying without quotation marks, close paraphrase that follows the source's structure and wording, and failing to credit ideas.

| Practice | Acceptable Approach |
| --- | --- |
| Direct quotation | Rare in scientific writing. Use quotation marks and a citation when exact wording matters. |
| Paraphrase | Restate in your own words and sentence structure, and still cite the source. |
| Summary | Condense the main point in your own words, with citation. |
| Common knowledge | Widely established facts generally need no citation, although when uncertain it is safer to cite. |
| Self-plagiarism (text recycling) | Reusing one's own previously published text without disclosure can violate journal policy. Methods text reuse is treated variably, so check policy. |

### Part 5: Research Integrity and Ethics in Communication

| Issue | Description | Good Practice |
| --- | --- | --- |
| Fabrication | Inventing data or results | Never. Maintain original records. |
| Falsification | Manipulating data, images, or procedures | Report all data handling transparently. |
| Plagiarism | Appropriating others' work | Cite, paraphrase properly, use similarity-check tools. |
| Selective reporting / p-hacking | Reporting only favorable analyses | Pre-register hypotheses and analyses where appropriate, label exploratory analyses. |
| HARKing | Hypothesizing after results are known, presented as a priori | Distinguish prediction from post hoc explanation. |
| Duplicate publication | Publishing the same results twice | Disclose related prior reports, and avoid redundant publication. |
| Salami slicing | Splitting one study into minimal publishable units | Publish coherent studies. |
| Authorship misconduct | Gift, ghost, or guest authorship | Follow authorship criteria and acknowledge contributions. |
| Conflicts of interest | Financial or other interests that could bias work | Disclose fully. |

#### Authorship Criteria

A widely used standard, from the International Committee of Medical Journal Editors (ICMJE), requires that authors:

1. Make substantial contributions to conception, design, data acquisition, or analysis.
2. Draft or critically revise the work for important intellectual content.
3. Give final approval of the version to be published.
4. Agree to be accountable for all aspects of the work.

Author order conventions differ among fields. In many life-science papers, the first author did most of the work, the last author is often the senior or supervising investigator, and corresponding authorship identifies the contact person.

#### Responsible Use of AI Tools in Writing

Policies on generative AI differ by journal and institution and are changing. Common themes in publisher policies include that AI tools cannot be listed as authors, that authors remain fully responsible for accuracy and originality, that use should be disclosed as required by the venue, and that all references and factual statements must be independently verified, because generated text can contain fabricated citations or incorrect claims. Authors should check current policies of the target journal. These policies are subject to change.

### Part 6: Peer Review and Publication

#### How Peer Review Works

Peer review is evaluation of a manuscript by independent experts before (or after) publication. Models include:

| Model | Description |
| --- | --- |
| Single-blind | Reviewers know authors' identities, authors do not know reviewers |
| Double-blind | Both sides anonymous |
| Open review | Identities and sometimes reports are published |
| Post-publication review | Evaluation continues after release |
| Registered report review | Stage 1 review of design before data collection, Stage 2 after results |

Peer review improves quality but is imperfect, since it can miss errors, reflect biases, and vary in rigor. Its role is evaluation and improvement rather than a guarantee of correctness.

#### Responding to Reviewers

A systematic, courteous response letter follows these practices:

1. Thank the editor and reviewers.
2. Respond to **every** comment, point by point, quoting each comment followed by the response.
3. State exactly what was changed and where (page and line numbers).
4. If disagreeing, explain with evidence and respectful language, and consider whether the comment reveals unclear writing.
5. Do not ignore comments or respond defensively.

**Example response format**



```
Reviewer 1, Comment 3: "The sample size appears insufficient to support the claim of no effect."

Response: We agree that the original text overstated the conclusion. We have (i) added a
post hoc sensitivity analysis showing the smallest detectable effect at 80% power
(Results, p. 9, lines 212-218), and (ii) revised the conclusion to state that we found
no evidence of an effect of the size tested (Discussion, p. 14, lines 301-305).
```

#### Open Science and Reproducibility

| Practice | Description |
| --- | --- |
| Preprints | Public posting of manuscripts before peer review, enabling rapid feedback and establishing priority |
| Open access | Free availability of published articles, via gold (publisher), green (repository), or other routes |
| Data sharing | Deposit in public repositories following **FAIR** principles (findable, accessible, interoperable, reusable) |
| Code sharing | Version-controlled scripts (for example, Git) with archived releases and persistent identifiers |
| Pre-registration | Time-stamped record of hypotheses and analysis plan before data collection |
| Reporting guidelines | Checklists that standardize reporting (see table below) |
| Protocol sharing | Detailed, citable protocols |

**Common reporting guidelines**

| Guideline | Scope |
| --- | --- |
| ARRIVE | Animal research |
| CONSORT | Randomized clinical trials |
| STROBE | Observational studies in epidemiology |
| PRISMA | Systematic reviews and meta-analyses |
| MIQE | Quantitative PCR experiments |
| MIAME / MINSEQE | Microarray and sequencing experiments |
| STARD | Diagnostic accuracy studies |

### Part 7: Specialized Writing Tasks

#### Lab Reports and Student Papers

Lab reports generally follow IMRaD, with emphasis on correct experimental description, proper data presentation, and discussion of sources of error. A strong lab report separates **observation** (what was measured) from **inference** (what it means), and discusses sources of error as specific, quantified limitations rather than generic statements ("human error").

#### Literature Reviews

1. Define a focused question and scope.
2. Search systematically and record search terms and databases.
3. Screen and select sources against explicit criteria.
4. Extract and organize findings (for example, a synthesis matrix).
5. Synthesize by theme or question rather than summarizing papers one by one.
6. Critically evaluate methods and identify gaps and conflicts.

**Synthesis matrix example**

| Study | System | Method | Key finding | Limitation |
| --- | --- | --- | --- | --- |
| Author A (year) | Mouse | Knockout | Gene X required for limb development | Single strain |
| Author B (year) | Zebrafish | Morpholino | Gene X knockdown alters fin growth | Off-target effects possible |
| Author C (year) | Human cohort | GWAS | Variant near X associated with limb length | Associational only |

#### Grant Proposals

Typical components are a concise **specific aims** page (the central document), background and significance, preliminary data, approach with expected outcomes and pitfalls, timeline, budget, and broader impacts or data management plans where required. Reviewers look for a significant problem, sound approach, an innovative contribution, and a capable team and environment. Requirements and criteria vary by funder.

#### Theses and Dissertations

Longer-form documents follow IMRaD-based chapters or a manuscript-based format, with an overarching introduction and general discussion tying chapters together. Planning chapter-level structure, maintaining version control, and writing methods early reduce late-stage workload.

#### Writing for Journals: Cover Letters

A cover letter should state the manuscript title, briefly explain the significance and fit for the journal, declare that the work is not under consideration elsewhere, disclose conflicts, and suggest suitable reviewers if requested.

### Part 8: Oral and Visual Communication

#### Scientific Talks

| Element | Guidance |
| --- | --- |
| Structure | Motivation and question, approach, key results, take-home message |
| Time | Roughly one slide per one to two minutes for a typical talk |
| Slides | One idea per slide, minimal text, large legible fonts, high-contrast color |
| Figures | Simplified from the paper, with axes and labels readable from the back of the room |
| Delivery | Practice with a timer, speak to the audience, define terms, and signpost transitions |
| Questions | Listen fully, restate if needed, answer honestly, and say "I don't know" when appropriate |

A useful framework is to prepare a one-sentence **take-home message**, and to build every slide in service of it.

#### Posters

| Element | Guidance |
| --- | --- |
| Layout | Logical reading flow (columns or rows), with clear section headings |
| Text | Brief, readable from about 1–2 meters, minimal paragraphs |
| Title | Large, informative, and legible from a distance |
| Visuals | Dominant figures with self-contained captions |
| Takeaway | Prominent conclusion panel |
| Contact | Name, affiliation, contact details, QR code to paper or data |

Some conferences encourage "better poster" designs that place the main finding in a large central panel with details in side panels.

#### Graphical Abstracts and Visual Summaries

A graphical abstract is a single image that conveys the main message at a glance. It should show the system, the intervention or comparison, and the outcome, using minimal text and consistent iconography.

#### Visual Design Principles

- **Contrast and hierarchy:** guide the eye to the most important element.
- **Alignment and spacing:** consistent margins and grouping.
- **Limited palette and fonts:** typically one or two typefaces.
- **Data-ink ratio:** maximize the share of ink that conveys data.
- **Accessibility:** colorblind-safe palettes, alt text for images, captions for video.

### Part 9: Communicating Science to Non-Specialist Audiences

#### Core Strategies

| Strategy | Application |
| --- | --- |
| Know the audience | Adapt vocabulary and depth to background and interest |
| Lead with the main point | State the finding and why it matters before the details |
| Use plain language | Replace jargon with everyday terms, define unavoidable technical words |
| Use analogies and stories | Connect to familiar experience, while noting where the analogy breaks down |
| Be honest about uncertainty | Convey what is known, what is likely, and what is unknown |
| Avoid hype | Do not overstate novelty, certainty, or applicability |
| Use clear visuals | Simple diagrams and examples |
| Engage dialogue | Two-way interaction is more effective than one-way transmission for building trust |

#### Pitfalls in Public Communication

- **Overgeneralizing** from a mouse or cell-line result to human outcomes.
- **Confusing correlation and causation** in headlines.
- **False balance**, presenting a fringe position as equal to a position supported by overwhelming evidence.
- **Reporting relative risk without absolute risk.** A "50% increase in risk" from 2 in 10,000 to 3 in 10,000 is a small absolute change.
- **Single-study sensationalism**, where one study is presented as definitive.
- **Misleading metaphors**, such as describing genes as "blueprints" for single traits or evolution as "progress."

**Example: Absolute versus relative risk**

$$RRR = \frac{R_{control} - R_{treated}}{R_{control}}, \qquad ARR = R_{control} - R_{treated}$$

If risk falls from 4% to 2%, then $RRR = \frac{0.04 - 0.02}{0.04} = 50\%$ while $ARR = 2$ percentage points. Both statements are true, but reporting only the relative figure can overstate practical importance. The number needed to treat is $NNT = 1/ARR = 1/0.02 = 50$.

**Plain-language summary example**

| Technical | Plain language |
| --- | --- |
| "CRISPR-Cas9-mediated knockout of gene Y in murine hepatocytes reduced lipid accumulation." | "By switching off one gene in mouse liver cells, researchers found less fat built up in the cells. Whether the same works in people is not yet known." |

### Part 10: The Writing Process

#### Stages

```mermaid
flowchart LR
    A["Plan: audience, message, outline"] --> B["Draft: write without over-editing"]
    B --> C["Revise: structure and argument"]
    C --> D["Edit: clarity, concision, style"]
    D --> E["Proofread: grammar, numbers, references"]
    E --> F["Feedback: co-authors, colleagues"]
    F --> C
    E --> G["Submit"]
```

#### Practical Workflow

1. **Start with figures and tables.** Decide what the data show, then build the narrative around the key figures.
2. **Write the outline as a series of claims**, each supported by data.
3. **Draft quickly**, separating generation of text from critique of text.
4. **Revise globally first** (structure and logic), then locally (paragraphs, sentences, words).
5. **Read aloud** or use text-to-speech to catch awkward phrasing.
6. **Seek external readers**, ideally someone outside the immediate subfield.
7. **Check every number, reference, and abbreviation** against source material.
8. **Follow author guidelines** for length, format, headings, and figure specifications.

#### Reverse Outline Technique

After a draft, write the main point of each paragraph in one sentence. If the sequence of sentences does not read as a coherent argument, reorganize the paragraphs. Paragraphs with no clear single point should be split, merged, or removed.

#### Version Control and Collaboration

- Use clear file naming and version tracking (for example, Git for text-based documents, tracked changes or version history for word processors).
- Agree early on authorship, roles, deadlines, and style.
- Use shared reference libraries and a common template to reduce formatting errors.
- LaTeX or Markdown with reference managers can be efficient for equation-heavy or large documents, whereas word processors suit many collaborations.

**Example: Minimal reproducible manuscript project structure**



```
project/
├── data/
│   ├── raw/              # never edited by hand
│   └── processed/
├── code/
│   ├── 01_clean.py
│   ├── 02_analysis.py
│   └── 03_figures.py
├── figures/
├── manuscript/
│   ├── manuscript.md
│   └── references.bib
├── README.md             # how to reproduce results
└── LICENSE
```

### Part 11: Common Errors and How to Avoid Them

| Error | Why It Matters | Fix |
| --- | --- | --- |
| Burying the main finding | Readers may miss the point | Put key result in title, abstract, and first lines of the discussion |
| Vague research question | Weak logic and unfocused paper | State explicit aims or hypotheses |
| Insufficient methods | Study cannot be reproduced | Use a checklist and a reporting guideline |
| Interpretation in Results | Blurs data and inference | Keep interpretation in Discussion |
| Overstating conclusions | Misleads readers and invites criticism | Match language to evidence, discuss limitations |
| Ignoring contradictory work | Biases the literature review | Cite and engage with conflicting findings |
| Unlabeled error bars, missing $n$ | Impossible to judge reliability | Define in legends |
| Truncated axes without notice | Exaggerates differences | Use zero baseline for bars or label clearly |
| Inconsistent terminology | Confusion about what is being described | Define terms once and use consistently |
| Excess abbreviations | Reader fatigue | Limit to those that are widely used or frequently repeated |
| Citation errors | Weakens credibility, propagates mistakes | Verify against original sources |
| Ignoring author guidelines | Desk rejection | Read guidelines before writing |

### Part 12: Self-Assessment Checklist

**Manuscript readiness**

- [ ] The title is specific and states the main topic or finding.
- [ ] The abstract stands alone and reports quantitative results.
- [ ] The introduction ends with a clear aim or hypothesis.
- [ ] The methods are sufficient for replication and meet the relevant reporting guideline.
- [ ] Results are organized by question, include effect sizes and uncertainty, and exclude interpretation.
- [ ] Figures and tables are self-contained, accessible, and consistent with the text.
- [ ] The discussion addresses limitations and alternative explanations.
- [ ] All claims are supported by data or citations.
- [ ] Ethics approvals, funding, conflicts of interest, and contributions are declared.
- [ ] Data and code are deposited where possible.
- [ ] References are accurate, complete, and correctly formatted.

### Review Questions

1. Why is the IMRaD structure described as an hourglass? *Answer:* The introduction narrows from broad context to a specific question, the methods and results are the most specific part, and the discussion widens again to broader implications.
2. What distinguishes standard deviation from standard error in reporting? *Answer:* Standard deviation describes the spread of individual observations, while standard error ($s/\sqrt{n}$) describes the precision of the estimated mean.
3. Why should interpretation be kept out of the Results section? *Answer:* Separating observation from interpretation lets readers evaluate the data independently of the authors' explanations.
4. A study reports a drop in risk from 4% to 2%. How should this be communicated responsibly? *Answer:* Report both the relative reduction (50%) and the absolute reduction (2 percentage points), and, where useful, the number needed to treat (50).
5. Give two reasons bar charts of means can be misleading. *Answer:* They hide the distribution, sample size, and outliers, and different datasets can produce identical bars.
6. What is HARKing, and why is it problematic? *Answer:* Hypothesizing after results are known and presenting the hypothesis as if made beforehand. It inflates the apparent support for a hypothesis and undermines the validity of statistical inference.
7. How should a researcher respond to a reviewer comment with which they disagree? *Answer:* Respond courteously and point by point, provide evidence for the disagreement, and consider whether the comment indicates unclear writing that should be revised.

**Related Topics**

- Experimental design, controls, and replication
- Statistical analysis and data visualization in biology
- Literature search strategies and critical appraisal of studies
- Research ethics, integrity, and responsible conduct of research
- Reproducible research: version control, notebooks, and workflow tools
- Reporting guidelines (ARRIVE, CONSORT, PRISMA, MIQE) in practice
- Open science: preprints, open data, and pre-registration
- Grant writing and research proposal development
- Scientific poster and slide design
- Science communication, outreach, and public engagement