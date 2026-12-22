## Fraud Triangle


### Definition and Origins

The **Fraud Triangle** is a behavioral model that explains why trusted people commit fraud. It identifies three conditions that tend to be present together when an insider violates a position of trust:

1. **Pressure** (also called incentive or motive): a perceived need that drives the person toward the act.
2. **Opportunity**: a perceived ability to commit the act, and usually to conceal it, with a low risk of being caught.
3. **Rationalization** (also called attitude): a way of justifying the act so that the person can preserve a self-image as an honest individual.

The model comes from the work of sociologist **Donald R. Cressey**, a student of Edwin Sutherland, who coined the term "white-collar crime." Cressey interviewed roughly 200 incarcerated individuals convicted of financial trust violations, mostly embezzlers. He published his findings in *Other People's Money: A Study in the Social Psychology of Embezzlement* (1953). He proposed that trusted persons become trust violators when three things hold:

- They perceive a financial problem they cannot share with others.
- They see a way to resolve it secretly by violating their position of trust.
- They can rationalize the violation so it fits their self-concept.

Cressey also noted that the person needs general information that the violation is possible and the technical skill to carry it out.

The *triangle graphic* is not Cressey's. It was popularized later through fraud examination literature and professional auditing standards. Its enduring value is that it gives practitioners a compact, memorable structure for assessing fraud risk and interviewing suspects.

**Key Points**

- The triangle explains *why* fraud happens. A scheme taxonomy explains *what* the perpetrator did.
- The original research concerned financial trust violators, so applying the model to corporate financial statement fraud is an extension rather than a direct finding.
- The model is *perceptual*: what matters is what the individual believes about their pressure, their opportunity, and their justification, not what an observer would conclude.

### Visual Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 460" width="100%" role="img" aria-label="Fraud Triangle">
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">The Fraud Triangle (svg_diagram)</text>
<polygon points="360,80 110,390 610,390" fill="none" stroke="currentColor" stroke-width="2" />
<text x="360" y="66" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">OPPORTUNITY</text>
<text x="430" y="112" font-size="11" fill="currentColor">Perceived ability to commit</text>
<text x="430" y="128" font-size="11" fill="currentColor">and conceal the act</text>
<text x="430" y="144" font-size="11" fill="currentColor">(weak controls, trusted role)</text>
<text x="110" y="416" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">PRESSURE</text>
<text x="110" y="434" text-anchor="middle" font-size="11" fill="currentColor">Incentive or motive:</text>
<text x="110" y="450" text-anchor="middle" font-size="11" fill="currentColor">financial need, vice, targets</text>
<text x="610" y="416" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">RATIONALIZATION</text>
<text x="610" y="434" text-anchor="middle" font-size="11" fill="currentColor">Attitude: self-justification</text>
<text x="610" y="450" text-anchor="middle" font-size="11" fill="currentColor">(borrowing, owed, no harm)</text>
<text x="360" y="290" text-anchor="middle" font-size="12" fill="currentColor">All three conditions present</text>
<text x="360" y="308" text-anchor="middle" font-size="12" fill="currentColor">= elevated fraud risk</text>
</svg>

### Component 1: Pressure

Pressure is the motive that makes the person consider violating trust. Cressey emphasized the **non-shareable** nature of the problem: the person believes that revealing it would cost them status, reputation, or relationships, so they handle it secretly.

#### Categories of Pressure

| Category | Examples |
| --- | --- |
| Financial | Heavy debt, living beyond means, medical bills, investment losses, expected inheritance that failed to arrive |
| Vice | Gambling, substance dependence, extramarital affairs, lifestyle habits |
| Work-related | Fear of losing a job, feeling underpaid or overlooked, resentment toward management, impossible performance targets |
| Organizational or management | Earnings targets, bonus thresholds, debt covenants, analyst expectations, need to maintain a stock price |
| Other | Challenge ("beat the system"), ego, coercion by a third party |

#### Cressey's Six Types of Non-Shareable Problems

Cressey grouped the problems his subjects described into six broad categories.

