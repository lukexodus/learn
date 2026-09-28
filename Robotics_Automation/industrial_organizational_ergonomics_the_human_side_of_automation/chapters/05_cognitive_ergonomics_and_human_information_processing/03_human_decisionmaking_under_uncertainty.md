## Human Decision-Making Under Uncertainty


### Definition and Scope

This topic addresses how humans select among alternative courses of action when outcomes are probabilistic, information is incomplete, or time pressure constrains deliberation. It covers normative models of rational choice, descriptive models of how humans actually deviate from those norms, heuristics and biases, and naturalistic decision-making frameworks developed specifically for time-pressured operational environments. Decision-making occupies the stage in the Human Information Processing pipeline that follows perception, attention, and memory retrieval, and precedes response selection and execution.

### Normative vs. Descriptive Decision Models

**Key Points**

- **Normative models** — prescribe how a rational decision-maker *should* choose to maximize expected value or expected utility, given a set of alternatives and probabilistic outcomes; **Expected Utility Theory** is the canonical normative framework
- **Descriptive models** — describe how humans *actually* make decisions, which systematically and predictably deviates from normative prescriptions
- The persistent gap between normative and descriptive models is the central empirical finding motivating decades of judgment and decision-making (JDM) research, and has direct design implications: interfaces and procedures built on normative assumptions alone will mispredict actual operator behavior

Expected value for a choice with outcomes $x_i$ occurring with probability $p_i$ is:

$$EV = \sum_i p_i x_i$$

Expected Utility Theory replaces raw outcome values with a utility function $u(x_i)$ to account for phenomena such as risk aversion, since observed human choices frequently violate expected-value maximization even when probabilities are known and stated.

### Prospect Theory

Prospect Theory, developed by Kahneman and Tversky, is the dominant descriptive alternative to Expected Utility Theory and identifies several systematic departures from normative rationality:

- **Loss aversion** — losses are weighted more heavily than equivalent-magnitude gains in subjective evaluation, producing asymmetric risk preferences depending on how a choice is framed
- **Reference dependence** — outcomes are evaluated as gains or losses relative to a reference point (often the status quo) rather than in terms of absolute final wealth or state
- **Framing effects** — logically equivalent decisions produce different choices depending on whether options are framed in terms of gains or losses (e.g., "90% survival rate" versus "10% mortality rate" framing of identical clinical outcomes producing different choice patterns)
- **Probability weighting** — humans systematically overweight small probabilities and underweight large/near-certain probabilities relative to their objective values, rather than weighting probabilities linearly as normative models assume

### Heuristics and Cognitive Biases

**Key Points**

- **Availability heuristic** — probability/frequency judgments are influenced by how easily relevant examples come to mind, which can be distorted by recency or vividness independent of actual base rates (e.g., overestimating a rare failure mode's likelihood shortly after a memorable incident)
- **Representativeness heuristic** — probability judgments based on similarity to a prototype or stereotype, which can lead to neglect of statistical base rates
- **Anchoring and adjustment** — initial reference values (anchors) disproportionately influence subsequent numeric estimates, even when the anchor is arbitrary or explicitly irrelevant
- **Confirmation bias** — tendency to selectively seek, interpret, or recall information that confirms existing beliefs or hypotheses, directly relevant to diagnostic and troubleshooting task performance
- **Overconfidence bias** — subjective confidence in judgments or predictions systematically exceeds objective accuracy, particularly pronounced in domains requiring difficult probabilistic judgment under uncertainty

These heuristics are generally understood as adaptive, resource-efficient cognitive shortcuts that perform well under many everyday conditions but produce predictable, systematic errors under specific circumstances — they are not random noise or simple carelessness, a distinction with direct implications for error-mitigation design (see below).

### Naturalistic Decision-Making (NDM)

Classical JDM research on decision biases was largely conducted using abstract laboratory choice tasks; **Naturalistic Decision-Making** emerged as a complementary framework specifically to describe expert decision-making in real-world, time-pressured, high-stakes operational settings (firefighting, aviation, emergency medicine, military command).

#### Recognition-Primed Decision (RPD) Model

Klein's Recognition-Primed Decision model, the central NDM framework, proposes that experienced decision-makers under time pressure typically do **not** conduct formal comparative evaluation of multiple options. Instead:

1. The decision-maker recognizes the situation as a familiar type based on pattern-matching to prior experience
2. Recognition automatically cues a plausible course of action associated with that situation type
3. The decision-maker mentally simulates the action to check for obvious problems, rather than exhaustively comparing it against alternative options
4. If the mental simulation reveals no significant flaw, the action is implemented; if a flaw is found, the decision-maker adjusts the action or considers the next most plausible option, rather than switching to formal multi-option comparison

RPD explains how experts routinely make effective time-critical decisions without the extensive option-generation and comparison that normative models presuppose, and reframes "expert intuition" as pattern-based recognition grounded in extensive domain experience rather than an unexplainable innate trait.

### Time Pressure and Stress Effects on Decision Quality

**Example**

Decision-making under acute time pressure and stress exhibits several well-documented, practically significant shifts:

- **Cue utilization narrowing** — under high stress, decision-makers tend to attend to a narrower range of available cues, potentially discarding relevant peripheral information (related to, but distinct from, the attentional narrowing effects covered under sustained attention)
- **Premature closure** — tendency to commit to the first plausible course of action (consistent with RPD's recognition-primed mechanism) without adequate verification, which functions adaptively under genuine time constraints but can produce error when the situation is actually atypical and superficially resembles a familiar pattern
- **Reduced option generation** — fewer alternative courses of action are considered as time pressure increases, narrowing the decision space precisely when a wider search might be warranted for genuinely novel situations

### Decision-Making in Automated and Human-Machine Systems

Automation reshapes the human decision-making task from generating and evaluating options to monitoring, verifying, and intervening on automation-generated recommendations or actions, introducing decision-making challenges distinct from fully manual contexts:

- **Automation bias** — a documented tendency for human decision-makers to over-rely on automated recommendations, accepting automation-generated suggestions with less independent verification than the same decision would receive if generated manually, effectively functioning as a variant of confirmation bias directed at the automated system's output rather than the operator's own hypothesis
- Automated decision-support systems that present a single recommended action (rather than multiple ranked options with supporting rationale) can inadvertently trigger premature closure by supplying an immediately available "recognized" answer, short-circuiting the human's own RPD-style mental simulation/verification step
- Effective human-automation decision-support design generally aims to support rather than replace the RPD-style verification step — presenting automation confidence levels, underlying rationale, or alternative options rather than a bare recommendation — reducing the risk of both automation bias and premature closure

### Diagram: Recognition-Primed Decision Model

```mermaid
flowchart TD
    A[Situation Encountered] --> B[Pattern Match to Prior Experience]
    B --> C{Situation Recognized as Familiar Type?}
    C -- Yes --> D[Recognize Plausible Course of Action]
    D --> E[Mental Simulation of Action]
    E --> F{Simulation Reveals Problem?}
    F -- No --> G[Implement Action]
    F -- Yes --> H[Modify Action or Consider Next Option]
    H --> E
    C -- No, Novel Situation --> I[Broader Option Generation and Comparison]
    I --> E
```

### Related Topics

- Sensation, perception, and attention
- Memory systems and mental models
- Situation awareness in complex systems
- Automation trust, reliance, and complacency
- Human error classification and taxonomy
- Stress, workload, and performance under time pressure