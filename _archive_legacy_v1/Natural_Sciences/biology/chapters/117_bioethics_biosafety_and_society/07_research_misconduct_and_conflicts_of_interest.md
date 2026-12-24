## Research Misconduct and Conflicts of Interest


### Definition and Scope

Research misconduct refers to violations of the ethical and procedural standards governing the conduct, reporting, and reviewing of scientific research. Conflicts of interest (COI) refer to situations in which an individual's personal, financial, or professional interests could improperly influence their objectivity in research design, execution, reporting, or review. Both undermine the integrity of the scientific record and public trust in biological and biomedical research.

**Key Points**

- Research misconduct is formally defined by most funding and oversight bodies (e.g., the U.S. Office of Research Integrity, ORI) as fabrication, falsification, or plagiarism (FFP) in proposing, performing, or reviewing research, or in reporting research results
- Conflicts of interest are not inherently misconduct — they are a risk factor that requires disclosure and management, distinct from proven wrongdoing
- Both concepts are central to the responsible conduct of research (RCR) training required by most research institutions and funding agencies

### The FFP Framework

**Fabrication**

Fabrication is making up data or results and recording or reporting them as though real. This includes inventing entire datasets, experimental outcomes, or clinical trial results that were never actually collected.

**Falsification**

Falsification is manipulating research materials, equipment, or processes, or changing/omitting data or results such that the research is not accurately represented in the record. Examples include selectively removing outlier data points without statistical justification, digitally altering gel electrophoresis images, or adjusting figures to produce a desired statistical outcome.

**Plagiarism**

Plagiarism is the appropriation of another person's ideas, processes, results, or words without giving appropriate credit. This includes verbatim copying of text, paraphrasing without citation, and self-plagiarism (recycling one's own previously published material without disclosure).

**Important Distinction**

Honest error and differences of scientific opinion are explicitly excluded from the FFP definition of misconduct. [Inference] This distinction exists because misconduct findings typically require both an act of fabrication, falsification, or plagiarism *and* a demonstration that the act was committed intentionally, knowingly, or recklessly — inadvertent mistakes in data recording or interpretation do not, by themselves, meet the threshold.

### Adjacent Questionable Research Practices (QRPs)

Beyond formal FFP misconduct, a broader category of "questionable research practices" undermines research integrity without necessarily meeting legal misconduct thresholds:

- **HARKing** (Hypothesizing After Results are Known): presenting a post-hoc hypothesis as though it were the a priori hypothesis
- **P-hacking**: selectively analyzing or reporting data (e.g., trying multiple statistical tests, subgroups, or stopping rules) until a statistically significant result emerges
- **Salami slicing**: dividing a single dataset or study into multiple minimal publications to inflate publication count
- **Gift/honorary authorship**: including authors who did not make substantive intellectual contributions
- **Ghost authorship**: omitting individuals (often industry statisticians or medical writers) who made substantive contributions, typically to obscure sponsor involvement

| Category | Intent Required | Formal Misconduct? |
| --- | --- | --- |
| Fabrication | Yes | Yes |
| Falsification | Yes | Yes |
| Plagiarism | Yes | Yes |
| Honest error | No | No |
| P-hacking / HARKing | Ambiguous / often unintentional | Generally no (QRP) |

### Conflicts of Interest: Typology

**Financial COI**

Arises when a researcher holds equity, consulting fees, patents, or royalty interests connected to the outcome of their research. A commonly cited example is a researcher evaluating a drug's efficacy while holding stock in the pharmaceutical company that manufactures it.

**Non-Financial COI**

Includes personal relationships (evaluating the work of a close collaborator, family member, or rival), institutional loyalty, or ideological commitment to a hypothesis. These are harder to detect and regulate than financial COI because they lack a quantifiable disclosure metric.

**Institutional COI**

Occurs when the research institution itself has a financial stake (e.g., equity in a spinout company, patent licensing revenue) that could influence institutional oversight of the research.

**Publication and Peer Review COI**

Arises when journal editors or peer reviewers have relationships with authors (collaborators, competitors, former students/advisors) that could bias the fairness of manuscript evaluation.

### Illustration: Research Integrity Decision Pathway