| Type | Description |
| --- | --- |
| Violation of ad hoc obligations | Breach of a personal or ethical obligation that cannot be disclosed |
| Problems resulting from personal failure | Financial trouble the person blames on their own poor decisions |
| Business reversals | Losses beyond the person's control, such as market shifts |
| Physical isolation | Being cut off from the people who might otherwise help |
| Status gaining | Desire to keep up with or surpass peers |
| Employer-employee relations | Resentment over pay, promotion, or perceived unfairness |

**Key Points**

- Pressure is often invisible to the organization, so behavioral observation and a speak-up culture matter.
- Pressure can be *real* or *perceived*. A well-paid executive can feel extreme pressure if their self-image depends on hitting a target.

### Component 2: Opportunity

Opportunity is the perceived chance to commit the act with low risk of detection. Cressey said that the person needs both **general information** (that the position of trust allows violation) and **technical skill** (the ability to carry it out). Of the three components, opportunity is typically the one the organization can influence most directly.

#### Sources of Opportunity

- **Position of trust:** control over cash, inventory, vendor selection, or financial reporting.
- **Weak internal controls:** inadequate segregation of duties, no independent reconciliation, unrestricted system access.
- **Management override:** senior people can bypass controls that bind others.
- **Complexity and opacity:** complicated transactions, related-party dealings, decentralized or remote operations.
- **Ineffective oversight:** passive boards or audit committees, infrequent audits, lack of surprise reviews.
- **Information asymmetry:** the perpetrator knows more about the process than anyone who would check it.

#### Perceived Detection Probability

A key refinement is that opportunity depends on the *perceived chance of getting caught*, not only on whether controls exist. A visible control that employees believe is monitored can reduce opportunity even if it is imperfect, and an invisible control may not deter at all.

A simple expected-value model illustrates this (a rational-actor idealization; real fraudsters frequently misjudge their odds, and behavior varies):

$$EV = (1 - p)B - pC$$

where $p$ is the perceived probability of detection, $B$ is the benefit of the fraud, and $C$ is the cost if caught. The break-even detection probability is:

$$p^{*} = \frac{B}{B + C}$$

**Example:** A cashier perceives a benefit $B = 200{,}000$ and a cost if caught $C = 1{,}000{,}000$ (including lost career, restitution, and sentence).

| Perceived Detection Probability $p$ | Expected Value (USD) |
| --- | --- |
| 0.10 | $0.90 \times 200{,}000 - 0.10 \times 1{,}000{,}000 = 80{,}000$ |
| 0.20 | $0.80 \times 200{,}000 - 0.20 \times 1{,}000{,}000 = -40{,}000$ |
| 0.30 | $0.70 \times 200{,}000 - 0.30 \times 1{,}000{,}000 = -160{,}000$ |

The break-even is $p^{*} = 200{,}000 / 1{,}200{,}000 \approx 0.167$. At low perceived detection the act appears attractive, and above roughly a 17% perceived detection chance it does not, in this model. This is why surprise audits, analytics, and visible monitoring have a deterrence value beyond their detective value.

