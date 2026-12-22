## Research Ethics and Reproducibility


### Learning Roadmap and Prerequisites

This topic is taught in a fixed order: **prerequisites, then concrete cases, then precise vocabulary, then ethics, then reproducibility, then their intersection, then worked examples.** Each stage depends on the one before it.

**Prerequisite 1: Ethics versus law versus policy versus norms.** We need this first because many ethical questions in research have no single legal answer, and compliance with a rule is not the same as acting ethically.

| Concept | What it is | Biology example |
| --- | --- | --- |
| **Ethics** | Reasoned principles about right and wrong conduct | Participants should not be harmed for the benefit of others without their agreement |
| **Law** | Rules enforced by the state | Animal welfare statutes; privacy statutes |
| **Policy / regulation** | Rules set by institutions, funders, or journals | An institutional committee must approve a protocol before work starts |
| **Professional norms** | Shared community expectations | Crediting collaborators; sharing materials on request |

An action can be legal yet unethical (for example, technically permitted use of samples in a way participants would not have accepted), and rules can lag behind new technology.

**Prerequisite 2: Statistical evidence refresher.** We need this because reproducibility problems are largely problems about how reliable a statistical claim is.

- **Hypothesis:** a tentative, testable explanation (for example, "Drug X lowers blood glucose in mice").
- **Null hypothesis ($H_0$):** the default claim of no effect or no difference, which a statistical test tries to reject.
- **$p$-value:** the probability of data at least as extreme as observed, *assuming $H_0$ is true*. It is **not** the probability that $H_0$ is true.
- **Significance level ($\alpha$):** the pre-chosen threshold (commonly 0.05) for calling a result statistically significant; it is also the long-run false-positive rate per test when $H_0$ is true.
- **Statistical power ($1-\beta$):** the probability of detecting a real effect of a given size. Low power means real effects are often missed and "significant" findings are often inflated or false.
- **Effect size:** the magnitude of a difference (for example, mean difference or Cohen's $d$), independent of sample size.
- **Experimental unit:** the smallest entity that can be independently assigned to a treatment (for example, one mouse housed individually, or one cage if treatment is applied per cage).

**Prerequisite 3: The parts of a research output.** We need this because "reproducible" depends on exactly which parts are available.

| Part | Meaning |
| --- | --- |
| **Protocol** | The step-by-step procedure used |
| **Materials** | Reagents, cell lines, strains, antibodies, instruments |
| **Raw data** | Unprocessed measurements (images, sequencer reads, instrument files) |
| **Processed data** | Data after cleaning, normalization, or transformation |
| **Metadata** | Data describing the data (who, when, conditions, units, sample identifiers) |
| **Code** | Scripts and software used for processing and analysis |
| **Computational environment** | Operating system, language and package versions |

**Prerequisite 4: A spectrum from honest error to misconduct.** We need this because ethics and reproducibility meet at the question of *why* a result is wrong.

| Category | Example | Intent |
| --- | --- | --- |
| **Honest error** | Mislabeled tube; arithmetic slip; undetected contaminated cell line | None |
| **Questionable research practice (QRP)** | Dropping inconvenient data points without a pre-stated rule | Often rationalized, sometimes unaware |
| **Research misconduct** | Fabricating data | Deliberate deception |

**Checkpoint A (answer before continuing):**

1. A $p$-value of 0.03 means there is a 3% chance the null hypothesis is true. True or false?
2. Researchers treat 10 cells from each of 3 mice as $n=30$. What is the experimental unit?
3. Is an action that satisfies every written rule automatically ethical?

*Answers: (1) False; it is the probability of data at least this extreme if $H_0$ were true. (2) The mouse (so $n=3$ per condition), because cells from one mouse are not independent. (3) No; rules can be incomplete or outdated, and ethics concerns the underlying principles.*

---

### Concrete Starting Points: Three Cases

Before definitions, here are three cases, one showing an ethical failure, one showing a reliability failure, and one showing both concerns together.

**Example 1: The Tuskegee Syphilis Study (1932–1972).** The US Public Health Service followed about 600 Black men in Alabama (roughly 400 with syphilis and 200 without) to observe the untreated course of the disease. Participants were not told the true nature of the study and were not offered treatment even after penicillin became standard therapy for syphilis in the 1940s. Public exposure in 1972 led to the end of the study, and the controversy helped drive the creation of a national commission and the modern system of ethics review for human research.

**Example 2: Landmark preclinical findings that would not hold (2012).** C. Glenn Begley and Lee Ellis reported that scientists at the biotechnology company Amgen attempted to confirm 53 "landmark" preclinical cancer studies and succeeded with only 6 (11%). Separately, a 2011 report from Bayer scientists found that published data were fully consistent with in-house results in only about 20–25% of the target-validation projects examined. These are non-random samples of high-profile or industry-relevant work, so they should not be read as a universal failure rate for all biology.

**Example 3: Samples used beyond their consent (Havasupai, 1990s–2010).** Members of the Havasupai Tribe provided blood samples to university researchers for diabetes research. The samples were later used in studies on topics such as schizophrenia and population origins that participants said they had not agreed to. The dispute ended in a 2010 settlement that included return of the samples. The case shows an ethics failure (scope of consent and respect for community) that also damaged trust and willingness to participate in future research.

**Key Points**

- **Ethics** concerns how participants, animals, communities, colleagues, and the public are treated.
- **Reproducibility** concerns whether findings can be checked and trusted.
- Both protect the same asset: the trustworthiness of science. Unreliable work wastes the risks borne by participants and animals, and unethical work erodes the trust on which participation and funding depend.

---

### Core Vocabulary

| Term | Working definition |
| --- | --- |
| **Research ethics** | Principles and practices governing the responsible design, conduct, and reporting of research |
| **Research integrity** | Conduct that is honest, rigorous, transparent, and accountable |
| **Responsible conduct of research (RCR)** | Training and practice covering the norms of integrity in research |
| **Informed consent** | A participant's voluntary agreement, based on adequate information and understanding |
| **IRB / REC** | Institutional Review Board (US) or Research Ethics Committee (elsewhere): an independent committee reviewing human research |
| **IACUC** | Institutional Animal Care and Use Committee, which reviews animal protocols (US) |
| **IBC** | Institutional Biosafety Committee, which reviews work with recombinant nucleic acids and hazardous biological agents |
| **Research misconduct** | In US federal policy, fabrication, falsification, or plagiarism (FFP) in proposing, performing, reviewing, or reporting research, excluding honest error and differences of opinion |
| **Questionable research practice (QRP)** | A practice that is not outright misconduct but undermines reliability |
| **Dual-use research** | Legitimate research whose results could also be misused to cause harm |
| **Reproducibility** | Obtaining consistent results using the same data and the same analysis methods and code |
| **Replicability** | Obtaining consistent results in a new study that collects new data to address the same question |
| **Robustness** | Stability of a conclusion under reasonable variations in analysis choices |
| **Generalizability** | Whether a finding holds in other populations, species, or settings |
| **Preregistration** | Time-stamped public recording of hypotheses, design, and analysis plan before data collection or analysis |
| **FAIR data** | Data that are Findable, Accessible, Interoperable, and Reusable |

---

### Part I: Research Ethics

#### Why Research Ethics Matters

1. **Moral reasons:** participants and animals can be harmed, and communities can be exploited.
2. **Scientific reasons:** unethical practices such as data fabrication directly corrupt the evidence base.
3. **Social reasons:** public trust and funding depend on credible and respectful conduct.
4. **Practical reasons:** consequences of violations include retractions, loss of funding, lost licenses, and legal liability.

#### Ethical Frameworks Used in Research

| Framework | Core idea | Typical use in research ethics |
| --- | --- | --- |
| **Deontological (duty-based)** | Some acts are required or forbidden regardless of outcomes | Consent must not be bypassed, even for a beneficial study |
| **Consequentialist (outcome-based)** | Right actions maximize overall good | Weighing risks against anticipated benefits |
| **Virtue ethics** | Emphasizes character traits (honesty, humility, integrity) | Culture and mentoring in research groups |
| **Principlism** (Beauchamp and Childress) | Four mid-level principles: respect for autonomy, nonmaleficence, beneficence, justice | Widely used in biomedical ethics |
| **Care and community-based ethics** | Emphasizes relationships, vulnerability, and community authority | Research with Indigenous and other communities |

In practice, review committees combine these approaches rather than choosing one.

#### Historical Foundations

| Year | Event | Significance |
| --- | --- | --- |
| 1947 | **Nuremberg Code**, arising from the trial of Nazi physicians | First point: voluntary consent of the human subject is absolutely essential |
| 1951 | Cells taken from Henrietta Lacks (HeLa line) without her knowledge | Later debates on consent, ownership, and family interests in tissue and genomic data |
| 1964 | **Declaration of Helsinki** (World Medical Association) | Professional ethics statement for medical research, revised periodically |
| 1972 | Public exposure of the Tuskegee study | Triggered reform |
| 1974 | US National Research Act | Created a national commission and required institutional review boards |
| 1975 | **Asilomar conference** on recombinant DNA | Scientists voluntarily discussed containment and risk; led to NIH guidelines in 1976 |
| 1979 | **Belmont Report** | Three principles: respect for persons, beneficence, justice |
| 1991 | US "Common Rule" (45 CFR 46, Subpart A) | Uniform federal human-subjects protections; revised with changes effective 2019 |
| 1959 | **3Rs** of animal research (Russell and Burch) | Replacement, Reduction, Refinement |
| 2013 | HeLa genome sequence published; later agreement on controlled access | Genomic data and relatives' privacy |
| 2018–2019 | Announcement of germline-edited babies by He Jiankui; conviction in China in 2019 | Led to international calls for strict governance of heritable human genome editing |

#### The Belmont Principles

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img">
<title>Belmont Principles and Applications (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="360" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Belmont Principles and Applications (svg_diagram)</text>
<rect x="20" y="55" width="210" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="125" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Respect for Persons</text>
<rect x="255" y="55" width="210" height="60" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="360" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Beneficence</text>
<rect x="490" y="55" width="210" height="60" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="595" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Justice</text>
<line x1="125" y1="115" x2="125" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="360" y1="115" x2="360" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="595" y1="115" x2="595" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="20" y="175" width="210" height="120" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="125" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Informed consent</text>
<text x="125" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Information</text>
<text x="125" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Comprehension</text>
<text x="125" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Voluntariness</text>
<rect x="255" y="175" width="210" height="120" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="360" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Risk-benefit assessment</text>
<text x="360" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Do no harm</text>
<text x="360" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Maximize benefits</text>
<text x="360" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Minimize risks</text>
<rect x="490" y="175" width="210" height="120" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="595" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Fair selection of subjects</text>
<text x="595" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fair sharing of burdens</text>
<text x="595" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">and benefits</text>
<text x="595" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Protect vulnerable groups</text>
</svg>

| Principle | Meaning | Application | Biology example |
| --- | --- | --- | --- |
| **Respect for persons** | Individuals are autonomous agents; those with diminished autonomy are entitled to protection | Informed consent; assent and parental permission for children; capacity assessment | A consent form for a blood-draw study that explains risks in plain language |
| **Beneficence** | Do not harm; maximize possible benefits and minimize possible harms | Risk–benefit analysis; data and safety monitoring | Stopping rules in a clinical trial |
| **Justice** | Fair distribution of the burdens and benefits of research | Equitable subject selection; avoiding exploitation of convenient or vulnerable populations | Not recruiting only from a disadvantaged group when benefits will go to others |

#### Informed Consent

Valid informed consent has three core elements.

1. **Information:** purpose, procedures, risks, benefits, alternatives, confidentiality, voluntary nature, and whom to contact.
2. **Comprehension:** presented at an understandable level, with opportunity for questions.
3. **Voluntariness:** free of coercion or undue influence (for example, payment large enough to override judgment, or pressure from a supervisor or physician).

Additional points:

- **Capacity:** adults with impaired decision-making capacity need additional safeguards, such as a legally authorized representative.
- **Children:** typically parental permission plus the child's **assent** where developmentally appropriate.
- **Broad consent:** a consent model for storing and reusing samples or data for future, not-yet-specified research within defined limits.
- **Waivers:** some regulations allow waiver or alteration of consent under specific conditions (for example, minimal risk and impracticability), decided by the review committee.
- **Ongoing process:** consent is a process, not just a signature, and participants may withdraw.

#### Emanuel, Wendler and Grady's Seven Requirements (2000)

| Requirement | Question it asks |
| --- | --- |
| Social or scientific value | Will the study produce knowledge worth the risk? |
| Scientific validity | Is the design able to answer the question? |
| Fair subject selection | Are participants chosen for scientific reasons, not convenience or vulnerability? |
| Favorable risk-benefit ratio | Are risks minimized and justified by benefits? |
| Independent review | Has someone without a stake reviewed it? |
| Informed consent | Is consent adequate? |
| Respect for enrolled subjects | Are privacy, withdrawal, monitoring, and results communication handled? |

**Key Points**

- **Scientific validity is an ethical requirement.** A study that cannot answer its question (for example, because it is badly underpowered) exposes participants or animals to burden for no knowledge. This is where ethics and reproducibility meet.

#### Oversight Pathways

```mermaid
flowchart TD
    A["Proposal involving humans or identifiable data"] --> B{"Is it human subjects research under the applicable rules?"}
    B -->|No| C["Institution documents the determination"]
    B -->|Yes| D{"Level of risk and category of activity"}
    D -->|"Minimal risk and qualifying category"| E["Exempt determination"]
    D -->|"Minimal risk, eligible for streamlined review"| F["Expedited review by designated reviewer(s)"]
    D -->|"More than minimal risk"| G["Full committee review"]
    E --> H["Approval or determination issued"]
    F --> H
    G --> H
    H --> I["Consent process and conduct of study"]
    I --> J["Ongoing oversight: amendments, adverse events, monitoring, closure"]
```

Review categories, terminology, and exemptions differ across countries and institutions. Researchers should rely on their own institutional committee for determinations rather than judging for themselves whether review is required.

| Oversight body | Reviews | Typical triggers |
| --- | --- | --- |
| IRB / REC | Human participants, identifiable human data and samples | Any human-subjects research |
| IACUC (or equivalent) | Vertebrate animal use | Animal experiments and, often, teaching uses |
| IBC | Recombinant DNA, pathogens, certain toxins | Genetic modification, biosafety-level work |
| Data and safety monitoring board | Accumulating trial data | Clinical trials with meaningful risk |
| Permitting authorities | Collection, import and export of organisms and samples | Wildlife, protected areas, listed species |

#### Human Samples, Genomic Data, and Privacy

| Issue | Explanation | Example or mechanism |
| --- | --- | --- |
| **Scope of consent** | Use should stay within what participants agreed to | Havasupai case |
| **Re-identification** | "De-identified" genetic data can sometimes be linked back to individuals | Gymrek and colleagues (2013) inferred surnames of anonymous genomic data subjects from Y-chromosome markers and genealogy databases |
| **Familial implications** | One person's genome informs relatives | HeLa genome publication raised concerns for descendants |
| **Return of results** | Whether to inform participants about clinically relevant findings | Policies vary by study and consent |
| **Discrimination risk** | Genetic information could be misused | The US Genetic Information Nondiscrimination Act (2008) restricts misuse in health insurance and employment, but does not cover all insurance types |
| **Data protection law** | Personal data are regulated | EU General Data Protection Regulation; national health privacy laws |
| **Indigenous data sovereignty** | Communities may hold collective rights to data about them | The **CARE principles** (Collective benefit, Authority to control, Responsibility, Ethics) complement FAIR |

#### Animal Research Ethics

The **3Rs** framework (Russell and Burch, 1959):

| R | Meaning | Examples |
| --- | --- | --- |
| **Replacement** | Use non-animal methods where possible | Cell culture, organoids, computational models |
| **Reduction** | Use the minimum number of animals needed for reliable results | Power analysis; good experimental design; sharing tissue among studies |
| **Refinement** | Minimize pain, suffering, and distress | Analgesia, humane endpoints, environmental enrichment, training for handling |

Further points:

- **Both too few and too many animals are ethical problems.** Too few gives an uninformative experiment, and too many wastes animals.
- **Reporting:** the **ARRIVE 2.0** guidelines (2020) set out items for reporting animal studies, including an "Essential 10" (such as sample size, inclusion and exclusion criteria, randomization, blinding, outcome measures, statistical methods, experimental animals, experimental procedures, and results).
- **Governance:** in the US, the Animal Welfare Act and Public Health Service policy underpin committee review; in the EU, Directive 2010/63/EU requires project evaluation. Details vary by country and species.

Sample-size planning links reduction to reliability. For comparing two group means with equal group size $n$, standard deviation $\sigma$, and true difference $\Delta$, a normal-approximation formula is:

$$n \approx 2\left(\frac{(z_{1-\alpha/2}+z_{1-\beta})\,\sigma}{\Delta}\right)^{2}$$

**Example:** with $\alpha=0.05$ (two-sided), power $0.80$, and a standardized effect $\Delta/\sigma = 1$:

$$n \approx 2\,(1.96+0.84)^2 \approx 15.7$$

so about 16 per group by this approximation (an exact $t$-test calculation gives about 17). If the true effect is half as large ($\Delta/\sigma = 0.5$), the requirement rises to about 63 per group, because $n$ scales with $1/\Delta^2$. This shows why guessing sample sizes is not neutral: it determines both animal use and the reliability of the result.

#### Biosafety, Biosecurity, and Dual-Use Research

| Biosafety level | General description of agents and practices |
| --- | --- |
| **BSL-1** | Well-characterized agents not known to cause disease in healthy adults; standard microbiological practices |
| **BSL-2** | Agents of moderate hazard; restricted access, protective equipment, biosafety cabinets for aerosol-generating work |
| **BSL-3** | Agents that can cause serious or potentially lethal disease through inhalation; controlled access, directional airflow, specialized facilities |
| **BSL-4** | Dangerous agents posing a high risk of life-threatening disease, often with no vaccine or treatment; maximum containment |

- **Dual-use research of concern:** research that could provide knowledge, products, or technologies that might be misapplied to threaten public health or security. Responses include institutional review, risk–benefit discussion, and decisions about publication detail. How to regulate research that enhances pathogen transmissibility or virulence is actively debated.
- **Genome editing:** editing somatic cells (non-heritable) for therapy is regulated as a medical intervention. **Heritable germline editing** in humans raises distinct concerns about safety, consent of future generations, equity, and enhancement; the 2018 case of germline-edited babies was widely condemned by scientific bodies.
- **Environmental release:** gene drives and genetically modified organisms raise ecological risk questions that require staged evaluation and community engagement.

#### Field Research and Biodiversity

| Issue | Practice |
| --- | --- |
| **Permits and legality** | Obtain collection, export, and import permits; follow protected-area rules and rules for listed species (for example, CITES) |
| **Access and benefit sharing** | The Convention on Biological Diversity (1992) and its **Nagoya Protocol** (adopted 2010, in force 2014) address access to genetic resources and fair sharing of benefits |
| **Local communities** | Seek consent, respect traditional knowledge, share results and credit; include local scientists as partners |
| **"Parachute science"** | Avoid extracting data or samples from a region without local collaboration or capacity building |
| **Ecological harm** | Minimize habitat disturbance; avoid introducing pathogens or invasive species via equipment and samples |

#### Research Integrity and Misconduct

**US federal definition (42 CFR Part 93 for Public Health Service-funded research):**

| Term | Meaning |
| --- | --- |
| **Fabrication** | Making up data or results and recording or reporting them |
| **Falsification** | Manipulating materials, equipment, or processes, or changing or omitting data or results, so the research record is not accurately represented |
| **Plagiarism** | Appropriating another person's ideas, processes, results, or words without credit |

Honest error and legitimate differences of opinion are excluded. A finding of misconduct generally requires that the act be intentional, knowing, or reckless and that it significantly departs from accepted practice.

**Questionable research practices and their effect:**

| Practice | Description | Effect on reliability |
| --- | --- | --- |
| **$p$-hacking** | Trying analyses, exclusions, or stopping rules until $p<0.05$ appears | Inflates false positives (Simmons, Nelson and Simonsohn, 2011, described how flexible choices can make false positives very likely) |
| **HARKing** | Hypothesizing After the Results are Known and presenting it as a prior hypothesis (Kerr, 1998) | Makes post hoc explanations look predicted |
| **Selective reporting** | Reporting only outcomes that worked | Biases the literature |
| **Optional stopping** | Adding samples until significance is reached, without correction | Raises false-positive rate |
| **Undisclosed exclusions** | Removing data without pre-stated criteria | Can create or hide effects |
| **Salami slicing** | Splitting one study into many minimal publications | Distorts evidence weight |
| **Duplicate publication / text recycling** | Republishing without disclosure | Inflates apparent evidence |
| **Inappropriate image manipulation** | Selective editing of gel, blot, or microscopy images | Misrepresents results |

**Image handling guidance** (a widely cited principle from Rossner and Yamada, 2004): adjustments of brightness or contrast should be applied to the whole image, should not obscure or eliminate information, and should be disclosed when significant; splicing lanes from different gels should be clearly indicated; original files must be retained.

**Selected cases:**

| Case | What happened | Outcome |
| --- | --- | --- |
| **Hwang Woo-suk** (2004–2005) | Claimed human cloned embryonic stem cell lines; investigation found fabricated data and ethical violations in egg procurement | Papers in *Science* retracted in 2006; criminal and professional consequences |
| **Wakefield** (1998) | *Lancet* paper suggesting an association of MMR vaccine with autism, later found to involve ethical violations and data misrepresentation | Fully retracted in 2010; the physician was struck off the UK medical register |
| **STAP cells** (2014) | Claimed a simple method to create pluripotent cells; investigation found falsification and fabrication in figures | Two *Nature* papers retracted in 2014 |

These cases show that misconduct is rare relative to the volume of research, yet the damage can be large; they also show that independent replication attempts and scrutiny of images and data are key detection mechanisms.

#### Authorship, Credit, Peer Review, and Conflicts of Interest

**Authorship (ICMJE criteria, widely used in biomedical journals).** Authors should meet all four:

1. Substantial contributions to conception or design, or to acquisition, analysis, or interpretation of data.
2. Drafting the work or revising it critically for important intellectual content.
3. Final approval of the version to be published.
4. Agreement to be accountable for all aspects of the work.

| Problem | Meaning |
| --- | --- |
| **Gift / guest authorship** | Listing someone who did not contribute (for example, a senior person for prestige) |
| **Ghost authorship** | Omitting someone who did contribute (for example, a medical writer or junior researcher) |
| **Order disputes** | Disagreements about first/last author positions; resolve early and in writing |

The **CRediT** taxonomy lists 14 contributor roles (such as Conceptualization, Methodology, Software, Formal analysis, Investigation, Resources, Data curation, Writing, Visualization, Supervision, Project administration, Funding acquisition) to make contributions transparent.

- **Peer review:** reviewers should keep manuscripts confidential, declare conflicts, and avoid using unpublished material for their own work.
- **Conflicts of interest (COI):** financial or personal relationships that could bias (or appear to bias) judgment must be disclosed to institutions, journals, and participants where relevant.
- **Data ownership and stewardship:** usually vests in the institution or funder under agreements; researchers are stewards who must retain records for the required period.
- **AI tools:** many journals require disclosure of use of generative AI in preparing manuscripts, and ICMJE guidance states AI tools cannot be authors because they cannot be accountable. Policies differ among journals and change over time, so the current instructions for authors should be checked.
- **Mentoring and lab culture:** clear expectations, supervision of trainees, and open discussion of negative results reduce both honest errors and misconduct.

**Handling concerns:** allegations are typically handled through an institutional inquiry (is there enough substance to proceed?) followed by a formal investigation, with protections for good-faith reporters (whistleblowers) and fair process for the accused. Journals follow guidance such as that of the Committee on Publication Ethics (COPE) when handling corrections and retractions.

---

### Part II: Reproducibility

#### What "Reproducible" Means

Terminology is inconsistent across fields, and in some communities the words **reproducibility** and **replicability** are used in the opposite sense. The 2019 report of the US National Academies of Sciences, Engineering, and Medicine uses the following definitions:

| Term | Definition | Data | Analysis | Example |
| --- | --- | --- | --- | --- |
| **Reproducibility** | Same input data, same computational steps, methods, and code yield consistent results | Same | Same | Re-running a published RNA-seq pipeline on the deposited reads to get the same table |
| **Replicability** | A new study with new data answers the same question and gets consistent results | New | Similar | A different lab repeats the experiment with new mice |
| **Robustness** | Conclusion survives reasonable alternative analysis choices | Same | Varied | Result holds with a different normalization |
| **Generalizability** | Finding applies to other settings or populations | New and different | Similar | A mouse result tested in another strain or species |

Goodman, Fanelli, and Ioannidis (2016) proposed three finer categories: **methods reproducibility** (enough detail to repeat procedures), **results reproducibility** (obtaining the same results in an independent study), and **inferential reproducibility** (drawing the same conclusions from the same results or reanalysis).

**Direct replication** repeats the original procedure as closely as possible. **Conceptual replication** tests the same idea using different methods. A failed replication does not by itself reveal fraud or even error in the original; it may reflect chance, hidden differences in conditions, or a true limit on generalizability.

#### Evidence About the Scale of the Problem

| Study | Finding | Notes and cautions |
| --- | --- | --- |
| Prinz et al. (2011), Bayer | In-house data were fully consistent with published data in about 20–25% of 67 projects | Company-selected projects; informal report |
| Begley and Ellis (2012), Amgen | 6 of 53 landmark oncology papers confirmed | Selected high-profile studies; details of individual studies were not published |
| Open Science Collaboration (2015) | 97% of 100 original psychology studies were significant; 36% of replications were; replication effect sizes averaged about half the originals | Psychology, not biology, but influential for the field of metascience |
| Baker (2016) survey, *Nature* | Among 1,576 respondents, more than 70% had failed to reproduce another scientist's experiment and more than half had failed to reproduce their own | Self-selected survey respondents |
| Reproducibility Project: Cancer Biology (Errington et al., 2021) | 50 experiments from 23 papers were repeated; median replication effect sizes were about 85% smaller than originals | Many original protocols lacked detail, and original authors' help was often needed |
| Button et al. (2013) | Median statistical power in a set of neuroscience meta-analyses was about 21% | Low power reduces reliability of positive findings and inflates reported effects |

[Inference] Rates of non-replication probably differ widely across subfields, methods, and types of claims, so these figures should not be applied as a single number to all of biology. They do consistently indicate that incomplete reporting, small samples, and flexible analyses are widespread concerns.

#### Why Results Fail to Reproduce

```mermaid
flowchart TD
    ROOT["Failure to reproduce or replicate"] --> STAT["Statistical causes"]
    ROOT --> METH["Methodological and material causes"]
    ROOT --> REP["Reporting and documentation causes"]
    ROOT --> COMP["Computational causes"]
    ROOT --> CULT["Cultural and incentive causes"]
    ROOT --> BIO["Genuine biological variation"]

    STAT --> S1["Low power and small samples"]
    STAT --> S2["Multiple comparisons and p-hacking"]
    STAT --> S3["Pseudoreplication"]
    STAT --> S4["Publication bias"]

    METH --> M1["Misidentified or contaminated cell lines"]
    METH --> M2["Unvalidated antibodies and reagents"]
    METH --> M3["Batch effects and unblinded measurement"]
    METH --> M4["Uncontrolled sex, age, strain, housing"]

    REP --> R1["Incomplete methods"]
    REP --> R2["Selective reporting"]
    REP --> R3["Raw data unavailable"]

    COMP --> C1["Unrecorded software versions"]
    COMP --> C2["Manual undocumented steps"]
    COMP --> C3["Unset random seeds"]

    CULT --> U1["Rewards for novelty over rigor"]
    CULT --> U2["Little credit for replication or negative results"]

    BIO --> B1["Context-dependent effects"]
    BIO --> B2["Different microbiome or environment"]
```

**Statistical causes, with quantitative illustration.**

*Positive predictive value (PPV).* Ioannidis (2005) argued, in a simplified model, that the probability a "significant" finding reflects a true effect depends on prior plausibility, power, and significance level. Let $R$ be the pre-study odds that a tested relationship is true, $1-\beta$ the power, and $\alpha$ the significance level. In a simple model that ignores bias:

$$\text{PPV} = \frac{(1-\beta)\,R}{(1-\beta)\,R + \alpha}$$

| Pre-study odds $R$ | Power 0.80 | Power 0.20 |
| --- | --- | --- |
| 1 (1 true per 1 false) | 0.94 | 0.80 |
| 0.1 (1 true per 10 false) | 0.62 | 0.29 |
| 0.01 (1 true per 100 false) | 0.14 | 0.04 |

**Worked check** for $R=0.1$ and power $0.80$ with $\alpha=0.05$:

$$\text{PPV} = \frac{0.80 \times 0.1}{0.80 \times 0.1 + 0.05} = \frac{0.08}{0.13} \approx 0.62$$

So even a correctly performed significant test can be wrong a large fraction of the time when tested ideas are mostly false or power is low, and exploratory screens (for example, thousands of candidate genes) fall at the low-$R$ end. Bias, such as selective reporting, lowers PPV further.

*Multiple comparisons.* If $m$ independent true-null tests are each run at $\alpha$, the probability of at least one false positive (the family-wise error rate) is:

$$\text{FWER} = 1-(1-\alpha)^m$$

For $m=20$ and $\alpha=0.05$: $1-0.95^{20} \approx 0.64$, so there is about a 64% chance of at least one false positive. Corrections:

- **Bonferroni:** use $\alpha/m$ per test (here $0.05/20 = 0.0025$); simple but conservative.
- **Benjamini–Hochberg (BH):** controls the **false discovery rate** (expected fraction of false positives among declared discoveries). Sort $p$-values $p_{(1)}\le\dots\le p_{(m)}$, find the largest $k$ with $p_{(k)} \le \frac{k}{m}q$, and declare the first $k$ discoveries.

*Pseudoreplication* (Hurlbert, 1984): treating non-independent measurements as independent replicates. Example: 3 treated mice and 3 control mice, 10 cells measured per mouse. The statistical $n$ is 3 per group (the mouse), not 30. Treating cells as independent inflates the apparent sample size and makes tiny differences look significant. Hierarchical (mixed-effects) models or per-animal averaging address this.

*Publication bias:* positive results are more likely to be published than null results, so the published record overstates effects.

**Methodological and material causes.**

| Cause | Detail | Mitigation |
| --- | --- | --- |
| **Cell line misidentification and cross-contamination** | Lines may be mislabeled or overgrown by another line; the International Cell Line Authentication Committee (ICLAC) maintains a register of known misidentified lines | Obtain lines from reputable repositories; authenticate by short tandem repeat (STR) profiling; check ICLAC register |
| **Mycoplasma contamination** | Can alter cell behavior without visible signs | Routine testing |
| **Antibody and reagent variability** | Antibodies may lack specificity or vary between lots | Validate in the experimental context; use knockout or knockdown controls; record catalog and lot numbers |
| **Batch effects** | Technical differences between runs, days, or operators can mimic biology | Randomize samples across batches; include batch in models |
| **Unblinded measurement** | Observers' expectations influence scoring | Blind assessors to group |
| **Inadequate controls** | Missing negative or positive controls | Include both |
| **Uncontrolled biological variables** | Sex, age, strain, diet, microbiome, housing, time of day | Report and, where appropriate, include as factors; the US National Institutes of Health has required consideration of sex as a biological variable since 2016 |

**Hidden moderators and real biological variation.** Crabbe, Wahlsten, and Dudek (1999) ran the same behavioral tests on the same mouse strains in three laboratories, using standardized protocols, and still found significant laboratory effects on some measures. This shows that some "failures" reflect real context-dependence, and that detailed reporting of conditions, plus testing across multiple conditions, increases the value of a result. Deliberately varying conditions within a study (sometimes called systematic heterogenization) has been proposed as a way to improve generalizability.

**Computational causes.** Different software versions, undocumented manual steps (for example, clicking in a spreadsheet), unset random seeds, and unrecorded parameters can all change results even with identical data. Spreadsheet software auto-conversion of gene names to dates is a documented, well-known source of corrupted gene lists.

**Cultural and incentive causes.** Surveys of researchers list selective reporting, pressure to publish, and low power or weak analysis among the commonly cited contributors (Baker, 2016). Journals and funders increasingly reward transparency, but credit for replication and negative results remains limited.

#### The Reproducibility Spectrum for Computational Work

Peng (2011) described a spectrum of increasing reproducibility:

| Level | What is available | Can a reader verify results? |
| --- | --- | --- |
| 1 | Publication only | No |
| 2 | Publication + code | Partially; data missing |
| 3 | Publication + code + data | Yes, with effort |
| 4 | Linked, executable code and data | Yes, easily |
| 5 | Full replication (new data, independent confirmation) | Gold standard |

#### Practices That Improve Reproducibility

| Stage | Practice | Purpose |
| --- | --- | --- |
| **Design** | Power analysis; define experimental unit; randomization; blinding; pre-specified inclusion/exclusion rules | Reduce bias and false positives |
| **Design** | **Preregistration** (for example, trial registries, Open Science Framework) | Separate confirmatory from exploratory analysis |
| **Design** | **Registered Reports** (peer review of design before data collection; in-principle acceptance) | Remove publication bias for the study |
| **Materials** | Authentication of cell lines, validation of antibodies, **Research Resource Identifiers (RRIDs)** | Unambiguous resource identification |
| **Documentation** | Electronic lab notebooks; shared protocols (for example, protocols.io); detailed methods | Make procedures repeatable |
| **Reporting** | Reporting guidelines: ARRIVE (animals), CONSORT (randomized trials), STROBE (observational studies), PRISMA (systematic reviews), MIQE (qPCR), MIAME (microarrays) | Complete, comparable reporting |
| **Data** | Deposit raw data in public repositories (for example, GenBank/SRA, GEO, PDB, ProteomeXchange, Dryad, Zenodo); follow **FAIR** principles and community metadata standards | Enable reuse and checking |
| **Code** | Version control (for example, Git); pinned dependencies; containers; workflow managers; fixed random seeds; documented run instructions | Enable computational reproduction |
| **Analysis** | Pre-specified plan; report effect sizes with confidence intervals; correct for multiple testing; label exploratory analyses | Honest inference |
| **Publication** | Data availability statements; transparency and openness (TOP) guidelines; preprints; publishing null results and replications | Reduce publication bias |
| **Incentives and policy** | Funder rigor requirements; data-management and sharing plans (the NIH Data Management and Sharing Policy took effect in January 2023); recognition of data and code as outputs | Align rewards with reliability |

Policies change, so current requirements of the relevant funder and journal should be checked before each project.

**Preregistration vs. exploratory analysis:** preregistration does not forbid exploration. It requires that exploratory findings be **labeled** as such and treated as hypothesis-generating, since flexible analysis after seeing data invalidates the nominal $p$-value.

---

### Part III: Where Ethics and Reproducibility Intersect

```mermaid
flowchart LR
    Q["Question and hypothesis"] --> D1["Design: power analysis, randomization, blinding, preregistration"]
    D1 --> E1["Ethics review: IRB, IACUC, IBC, permits"]
    E1 --> C1["Conduct: consent, humane endpoints, lab notebook"]
    C1 --> A1["Analysis: version-controlled code, pre-specified plan"]
    A1 --> R1["Reporting: guidelines, data and code deposit"]
    R1 --> P1["Peer review, preprint, publication"]
    P1 --> V1["Replication, correction, retraction when needed"]
    V1 --> Q
```

| Intersection | Explanation | Resolution |
| --- | --- | --- |
| **Underpowered studies** | Wasteful of participants' or animals' burden, and misleading | Justify sample size ethically and statistically |
| **Selective reporting** | Violates honesty and hides burdens already borne by participants | Register trials; report all outcomes; publish null results |
| **Data sharing vs. privacy** | Sharing aids reproducibility, but may expose individuals | Controlled-access repositories, consent that anticipates sharing, de-identification with awareness of limits, data-use agreements |
| **Open materials vs. biosecurity** | Detailed methods aid replication but could aid misuse in rare dual-use cases | Case-by-case risk review; staged or restricted disclosure |
| **Replicating published work** | Repeating animal or human studies needs ethical justification | Seek existing data first; replicate only when it adds information |
| **Credit for replication** | Replicators and data curators deserve recognition | Authorship criteria, CRediT, data citation |
| **Retractions and corrections** | Prompt correction is an ethical duty | Notify journals; support transparent retraction notices |
| **Community engagement** | Sharing data about a group touches collective interests | Use CARE principles alongside FAIR |

---

### Worked Example 1: Reading a Multiple-Testing Problem by Hand

A researcher tests 10 candidate genes for an association with a phenotype and obtains these sorted $p$-values:

| Rank $i$ | $p_{(i)}$ | BH threshold $\frac{i}{10}\times 0.05$ | $p_{(i)} \le$ threshold? |
| --- | --- | --- | --- |
| 1 | 0.001 | 0.005 | Yes |
| 2 | 0.008 | 0.010 | Yes |
| 3 | 0.014 | 0.015 | Yes |
| 4 | 0.021 | 0.020 | No |
| 5 | 0.040 | 0.025 | No |
| 6 | 0.055 | 0.030 | No |
| 7 | 0.120 | 0.035 | No |
| 8 | 0.300 | 0.040 | No |
| 9 | 0.550 | 0.045 | No |
| 10 | 0.800 | 0.050 | No |

**Output**

- **Uncorrected at 0.05:** 5 genes called significant (ranks 1 to 5).
- **Bonferroni** ($0.05/10 = 0.005$): 1 gene (rank 1).
- **Benjamini–Hochberg at $q=0.05$:** the largest $k$ with $p_{(k)} \le$ threshold is $k=3$, so ranks 1 to 3 are declared discoveries.

**Conclusion.** The decision rule must be chosen **before** seeing results. Choosing the method that yields the most hits afterward is itself a questionable research practice. Also, the correction applies to the whole family of tests actually performed, including those never reported.

---

### Worked Example 2: A Preregistration Plan

An illustrative template (the study details are hypothetical):

| Section | Example content |
| --- | --- |
| **Title** | Effect of compound X on fasting blood glucose in diet-induced obese mice |
| **Hypothesis** | Compound X lowers fasting blood glucose relative to vehicle after 4 weeks |
| **Design** | Two parallel groups, vehicle vs. compound X, randomized by computer-generated sequence |
| **Experimental unit** | Individual mouse (singly assigned, housed by cage; cage included as a random effect) |
| **Sample size justification** | Standardized effect $d=1.0$, $\alpha=0.05$ two-sided, power 0.80, giving 17 per group; allow for 2 expected exclusions, so 19 per group |
| **Blinding** | Treatment coded; person measuring glucose does not know group allocation |
| **Primary outcome** | Fasting blood glucose at week 4 |
| **Secondary outcomes** | Body weight; fasting insulin |
| **Inclusion criteria** | Males and females of stated age and weight range; analyzed with sex as a factor |
| **Exclusion criteria (stated in advance)** | Death or humane-endpoint removal for reasons unrelated to treatment; documented technical failure of measurement; each exclusion reported with reason |
| **Analysis** | Linear model of glucose on group, sex, and baseline glucose, with cage as a random effect; two-sided test; 95% confidence interval reported |
| **Multiplicity** | Primary outcome tested at $\alpha=0.05$; secondary outcomes reported with BH-adjusted values |
| **Stopping rule** | No interim looks; humane endpoints as in the approved animal protocol |
| **Ethics approvals** | Animal protocol approval reference (to be filled in) |
| **Data and code sharing** | Raw measurements and analysis scripts deposited in a public repository at publication |

---

### Worked Example 3: A Reproducible Computational Project

**Directory layout**

```text
project/
├── README.md                 # purpose, how to run, expected outputs
├── environment.yml           # pinned software environment
├── Snakefile                 # workflow definition
├── data/
│   ├── raw/                  # never edited; read-only
│   └── processed/
├── code/
│   └── provenance.py         # records inputs, versions, seed
├── results/
│   └── provenance.json
└── LICENSE
```

**Pinned environment (illustrative versions)**

```yaml
name: rnaseq-study
channels:
  - conda-forge
  - bioconda
dependencies:
  - python=3.11
  - numpy=1.26
  - scipy=1.11
  - pandas=2.1
  - snakemake=7.32
```

**Provenance recording script**

```python
import hashlib
import json
import os
import platform
import sys
from datetime import datetime, timezone

import numpy as np
import scipy

SEED = 20260101
rng = np.random.default_rng(SEED)  # use this generator for all randomness


def sha256(path, chunk=1 << 20):
    """Return the SHA-256 checksum of a file."""
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()


def write_provenance(inputs, out_path="results/provenance.json"):
    """Record what was run, with what, on which inputs."""
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    record = {
        "timestamp_utc": datetime.now(timezone.utc).isoformat(),
        "python": sys.version,
        "platform": platform.platform(),
        "numpy": np.__version__,
        "scipy": scipy.__version__,
        "seed": SEED,
        "inputs": {p: sha256(p) for p in inputs},
    }
    with open(out_path, "w") as f:
        json.dump(record, f, indent=2)
```

**Workflow definition (Snakemake, illustrative)**

```text
rule all:
    input: "results/de_results.csv"

rule differential_expression:
    input:
        counts="data/raw/counts.csv",
        meta="data/raw/sample_metadata.csv"
    output: "results/de_results.csv"
    params: seed=20260101
    shell:
        "python code/de_analysis.py --counts {input.counts} "
        "--meta {input.meta} --seed {params.seed} --out {output}"
```

**Key Points**

- Checksums confirm that a reader is using the same input files.
- The environment file and workflow make the steps executable end to end instead of dependent on memory or manual actions.
- Exact numerical identity across different operating systems or hardware is not guaranteed for all numerical libraries, so the goal is typically results that agree within stated tolerance, and containers can tighten this further. Behavior may vary by software and platform.
- Raw data are kept read-only, and every transformation is a recorded, re-runnable step.

---

### Common Pitfalls and Misconceptions

| Misconception or error | Correction |
| --- | --- |
| "If the committee approved it, it is ethical." | Approval is necessary but not sufficient; investigators remain responsible for ongoing conduct |
| "De-identified data carry no privacy risk." | Re-identification is sometimes possible, especially for genomic data |
| "Consent is a form to sign." | Consent is a process of information, understanding, and voluntary choice |
| "Using fewer animals is always more ethical." | Too few animals can produce uninterpretable results and waste the animals used |
| "A failed replication means the original was fraudulent." | Chance, hidden moderators, underpowered replication, or different conditions are all possible |
| "A successful replication proves the effect is real in general." | It increases confidence within tested conditions; generalizability needs separate testing |
| "Reproducibility and replicability are interchangeable." | They name different things, and usage varies between fields, so define them when you write |
| "Preregistration prevents exploration." | It separates confirmatory from exploratory work, and exploration should be labeled |
| "Removing outliers is harmless." | Post hoc exclusions without rules can create or erase effects |
| "Negative results are failures not worth publishing." | They correct the record and prevent wasted effort |
| "Open data always means unrestricted data." | Sensitive data can be shared under controlled access |
| "Sharing code means the analysis is reproducible." | Without data, environment, and instructions, it may not be |
| "Honest mistakes must be hidden to protect reputation." | Prompt correction is an ethical duty and is respected |
| "Authorship goes to whoever holds the grant." | Authorship requires substantive contribution and accountability |

---

### Quality Checklist

**Ethics checklist before starting a study:**

- [ ] Scientific question is worth the burden, and design can answer it
- [ ] Required reviews (human, animal, biosafety, permits) obtained before work begins
- [ ] Consent process and materials match population and risks
- [ ] Privacy plan and data-sharing consent are consistent
- [ ] Animal plan addresses replacement, reduction, refinement, and humane endpoints
- [ ] Conflicts of interest disclosed
- [ ] Authorship expectations discussed in writing
- [ ] Local partners and communities engaged for field or community research
- [ ] Dual-use and biosafety risks considered

**Reproducibility checklist before submitting a paper:**

- [ ] Hypotheses, primary outcomes, and analysis plan pre-specified (or exploratory work labeled)
- [ ] Experimental unit, sample size justification, randomization, and blinding reported
- [ ] Exclusions and attrition reported with reasons
- [ ] Reagents, strains, and cell lines identified and authenticated (RRIDs where available)
- [ ] Complete methods with enough detail for repetition
- [ ] Reporting guideline followed (ARRIVE, CONSORT, STROBE, and so on)
- [ ] Raw data and metadata deposited in an appropriate repository
- [ ] Code, environment, and run instructions shared and tested on a clean machine
- [ ] Effect sizes and confidence intervals reported alongside $p$-values
- [ ] Multiple testing addressed
- [ ] Limitations and generalizability stated honestly

---

### Checkpoint B: Verify Understanding

1. Name the three Belmont principles and give one practical application of each.
2. A researcher is asked to use blood samples collected for a diabetes study to examine ancestry. What ethical questions arise?
3. After seeing that a result is not significant, a student removes two "outliers" and the result becomes significant. What is wrong, and what should have been done?
4. A lab fails to replicate a published finding. List four non-fraud explanations and three steps to investigate.
5. With $R=0.1$, $\alpha=0.05$, and power 0.20, compute the PPV and interpret it.
6. A senior scientist who supplied funding but did not take part in the research or writing asks to be listed as an author. How does the ICMJE standard apply?
7. Why is data sharing sometimes in tension with participant privacy, and what are two ways to manage it?

**Answers**

1. Respect for persons (informed consent); beneficence (risk–benefit assessment and monitoring); justice (fair subject selection).
2. Whether the original consent covers ancestry research; whether community consent or tribal or group authority applies; privacy and stigma risks; possible need for re-consent or new review. This mirrors the Havasupai case.
3. Post hoc exclusions after seeing results inflate false positives. Exclusion criteria should have been defined in advance (and justified by technical or procedural reasons), applied blind to group, and any deviations reported, with the analysis shown both with and without the points.
4. Possible explanations: chance or low power in either study; differences in reagents or cell line identity; unrecorded differences in conditions (strain, sex, microbiome, housing); different analysis choices; publication bias inflating the original effect. Steps: contact the original authors for protocols and data; compare materials and authenticate them; reanalyze with the original analysis code; run a properly powered, preregistered replication; report the outcome regardless of direction.
5. $\text{PPV} = \frac{0.2\times0.1}{0.2\times0.1+0.05} = \frac{0.02}{0.07} \approx 0.29$. Roughly 29% of significant findings in such a setting would reflect true effects, under this simplified model without bias.
6. Funding or supervision alone does not meet all four criteria (substantial contribution, drafting or revising, approval, accountability). Listing such a person would be gift authorship; an acknowledgment is the appropriate form of credit.
7. Sharing raw data allows verification and reuse, but detailed individual-level data may allow re-identification. Options include controlled-access repositories with data-use agreements, consent that anticipates sharing, minimizing identifiers, and sharing derived or aggregated data where appropriate.

---

**Key Points**

- **Research ethics** protects participants, animals, communities, and the integrity of the scientific record, and rests on principles (respect for persons, beneficence, justice; the 3Rs for animals) that committees and investigators apply together.
- **Misconduct** is defined narrowly (fabrication, falsification, plagiarism), but many questionable practices short of misconduct also damage reliability.
- **Reproducibility** (same data and code, same results) and **replicability** (new data, consistent results) are distinct, and terminology varies by field.
- Low power, flexible analysis, selective reporting, pseudoreplication, unvalidated materials, and undocumented computation are common, addressable causes of irreproducible results.
- Failure to replicate is evidence to investigate, not proof of fraud.
- Scientific validity is itself an ethical requirement, so rigorous design, preregistration, transparent reporting, and sharing of data and code are ethical as well as technical practices.
- Tensions (privacy versus sharing, openness versus biosecurity) are managed through controlled access, consent design, and case-by-case review.

**Conclusion**

Ethics determines whether research is conducted in a way that respects people, animals, and communities, and reproducibility determines whether its conclusions can be trusted and built upon. They reinforce each other: transparent, well-designed, honestly reported work is easier to review, check, and correct. A researcher who plans for review and consent before collecting data, preregisters and justifies sample sizes, documents materials and code, shares data responsibly, and corrects errors promptly is practicing both.

**Related Topics**

- Experimental design: controls, randomization, blinding, power, and sample-size planning
- Statistical inference: $p$-values, effect sizes, confidence intervals, multiple-comparison control, and Bayesian methods
- Metascience and meta-research methods
- Clinical trial design, registration, and data monitoring
- Data management plans, metadata standards, and FAIR and CARE principles
- Research software engineering, containers, and workflow managers
- Biosafety, biosecurity, and governance of emerging technologies such as genome editing and gene drives
- Indigenous data sovereignty and community-based participatory research
- Scholarly publishing: peer review, preprints, retractions, and open access
- Intellectual property, material transfer agreements, and conflicts of interest
- Philosophy of science: evidence, falsification, and theory change