```mermaid
flowchart TD
    A[Allegation or concern raised] --> B{Does it involve FFP: fabrication, falsification, plagiarism?}
    B -->|No| C[Handled as questionable research practice or authorship dispute]
    B -->|Yes| D[Institutional Research Integrity Officer conducts inquiry]
    D --> E{Sufficient evidence to proceed?}
    E -->|No| F[Case closed, findings recorded]
    E -->|Yes| G[Formal investigation convened]
    G --> H{Misconduct substantiated?}
    H -->|No| F
    H -->|Yes| I[Sanctions: retraction, funding debarment, employment action]
    I --> J[Report to funding agency oversight body]
```

### Institutional and Regulatory Oversight

**United States**

The Office of Research Integrity (ORI) oversees research misconduct for institutions receiving Public Health Service (PHS) funding (including NIH-funded biological and biomedical research). ORI defines misconduct via 42 C.F.R. Part 93 and requires institutions to maintain policies for inquiry and investigation, including a preliminary inquiry phase followed by a formal investigation if warranted.

**Journal and Publisher Mechanisms**

The Committee on Publication Ethics (COPE) provides internationally recognized flowcharts and guidelines for journal editors handling suspected misconduct, plagiarism, authorship disputes, and image manipulation. Retraction is the formal mechanism by which a published, peer-reviewed article is flagged as unreliable and removed from the citable literature, while remaining accessible with a retraction notice for transparency.

**Disclosure Requirements**

Most journals and funding agencies mandate formal COI disclosure forms (e.g., the ICMJE Disclosure Form used across biomedical journals), requiring authors to report financial relationships, funding sources, and any interests relevant to the submitted work within a defined look-back period (commonly 36 months).

### Worked Example

**Example**

A biology researcher submits a manuscript reporting that a novel dietary supplement reduces inflammatory markers in a mouse model. Post-publication review reveals: (1) the researcher's spouse owns the company that manufactures the supplement, undisclosed in the COI statement; (2) western blot images in Figure 3 show duplicated bands inconsistent with distinct experimental conditions.

- The undisclosed financial relationship constitutes a conflict-of-interest violation (non-disclosure), which is procedurally distinct from misconduct but is itself typically sanctionable under journal and institutional policy
- The duplicated blot images require investigation to distinguish between falsification (intentional image manipulation) and honest error (accidental mislabeling during figure assembly)
- Journal response would typically follow COPE guidelines: contact the corresponding author for raw data and explanation, potentially issue an Expression of Concern pending investigation, and refer the matter to the researcher's institution for formal inquiry

### Detection and Statistical Forensics

Quantitative methods increasingly support misconduct detection in biological data:

- **Benford's Law analysis**: examines whether the leading-digit distribution of reported numerical data matches the expected logarithmic distribution found in naturally occurring datasets; substantial deviation can flag fabricated data, though it is not proof by itself
- **Image forensics**: software-based detection of duplicated, rotated, or spliced regions in gel/blot images (widely used following high-profile image-integrity scandals in biomedical publishing)
- **Statistical implausibility checks**: unusually small variance, implausibly "clean" effect sizes, or too-perfect agreement with hypothesized outcomes across many independent measurements

[Inference] These forensic tools generally function as screening flags that prompt further investigation rather than as standalone conclusive evidence of misconduct, since legitimate biological variability can sometimes appear statistically unusual by chance.

### Consequences and Sanctions

| Level | Possible Consequence |
| --- | --- |
| Publication | Correction, Expression of Concern, or Retraction |
| Institutional | Termination, formal reprimand, mentorship restrictions |
| Funding agency | Debarment from future federal funding (temporary or permanent) |
| Professional | Loss of licensure (for clinician-researchers), professional society sanctions |
| Legal | Civil or criminal liability in cases involving fraud against government funding bodies (e.g., False Claims Act cases in the U.S.) |

### Related Topics

- Responsible Conduct of Research (RCR) training frameworks
- Reproducibility and the replication crisis in biological sciences
- Authorship criteria and the ICMJE guidelines
- Institutional Review Boards (IRBs) and research ethics oversight
- Whistleblower protections in academic research settings
- Open science practices (preregistration, data sharing) as misconduct-prevention tools
- Retraction Watch and post-publication peer review mechanisms