**Evidence from case data.** Longer tenure is associated with costlier frauds, but a majority of occupational fraud is committed by people who have worked at the organization for fewer than five years. This suggests that opportunity does not require long service, only access and weak oversight. [accountingtoday](https://www.accountingtoday.com/news/organizations-lose-5-to-fraud-each-year)

### Component 3: Rationalization

Rationalization is the mental process that lets the person reconcile their act with their self-image. Cressey emphasized that it comes *before* the act. The person needs to think of themselves as honest even while planning to violate trust.

#### Common Rationalizations

| Rationalization | Typical Fraud Context |
| --- | --- |
| "I'm only borrowing it and will pay it back." | Embezzlement, skimming, lapping |
| "They owe me for how I've been treated." | Payroll, expense, and inventory theft |
| "The company can afford it; nobody gets hurt." | Cash and inventory theft |
| "Everyone does it." | Padded expense reports, kickbacks |
| "It's for the good of the company or the team." | Financial statement manipulation, bribery |
| "It's temporary and I'll fix it next quarter." | Revenue timing, reserve manipulation |
| "I deserve it for all my hard work." | Executive self-dealing |

#### Relationship to Neutralization Theory

Sykes and Matza (1957) described five **techniques of neutralization** that offenders use to excuse deviant acts: denial of responsibility, denial of injury, denial of the victim, condemnation of the condemners, and appeal to higher loyalties. These map closely to fraud rationalizations ("nobody gets hurt," "the company is unfair," "I did it for my family").

**Key Points**

- Rationalization is the hardest component to observe and measure. It is usually inferred from conduct, statements, or the organizational culture.
- Repeated offenses generally become easier to rationalize, and many frauds escalate over time.
- A strong ethical culture raises the psychological cost of rationalizing.

### Interaction of the Three Components

In the original formulation, the three conditions are treated as jointly present in the violations Cressey studied. A practical way to express the intuition is a **multiplicative heuristic** in which each component is scored between 0 and 1:

$$FR = P \times O \times R$$

where $P$ is pressure, $O$ is opportunity, and $R$ is rationalization. If any component is zero, risk is zero, which captures the idea that all three are needed. A scale-preserving variant is the geometric mean:

$$FR_{g} = (P \cdot O \cdot R)^{1/3}$$

**[Inference]** This is an illustrative scoring convention, not an empirically validated formula. Scores depend on subjective judgment.

**Example:** For a particular employee, an assessor scores $P = 0.7$, $O = 0.8$, $R = 0.5$.

$$FR = 0.7 \times 0.8 \times 0.5 = 0.28 \qquad FR_{g} = 0.28^{1/3} \approx 0.654$$

The simple product yields 0.28, and the geometric mean yields about 0.65. The latter is easier to compare against a 0–1 scale.

### Fraud Lifecycle View

```mermaid
flowchart TD
    A["Pressure emerges: non-shareable need or incentive"] --> B["Person perceives an opportunity to resolve it secretly"]
    B --> C["Person rationalizes the act"]
    C --> D["First act: often small"]
    D --> E{"Detected?"}
    E -- "No" --> F["Rationalization strengthens, act repeats or escalates"]
    F --> G["Concealment: altered records, forged documents"]
    G --> E
    E -- "Yes" --> H["Investigation, loss recovery, discipline, prosecution"]
```

### Mapping the Triangle to Occupational Fraud

Occupational fraud is commonly classified into three branches: **corruption** (misuse of influence in a business transaction), **asset misappropriation** (theft or misuse of organizational assets), and **financial statement fraud** (intentional misreporting of financial results). The triangle applies to all three, though the typical pressure and rationalization differ.

| Branch | Typical Pressure | Typical Opportunity | Typical Rationalization |
| --- | --- | --- | --- |
| Asset misappropriation | Personal debt, addiction, family hardship | Sole control of cash or inventory, no independent reconciliation | "Borrowing," "they owe me," "nobody notices" |
| Corruption | Greed, desire to maintain lifestyle, resentment about pay | Discretion over vendor selection, bids, or contracts | "Everyone gets a cut," "it's just business" |
| Financial statement fraud | Earnings targets, bonus thresholds, covenants, market expectations | Management override, weak board oversight, complex transactions | "Temporary," "for shareholders and employees," "everyone manages earnings" |

#### Formal Auditing Standards

Professional auditing standards (for example, the PCAOB's AS 2401, the AICPA's AU-C 240, and the International Standard on Auditing 240) require auditors to consider fraud risk factors in categories aligned with the triangle: **incentives or pressures**, **opportunities**, and **attitudes or rationalizations**. Typical examples include:

| Category | Example Risk Factors |
| --- | --- |
| Incentives/pressures | Threats to financial stability, excessive pressure to meet third-party expectations, executive pay tied to aggressive targets |
| Opportunities | Significant related-party transactions, dominant management, complex structures, ineffective monitoring, high accounting staff turnover |
| Attitudes/rationalizations | Ineffective communication of ethics, history of violations, excessive interest in stock price, aggressive accounting estimates, strained auditor relations |

Standards also call for team brainstorming sessions on how fraud might occur, in which the triangle is a standard discussion framework.

### Worked Examples

**Example 1: Small-business bookkeeper (hypothetical).**

A bookkeeper at a small firm is the sole check signer and reconciles the bank statement herself.

- **Pressure:** Her spouse's medical debts are mounting and she feels unable to ask her employer for help (non-shareable).
- **Opportunity:** No second signature, no independent review, and the owner never reads the bank statements.
- **Rationalization:** "I'm only borrowing this and I'll repay it when things improve."

She writes checks to herself disguised as vendor payments, averaging $1,800 per month:

$$\text{Loss} = 1{,}800 \times 60 = 108{,}000$$

Over five years, the loss is $108,000. After the owner introduces dual signatures and reviews bank statements monthly, the perceived detection probability rises sharply, and the act is far less attractive under the expected-value model.

**Example 2: Earnings-target pressure (hypothetical).**

A company's bonus plan pays executives only if earnings per share (EPS) reach $2.00. Forecast EPS at quarter end is $1.92 on 50,000,000 shares. The net income shortfall is:

$$\text{Shortfall} = (2.00 - 1.92) \times 50{,}000{,}000 = 4{,}000{,}000$$

At a 25% tax rate, the pre-tax adjustment needed is:

$$\frac{4{,}000{,}000}{1 - 0.25} \approx 5{,}333{,}333$$

The CFO, who has override access to journal entries, perceives a way to close the gap with accounting adjustments (opportunity). The rationalization is "this is only a timing difference that reverses next quarter." The three triangle conditions line up, and the pressure number (about $5.3 million of pre-tax adjustments) is a measurable gauge of its size.

### Assessment Framework

An examiner or risk assessor can use structured questions to evaluate each component for a person, department, or process.

| Component | Diagnostic Questions |
| --- | --- |
| Pressure | Are there known financial difficulties? Are targets realistic? Is compensation heavily tied to short-term metrics? Is there a fear of job loss? |
| Opportunity | Who controls the process end to end? Is there independent review? Are access rights appropriate? Can management override controls? |
| Rationalization | Does the culture tolerate shortcuts? Are ethical lapses punished consistently? Is there a history of grievances? Do people feel treated unfairly? |

An illustrative scoring script follows. It is a heuristic aid only, and results will depend entirely on the quality of the inputs.

```python
from dataclasses import dataclass

@dataclass
class TriangleAssessment:
    pressure: float         # 0.0 - 1.0
    opportunity: float      # 0.0 - 1.0
    rationalization: float  # 0.0 - 1.0

    def product(self) -> float:
        return self.pressure * self.opportunity * self.rationalization

    def geometric_mean(self) -> float:
        return self.product() ** (1 / 3)

a = TriangleAssessment(pressure=0.7, opportunity=0.8, rationalization=0.5)
print(f"Product: {a.product():.2f}")
print(f"Geometric mean: {a.geometric_mean():.3f}")
```

**Output:**



```
Product: 0.28
Geometric mean: 0.654
```

#### Behavioral Red Flags

Pressure and rationalization are often visible indirectly through behavior. The ACFE's 2026 study found that about 84% of perpetrators exhibited at least one behavioral red flag. Widely observed flags include: [globenewswire](https://www.globenewswire.com/news-release/2026/05/12/3293057/0/en/Report-84-of-fraudsters-show-at-least-one-behavioral-red-flag.html)

- Living beyond apparent means
- Visible financial difficulties
- Unusually close association with vendors or customers
- Reluctance to share duties or take vacation
- Excessive control issues, irritability, or defensiveness
- Complaints about inadequate pay or unfair treatment
- Addiction problems or family turmoil

These are indicators, not proof. Many people with these traits are honest, so they should prompt inquiry and control review rather than accusations.

### Controls Aligned to the Triangle

```mermaid
flowchart LR
    FT["Fraud Triangle"] --> P["Pressure"]
    FT --> O["Opportunity"]
    FT --> R["Rationalization"]
    P --> P1["Realistic targets and balanced incentives"]
    P --> P2["Employee assistance and open-door channels"]
    P --> P3["Fair pay and treatment practices"]
    O --> O1["Segregation of duties and access controls"]
    O --> O2["Independent reconciliation and review"]
    O --> O3["Surprise audits, mandatory vacation, analytics"]
    O --> O4["Visible monitoring to raise perceived detection"]
    R --> R1["Code of conduct and ethics training"]
    R --> R2["Tone at the top and consistent discipline"]
    R --> R3["Anonymous hotline and anti-retaliation protection"]
```

| Component | Primary Control Levers | Notes |
| --- | --- | --- |
| Pressure | Target setting, compensation design, employee support programs | Hard to eliminate. Reduce unrealistic organizational pressure. |
| Opportunity | Internal controls, monitoring, analytics, audit | The most controllable component. Raise both actual and perceived detection. |
| Rationalization | Culture, ethics training, leadership example, enforcement consistency | Deterrence depends on visible, consistent consequences. |

Reporting channels connect directly to the triangle. In the ACFE's 2026 data, tips were the most common detection method, accounting for 43% of cases. A culture in which employees feel safe reporting both reduces opportunity (through detection) and raises the cost of rationalization (peers will not accept it). [portebrown](https://blog.portebrown.com/new-report-sheds-light-on-recent-fraud-trends)

### Related and Extended Models

| Model | Contributors | Extension to the Triangle |
| --- | --- | --- |
| Fraud Scale | Albrecht, Howe, and Romney (1984) | Replaces rationalization with personal integrity, weighing it against situational pressure and perceived opportunity |
| Fraud Diamond | Wolfe and Hermanson (2004) | Adds **capability**: the personality traits and skills (position, intelligence, confidence, ability to manage stress) needed to carry out and conceal the fraud |
| MICE | Counterintelligence practice | Motivations framed as Money, Ideology, Coercion, and Ego |
| Fraud Pentagon | Crowe (2011) | Adds **competence** and **arrogance** to the original three |
| Fraud Hexagon | Vousinas (2019) | Adds **collusion** and refines other elements (stimulus, capability, opportunity, rationalization, ego) |

**[Unverified]** Publication years and attributions for the extended models vary in the literature and should be confirmed against primary sources before formal citation.

### Limitations and Criticisms

- **Sample and selection bias:** Cressey's subjects were convicted inmates, which excludes undetected offenders and anyone who was not prosecuted. Their accounts were also retrospective and potentially self-serving.
- **Analytic induction:** Cressey refined his hypothesis by excluding cases that did not fit, which critics argue makes it difficult to falsify.
- **Scope:** The original research concerned financial trust violators. Extending it to financial statement fraud, corruption, or cyber-enabled fraud is an inference rather than a direct empirical result.
- **Subjectivity:** "Non-shareable," "perceived opportunity," and "rationalization" are internal states that are hard to measure objectively.
- **Omitted factors:** The model gives limited weight to personality traits such as narcissism or psychopathy, to group dynamics and collusion, and to purely opportunistic or greed-driven fraud where no pressure is evident.
- **Hindsight bias:** Once a fraud is discovered, it is easy to find all three elements retrospectively.
- **Empirical studies:** Subsequent research, including interview studies of convicted fraudsters by Dellaportas (2013), Murphy and Dacin (2011) on psychological pathways, and the review by Free (2015), has both supported and challenged aspects of the model. **[Unverified]** Confirm bibliographic details before citing.

Despite these limitations, the triangle remains the most widely used conceptual framework in fraud examination and audit practice because it is simple, memorable, and translates directly into controls and interview questions.

**Conclusion**

The Fraud Triangle explains occupational fraud as the convergence of pressure, perceived opportunity, and rationalization. Its practical strength is that it turns an abstract question ("why do trusted people steal?") into three concrete areas for assessment and action. Organizations cannot eliminate pressure or fully control rationalization, but they can make opportunity harder to find and detection more visible. Practitioners should use the triangle as a structured lens, not as a predictive formula, and should pair it with behavioral observation, data analytics, and a strong reporting culture.

**Related Topics**

- Fraud Scale and Fraud Diamond models
- Fraud Pentagon and Fraud Hexagon extensions
- Neutralization theory and moral disengagement
- Behavioral red flags and fraudster profiling
- Management override of controls
- Fraud risk assessment and brainstorming sessions
- Differential association and white-collar crime theory
- Interviewing techniques and motive assessment in fraud examination