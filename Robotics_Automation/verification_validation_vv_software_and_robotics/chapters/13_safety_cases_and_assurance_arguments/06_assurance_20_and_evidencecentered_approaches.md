## Assurance 2.0 and Evidence-Centered Approaches


### Conceptual Foundation

Assurance 2.0 is a modernized framework for constructing and assessing assurance cases, developed principally by Robin Bloomfield (Adelard) and John Rushby (SRI International), intended to make assurance case construction and assessment both more rigorous and more straightforward. The framework is designed to make the construction and assessment of assurance cases more straightforward while also more rigorous, on the basis that rigor itself reduces the "bewilderment of choice" and makes assurance cases more systematic and predictable. Rather than introducing an entirely new notation, Assurance 2.0 builds directly on the established Claims-Argument-Evidence (CAE) foundation, but sharpens its underlying philosophy: it foregrounds explicit reasoning quality, formal treatment of confidence, and systematic elicitation of defeaters as first-class, mandatory components of every assurance case rather than optional supplementary review activities. [Sri](https://www.csl.sri.com/users/rushby/assurance2.0)

The framework was proposed as an enabler that supports innovation and continuous incremental assurance, addressing the perception of traditional assurance as a brake on innovation that is often costly and time-consuming. It was developed partly in response to newer classes of system that strain traditional, purely process-compliance-oriented assurance approaches. These challenges include autonomous systems whose major functions are driven by machine learning and AI, alongside the persistent, familiar need for efficient, effective, and timely assurance. [Semantic Scholar](https://www.semanticscholar.org/paper/Assurance-2.0:-A-Manifesto-Bloomfield-Rushby/b8bb6657284c274d88be6f796fb5350239375dfa)[Semantic Scholar](https://www.semanticscholar.org/paper/Assurance-2.0:-A-Manifesto-Bloomfield-Rushby/b8bb6657284c274d88be6f796fb5350239375dfa)

**Key Points**

- Assurance 2.0 builds on, rather than replaces, the Claims-Argument-Evidence (CAE) model already discussed under Claims, Arguments, and Evidence (CAE) Notation.
- Its central innovation is treating confidence assessment and defeater identification as mandatory, formally structured components of case construction, not optional post-hoc review.
- The goal of an Assurance 2.0 case is explicitly framed as **indefeasible confidence** — confidence that remains justified even after systematic attempts to identify grounds for doubt.
- Development has been supported by a DARPA-funded project (with Adelard, UT Dallas, and Honeywell) producing a tool called **CLARISSA**, providing computational support for constructing, checking, and reasoning about Assurance 2.0 cases.

### Natural Language Deductivism

A distinctive methodological commitment of Assurance 2.0 is what its developers term **Natural Language Deductivism**: constructing arguments so that, wherever feasible, each reasoning step is framed as a deductively valid inference — if the premises (sub-claims and evidence) are true, the conclusion (parent claim) necessarily follows — rather than relying on looser, inductive "the evidence generally supports this claim" reasoning left informally justified. This approach separates deductive and inductive reasoning explicitly, combined with a practical indefeasibility criterion for justified belief, and frames this through the concept of defeaters — both undercutting and rebutting — motivating construction of arguments that are predominately deductive. [arxiv](https://arxiv.org/pdf/2408.11699)

This is a stronger requirement than typical GSN or CAE practice, where a Strategy or Argument node's inferential rigor is often left implicit or only loosely characterized. Under Natural Language Deductivism, each inference step is examined for whether stated premises genuinely entail the conclusion in ordinary logical terms, forcing any missing premise (an unstated assumption doing hidden work) to be made explicit rather than silently relied upon.

```mermaid
flowchart TD
    P1["Premise: Evidence E1
(explicit, traceable)"] --> Inf{{"Deductive Inference:
all premises stated explicitly,
none hidden"}}
    P2["Premise: Evidence E2"] --> Inf
    P3["Premise: Explicit Assumption A1
(surfaced, not hidden)"] --> Inf
    Inf --> Cl["Claim: necessarily follows
if premises hold"]
```

**[Inference]** In practice, achieving full deductive validity for every inference step in a real engineering safety argument is rarely fully attainable, since real-world claims about physical and software systems typically rest on some irreducibly inductive/empirical premises (e.g., "this component's observed failure rate will hold in future operation"); the practical value of Natural Language Deductivism is less about achieving perfect deductive closure everywhere and more about relentlessly surfacing which premises are being relied upon, so that inductive or probabilistic premises are explicitly labeled as such rather than smuggled into an argument that reads as though it were purely deductive.

### The Four Perspectives on Confidence

A defining contribution of Assurance 2.0 is its explicit rejection of reducing confidence to a single number or attribute. The framework argues that confidence cannot be reduced to a single attribute or measurement, and instead should be based on attributes drawing on three different perspectives: positive, negative, and residual doubts. Later work synthesizing the approach organizes this into four perspectives: logical soundness, probabilistic assessment, dialectical examination, and residual risks. [Semantic Scholar](https://www.semanticscholar.org/paper/Assessing-Confidence-with-Assurance-2.0-Rushby-Bloomfield/2f76da1acf7ebd62bce6ecd4a8136a5e85d76f30)[ADS](https://ui.adsabs.harvard.edu/abs/2024arXiv240910665B/abstract)

| Perspective | Focus | Central Question |
| --- | --- | --- |
| **Logical Soundness** | The argument's deductive structure | Does the conclusion actually, validly follow from its explicitly stated premises? |
| **Probabilistic Assessment** | Confidence in the evidence itself | How much does this specific piece of evidence increase belief in the premise it supports? |
| **Dialectical Examination** | Systematic search for counter-argument | Have defeaters been actively sought out, and adequately addressed or rebutted? |
| **Residual Risk** | What remains unaddressed | What doubt or risk remains even after the above three perspectives have been applied? |

The primary positive measure for the logical-soundness perspective is soundness, interpreting the argument as a logical proof; confidence in evidence can additionally be expressed probabilistically, using confirmation measures to ensure the "weight" of evidence crosses some threshold. This directly parallels, and formalizes, the informal confidence discussion introduced under Confidence and Defeater Analysis in Assurance Cases — Assurance 2.0 provides one of the more fully worked-out, published formal treatments of that same underlying concern. [Semantic Scholar](https://www.semanticscholar.org/paper/Assessing-Confidence-with-Assurance-2.0-Rushby-Bloomfield/2f76da1acf7ebd62bce6ecd4a8136a5e85d76f30)

```mermaid
flowchart TD
    C["Overall Confidence
in Top Claim"] --> P1["Logical Soundness:
deductive validity check"]
    C --> P2["Probabilistic Assessment:
confirmation measures on evidence"]
    C --> P3["Dialectical Examination:
systematic defeater search"]
    C --> P4["Residual Risk:
explicit disclosure of
what remains unaddressed"]
```

### Defeaters and Eliminative Argumentation

Assurance 2.0 formalizes defeater analysis (introduced generally under Confidence and Defeater Analysis in Assurance Cases) through a specific published treatment of **defeaters and eliminative argumentation**. The framework's treatment of confidence frames the notion of defeaters — both undercutting and rebutting — and motivates the construction of predominately deductive arguments as a direct countermeasure. [arxiv](https://arxiv.org/pdf/2408.11699)

The **eliminative** character of this argumentation is directly analogous to Baconian eliminative induction: rather than treating an argument as confirmed simply because no counter-evidence has yet surfaced, Assurance 2.0's dialectical-examination perspective requires demonstrating that a systematic, disciplined search for defeaters was actually conducted and that each identified defeater was addressed — either eliminated through additional evidence or argument revision, or explicitly acknowledged as residual risk. This is what "indefeasible confidence" refers to: not that no defeater could conceivably exist, but that the case has actively and systematically searched for defeaters and can show its work in having done so.

### Evidence-Centered Emphasis

Assurance 2.0's name and manifesto explicitly foreground evidence over process-compliance framing. The framework places increased focus on the reasoning and evidence employed in a case, with explicit identification of defeaters and counterevidence, as its route to greater rigor. This evidence-centered emphasis manifests in several concrete practices distinguishing Assurance 2.0 cases from looser CAE or GSN practice: [Semantic Scholar](https://www.semanticscholar.org/paper/Assurance-2.0:-A-Manifesto-Bloomfield-Rushby/b8bb6657284c274d88be6f796fb5350239375dfa)

- **Explicit evidential weight** — rather than treating a Solution/Evidence node as a binary "present or absent" reference, Assurance 2.0's probabilistic-assessment perspective requires characterizing how strongly a specific piece of evidence actually confirms the premise it is cited for, using confirmation-theoretic measures rather than an implicit assumption that any cited evidence is automatically sufficient.
- **Explicit assumption surfacing** — consistent with Natural Language Deductivism, every assumption an inference step relies upon must be stated as an explicit premise, subject to its own confidence assessment and defeater search, rather than left as unstated background.
- **Reusable, incremental assurance** — the manifesto's framing around "continuous incremental assurance" reflects a design intent that evidence and argument fragments be structured so that later changes to a system (a software update, a new operational deployment context) can be assessed by re-evaluating only the affected portions of the case, rather than requiring a full case reconstruction — directly relevant to the reusable argument-pattern concept discussed under Assurance Case Patterns and Anti-Patterns.

### Comparison to GSN and CAE Practice

| Aspect | Traditional GSN / CAE Practice | Assurance 2.0 |
| --- | --- | --- |
| Inference step rigor | Strategy/Argument node's validity often left informally justified | Explicit push toward deductively valid reasoning (Natural Language Deductivism) |
| Confidence treatment | Often implicit or informal; addressed inconsistently across organizations | Formalized across four explicit perspectives (soundness, probabilistic, dialectical, residual) |
| Defeater handling | Recommended good practice (per Confidence and Defeater Analysis in Assurance Cases), but not always mandatory or formally integrated | Central, mandatory component; "indefeasible confidence" is the framework's explicit goal |
| Assumption treatment | May remain implicit within a Strategy's informal rationale | Must be surfaced as an explicit, separately assessed premise |
| Tooling | Various (ASCE, GSN community tools) | CLARISSA, purpose-built for Assurance 2.0's confidence/defeater model |

**[Unverified]** This comparison characterizes general practice tendencies rather than an absolute rule; individual organizations applying GSN or CAE rigorously, particularly those already incorporating formal confidence and defeater analysis as described in the preceding topic, may achieve rigor comparable to Assurance 2.0 in practice — the distinction is one of what the notation/framework formally mandates and structures by default, not an absolute claim that GSN/CAE arguments are inherently weaker.

### The CLARISSA Toolset

Assurance 2.0's development has included a DARPA-funded project with Adelard and UT Dallas, led by Honeywell, developing tool support and applications for the framework under the name CLARISSA. The toolset is intended to provide computational support for constructing Assurance 2.0 cases and automating aspects of their semantic analysis. One published direction builds on this by using s(CASP), a goal-directed Answer Set Programming reasoning engine, to automate semantic analysis of system assurance cases constructed within the Assurance 2.0 framework. [Sri](https://www.csl.sri.com/~rushby/assurance-cases.html)[arxiv](https://arxiv.org/pdf/2408.11699)

**[Unverified]** As with any actively developed research tooling, CLARISSA's current feature set and availability should be verified against the project's current publications rather than assumed static, since research toolsets in this area continue to evolve; the papers cited above represent the framework and tooling as documented as of their respective publication dates.

### Worked Example: Applying Assurance 2.0 Structure to a Redundant Sensor Claim

Building on the SIL 2 sensor subsystem example used under Confidence and Defeater Analysis in Assurance Cases, an Assurance 2.0 treatment would additionally require:

- **Explicit deductive framing**: "IF Channel A and Channel B have verified-independent failure modes (Premise 1), AND Channel A's failure rate is $\lambda_A$ with confidence derived from qualification test evidence (Premise 2), AND Channel B's failure rate is $\lambda_B$ with confidence derived from independent qualification test evidence (Premise 3), THEN the combined failure probability is $\lambda_A \times \lambda_B$ and meets the SIL 2 PFH target (Conclusion)" — with the independence premise stated explicitly rather than folded silently into the probability calculation.
- **Probabilistic assessment of each premise's evidential support**: rather than treating the qualification test reports as binary present/absent evidence, assessing how strongly the specific sample size and test conditions actually confirm the stated failure rate premises.
- **Dialectical examination**: systematically eliciting undermining, undercutting, and rebutting defeaters against each premise (as illustrated in the previous topic's worked example), with each disposed of via mitigation, documented dismissal, or accepted residual risk.
- **Residual risk perspective**: an explicit statement of what doubt remains even after the above three perspectives have been applied — for instance, that the independence verification, however rigorous, cannot exhaustively rule out an unforeseen shared failure mode not yet observed in either channel's operational history.

### Conclusion

Assurance 2.0 represents a formalized evolution of the Claims-Argument-Evidence tradition, distinguished by its insistence on Natural Language Deductivism (making inference steps and their assumptions explicit and, where possible, deductively valid), its structured four-perspective treatment of confidence (logical soundness, probabilistic assessment, dialectical examination, and residual risk), and its treatment of defeater elicitation as a mandatory, eliminative-argumentation discipline rather than an optional review activity. By foregrounding evidence quality and systematic doubt elicitation as the route to rigor — rather than relying primarily on structural compliance with a notation or a development-process standard — the framework directly extends the confidence and defeater concepts introduced earlier in this chapter into a more fully formalized, actively tooled (via CLARISSA) methodology particularly aimed at the assurance challenges posed by autonomous and learning-enabled systems.

**Related Topics**

- Confidence and Defeater Analysis in Assurance Cases as the conceptual foundation Assurance 2.0 formalizes
- Claims, Arguments, and Evidence (CAE) Notation as the structural basis Assurance 2.0 builds upon
- CLARISSA toolset architecture and Answer Set Programming-based semantic case analysis
- Confirmation-theoretic measures for quantifying evidential weight in assurance arguments
- Safety of the Intended Functionality (SOTIF) assurance approaches for learning-enabled autonomous systems
- Continuous/incremental assurance case maintenance across system lifecycle updates