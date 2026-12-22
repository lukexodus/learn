## Fraud Diamond, Fraud Scale, and MICE Model


### Purpose and Scope

Fraud theory seeks to explain why otherwise ordinary people commit occupational and financial-statement fraud, and which observable conditions precede it. This reference covers three behavioral frameworks used in forensic accounting and fraud examination:

- **Fraud Diamond** (Wolfe and Hermanson, 2004): extends the classic Fraud Triangle with a fourth element, *capability*.
- **Fraud Scale** (Albrecht, Howe, and Romney, 1984): replaces rationalization with a measurable, balance-style construct, *personal integrity*, weighed against pressures and opportunities.
- **MICE Model** (Money, Ideology, Coercion, Ego): a motive taxonomy borrowed from intelligence tradecraft and adopted in fraud examination to classify *why* a person is motivated.

These models are explanatory and heuristic. They guide risk assessment, interviewing, and audit planning, but they are not validated predictive tests of individual behavior.

### Foundation: The Fraud Triangle (Refresher)

The **Fraud Triangle**, derived from Donald Cressey's 1953 study of embezzlers (the "trust violators"), holds that fraud occurs when three conditions converge:

| Element | Definition | Typical Examples |
| --- | --- | --- |
| **Pressure (Motive/Incentive)** | A perceived, often "non-shareable" need | Debt, performance targets, covenant breaches, addiction |
| **Opportunity** | Perceived ability to commit and conceal without detection | Weak controls, management override, poor oversight |
| **Rationalization** | A moral justification that preserves self-image | "I'm only borrowing it," "the company owes me" |

Auditing standards on fraud risk (for example, ISA 240, AU-C 240, and PCAOB AS 2401) organize fraud risk factors around this triad. The three frameworks below refine it, quantify it, or reclassify its motive dimension.

### The Fraud Diamond

#### Origin and Core Idea

David Wolfe and Dana Hermanson proposed the Fraud Diamond in "The Fraud Diamond: Considering the Four Elements of Fraud" (*The CPA Journal*, 2004). Their argument is that the triangle is incomplete. Many people face pressure, see an opportunity, and can rationalize, yet do not commit fraud because they lack the *capability* to carry it out. The authors use a door metaphor:

- **Opportunity** opens the door to fraud.
- **Incentive and rationalization** draw the person toward the door.
- **Capability** is what lets the person recognize the open door and walk through it, then repeat the act and conceal it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" role="img" aria-label="Fraud Diamond (svg_diagram)">
<title>Fraud Diamond (svg_diagram)</title>
<rect x="0" y="0" width="780" height="440" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Fraud Diamond (svg_diagram)</text>
<polygon points="380,80 620,230 380,380 140,230" fill="#eaf2fb" stroke="#1f4e79" stroke-width="3" />
<line x1="380" y1="80" x2="380" y2="380" stroke="#1f4e79" stroke-width="1.5" stroke-dasharray="6,5" />
<line x1="140" y1="230" x2="620" y2="230" stroke="#1f4e79" stroke-width="1.5" stroke-dasharray="6,5" />
<circle cx="380" cy="80" r="9" fill="#1f4e79" />
<circle cx="620" cy="230" r="9" fill="#1f4e79" />
<circle cx="380" cy="380" r="9" fill="#c0392b" />
<circle cx="140" cy="230" r="9" fill="#1f4e79" />
<text x="380" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Incentive / Pressure</text>
<text x="630" y="226" text-anchor="start" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Rationalization</text>
<text x="130" y="226" text-anchor="end" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Opportunity</text>
<text x="380" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#c0392b">Capability (added element)</text>
<text x="380" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333">Capability converts the other three</text>
<text x="380" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333">elements into an executed,</text>
<text x="380" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333">concealed, and repeated fraud</text>
<text x="380" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Position · Intelligence · Ego · Coercion · Deceit · Stress tolerance</text>
</svg>

#### The Four Elements

1. **Incentive/Pressure.** The motive to commit fraud: financial, performance-based, or emotional.
2. **Opportunity.** A weakness in controls, oversight, or structure that lets the act occur and stay hidden.
3. **Rationalization.** The internal justification that reconciles the act with the person's self-concept.
4. **Capability.** The personal traits and skills that make the fraud *feasible* for this individual.

#### The Six Capability Traits

Wolfe and Hermanson identify observable traits that distinguish people who *can* commit large or sustained fraud:

| Trait | Description | Forensic Relevance |
| --- | --- | --- |
| **Position/Function** | Authoritative role (CEO, CFO, controller, department head) | Provides access, override authority, and influence over others |
| **Intelligence/Creativity** | Understands accounting systems, internal controls, and their gaps | Designs schemes that exploit control design rather than controls' absence |
| **Ego/Confidence** | Strong belief that detection is unlikely, or that escape from consequences is easy | Persistence and escalation of schemes |
| **Coercion** | Ability to compel or persuade others to participate or stay silent | Enables collusion that defeats segregation of duties |
| **Deceit** | Lies effectively and consistently, maintaining a coherent false narrative | Withstands auditor, board, and investor questioning |
| **Stress Tolerance** | Manages the anxiety of committing and concealing fraud over time | Allows long-running or escalating schemes |

#### Why Capability Matters: Illustrative Logic

The Diamond implies that fraud risk is gated by capability, so the same environment is more dangerous when occupied by a capable individual. A heuristic representation, which is an illustrative model and not an empirically calibrated formula [Inference], is:

$$R_{\text{diamond}} = C \cdot \sqrt[3]{P \cdot O \cdot Z}$$

where $P$ is pressure, $O$ is opportunity, $Z$ is rationalization, and $C$ is capability, each scored on a normalized scale from 0 to 1. If any of the three triangle elements is near zero, risk collapses. Capability scales the result, so a junior clerk with high $P$, $O$, and $Z$ but low $C$ is less able to produce a material, long-lived scheme than a powerful executive with the same scores.

#### Diamond-Based Red Flags

- A dominant executive who overrides or bypasses controls and discourages questions.
- A CFO with deep systems knowledge who has long resisted rotation, vacations, or system changes.
- A manager who personally controls journal entries, reconciliations, and vendor master data.
- Subordinates who defer unusually to a leader, or a pattern of staff turnover after challenging that leader.
- Consistent, polished explanations for variances that do not hold up when tested against source documents.

#### Example: Capability Distinguishes Two Employees

**Example**

Two employees at a regional distributor face identical pressure (high personal debt), identical opportunity (weak approval controls on vendor payments), and identical rationalization ("underpaid for years").

- **Employee A** is a junior accounts-payable clerk with limited system access and no authority to change vendor records. Even with motive and justification, A has no technical path to create a fictitious vendor and approve payments.
- **Employee B** is the assistant controller. B has authority over vendor master maintenance, understands approval workflows, can instruct junior staff to process "urgent" payments, and is confident that routine review is superficial.

Both have the same triangle scores, but only Employee B can execute the scheme. This is the Diamond's central contribution.

**Output**

| Employee | $P$ | $O$ | $Z$ | $C$ | Heuristic $R_{\text{diamond}}$ |
| --- | --- | --- | --- | --- | --- |
| A (clerk) | 0.8 | 0.7 | 0.8 | 0.2 | $0.2 \times \sqrt[3]{0.448} \approx 0.15$ |
| B (assistant controller) | 0.8 | 0.7 | 0.8 | 0.9 | $0.9 \times \sqrt[3]{0.448} \approx 0.69$ |

(Scores are illustrative.)

### The Fraud Scale

#### Origin and Core Idea

W. Steve Albrecht, Keith Howe, and Marshall Romney introduced the Fraud Scale in *Deterring Fraud: The Internal Auditor's Perspective* (Institute of Internal Auditors Research Foundation, 1984). The work drew on empirical data from internal auditors' fraud cases, commonly cited as 212 cases. The authors identified red-flag variables and grouped them into three components. In place of rationalization, the Scale uses **personal integrity**, a trait that can be assessed through observable behavior and history.

The three components are:

1. **Situational Pressures**: financial or performance stresses on the person or organization.
2. **Opportunities to Commit Fraud**: control gaps, weak oversight, and access.
3. **Personal Integrity**: the individual's ethical character, shown by decision-making history and behavior.

#### The Balance Logic

The Scale works as a balance. When pressures and opportunities are high and integrity is low, the scale tips toward fraud. When integrity is high, it can offset significant pressure and opportunity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" width="600" height="340" role="img" aria-label="Fraud Scale (svg_diagram)">
<title>Fraud Scale (svg_diagram)</title>
<rect x="0" y="0" width="600" height="340" fill="#ffffff" />
<text x="300" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Fraud Scale (svg_diagram)</text>
<line x1="300" y1="140" x2="300" y2="300" stroke="#444444" stroke-width="6" />
<rect x="245" y="300" width="110" height="14" fill="#444444" />
<line x1="110" y1="170" x2="490" y2="110" stroke="#1f4e79" stroke-width="8" stroke-linecap="round" />
<circle cx="300" cy="140" r="8" fill="#c0392b" />
<line x1="110" y1="170" x2="50" y2="250" stroke="#777777" stroke-width="2" />
<line x1="110" y1="170" x2="170" y2="250" stroke="#777777" stroke-width="2" />
<rect x="20" y="250" width="180" height="60" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="110" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Situational Pressures</text>
<text x="110" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">+ Opportunities</text>
<line x1="490" y1="110" x2="430" y2="190" stroke="#777777" stroke-width="2" />
<line x1="490" y1="110" x2="550" y2="190" stroke="#777777" stroke-width="2" />
<rect x="400" y="190" width="180" height="50" rx="6" fill="#eaf6ec" stroke="#2e7d32" stroke-width="2" />
<text x="490" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Personal Integrity</text>
<text x="490" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">(low integrity = light pan)</text>
<text x="300" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">Tips toward fraud when pressure and opportunity outweigh integrity</text>
</svg>

#### Component Detail and Red-Flag Categories

**Situational Pressures**

- Personal: heavy debt, living beyond means, medical or family financial emergencies, gambling, substance dependence, inadequate income, unexpected financial losses.
- Organizational: pressure to meet earnings targets, covenant compliance, analyst expectations, bonus thresholds, or to conceal poor performance.

**Opportunities**

- Weak internal control environment, inadequate segregation of duties, and absent or ineffective review.
- Complex or opaque transactions, related-party dealings, and unusual structures.
- Lack of independent oversight (passive audit committee, dominant management).
- Lax asset custody, poor documentation, and failure to enforce policy.

**Personal Integrity**

Integrity is the component most difficult to observe, so examiners use behavioral proxies:

- History of dishonesty, legal or regulatory problems, or misrepresentation on a résumé.
- Disregard for rules or a pattern of "bending" policy.
- Reputation for blaming others or evading accountability.
- Inconsistency between stated values and actions.

Evidence for integrity should be gathered through lawful background screening, reference checks, and consistent observation. It should not be inferred from stereotypes or protected characteristics.

#### Mathematical Representation

A common way to formalize the Scale is a monotonic scoring function. This is illustrative and not empirically calibrated [Inference]:

$$L = \sigma\left(\beta_0 + \beta_1 S + \beta_2 O - \beta_3 I\right), \qquad \sigma(x) = \frac{1}{1 + e^{-x}}$$

where $S$ is the situational pressure score, $O$ is the opportunity score, $I$ is the personal integrity score, and $L$ is the modeled likelihood on a 0 to 1 scale. The negative sign on $I$ captures the Scale's offsetting effect: higher integrity lowers modeled likelihood.

#### Example: Scoring a Fraud Scale Assessment

**Example**

A forensic accountant evaluates a purchasing manager during a fraud risk assessment, scoring each component from 1 (low) to 5 (high):

- Situational pressure: 4 (undisclosed personal financial strain, aggressive cost-savings target).
- Opportunity: 5 (sole approval authority over a vendor category, no rotation, infrequent review).
- Personal integrity: 2 (documented history of policy circumvention).

Using the illustrative weights $\beta_0 = -4$, $\beta_1 = 0.5$, $\beta_2 = 0.5$, $\beta_3 = 0.6$:

$$x = -4 + 0.5(4) + 0.5(5) - 0.6(2) = -4 + 2 + 2.5 - 1.2 = -0.7$$



$$L = \sigma(-0.7) = \frac{1}{1 + e^{0.7}} \approx 0.33$$

**Output**

Modeled score: approximately 0.33. This does not mean a 33% probability that the manager is committing fraud. It is a *relative* ranking signal that places this role above lower-scoring roles when allocating limited testing effort. A reasonable response is targeted procedures: vendor master data review, duplicate and split-invoice testing, a vendor confirmation sample, and a rotation or dual-approval control.

### The MICE Model

#### Origin and Core Idea

**MICE** stands for **Money, Ideology, Coercion, and Ego**. It originated in counterintelligence and espionage analysis as a classification of why people betray an organization or country. Some sources substitute "Compromise" for "Coercion" or "Entitlement" for "Ego." It was later adopted in forensic accounting texts as a motive taxonomy for fraud and misconduct, notably in the Kranacher, Riley, and Wells forensic accounting textbook [Inference: exact attribution of the intelligence-community origin varies across sources].

MICE does not replace the Triangle, Diamond, or Scale. It sharpens the *pressure/motive* dimension by naming the psychological drivers behind it, which is useful for interviewing and for anticipating how an offender will behave.

#### The Four Motives

| Motive | Driver | Typical Fraud Behaviors | Behavioral Cues |
| --- | --- | --- | --- |
| **Money** | Financial gain, relief from debt, greed | Asset misappropriation, skimming, kickbacks, payroll and expense fraud | Lifestyle changes, financial stress, resistance to taking leave |
| **Ideology** | Belief that the act serves a cause, a principle, or a "greater good" | "Noble cause" manipulation, earnings management to protect jobs, leaks and sabotage | Strong moral narrative, minimal personal enrichment, self-image as protector |
| **Coercion** | External pressure or threat, or being compromised by others | Participation in management-directed misstatement, blackmail-driven theft | Reluctance, visible stress, inconsistent behavior, delegated "orders" |
| **Ego** | Need for status, recognition, power, or proof of superiority; sometimes *entitlement* | Financial-statement manipulation to preserve image, schemes motivated by a need to "win" | Dominance, intolerance of criticism, high self-regard, thrill in outsmarting controls |

#### Interaction with Other Frameworks

- **Money** most often maps to the Triangle's *financial pressure* and the Scale's *situational pressures*.
- **Ideology** is closely related to rationalization, because the cause itself supplies the moral justification.
- **Coercion** can arise from organizational culture or a dominant superior. It maps to the Diamond's coercion trait, and the same word appears in both models with slightly different meanings: in the Diamond it is the *offender's ability to coerce others*, while in MICE it is the *pressure applied to the offender*.
- **Ego** maps to the Diamond's ego/confidence trait and often drives escalation after an initial success.

#### Multiple Motives and Evolution Over Time

Motives are rarely pure and often change. A scheme may begin with **Money** (covering a shortfall), then shift to **Ego** (fear of exposure and reputation loss), and later to **Coercion** (pulling in subordinates). Examiners should avoid assigning a single motive and instead profile the *dominant* and *secondary* motives.

#### Example: Applying MICE During Interview Planning

**Example**

An examiner investigates suspected revenue inflation by a divisional president. Evidence shows no evident personal enrichment, but the president's compensation depends heavily on division performance and he has publicly championed the division as a turnaround success.

MICE analysis suggests:

- **Ego** (dominant): the public identity as a turnaround leader creates strong motivation to avoid admitting failure.
- **Money** (secondary): bonus tied to reported performance.
- **Ideology** (possible): belief that he is protecting division employees from layoffs.

**Output**

Interview strategy: open with non-accusatory questions about division performance and pressure from corporate; avoid framing that attacks his competence (which could harden an ego-driven response); and probe whether subordinates were instructed to adjust figures (testing for coercion exercised on others). The interviewer might use a face-saving approach that lets the subject explain the pressure behind the decisions.

### Comparative Analysis

| Dimension | Fraud Triangle | Fraud Diamond | Fraud Scale | MICE Model |
| --- | --- | --- | --- | --- |
| **Origin** | Cressey (1953) | Wolfe & Hermanson (2004) | Albrecht, Howe & Romney (1984) | Intelligence tradecraft; adopted in forensic accounting texts |
| **Core Elements** | Pressure, Opportunity, Rationalization | Incentive, Opportunity, Rationalization, Capability | Pressures, Opportunities, Personal Integrity | Money, Ideology, Coercion, Ego |
| **Primary Question** | Why does fraud occur? | Who is *able* to commit it? | How strong are the forces for and against it? | Why is this person motivated? |
| **Main Contribution** | Conceptual baseline | Adds capability | Introduces integrity and a balance concept | Names specific motives |
| **Best Used For** | Risk-factor classification | Assessing high-authority individuals and override risk | Red-flag scoring and screening | Interviewing and offender profiling |
| **Weakness** | Rationalization is hard to observe | Capability traits are partly subjective | Integrity is hard to measure | Not a complete theory of opportunity or control failure |

**Key Points**

- The Diamond and the Scale both modify the Triangle: the Diamond *adds* an element (capability), while the Scale *swaps* one (rationalization for integrity) and adopts a balance logic.
- MICE is a motive taxonomy, not a standalone causal theory. It complements the others.
- All three treat fraud as a *convergence* phenomenon: conditions must align, and removing or weakening one can prevent or interrupt the fraud.
- Best practice is to use them together: the Triangle or Scale to frame the environment, the Diamond to assess individuals with authority, and MICE to understand the person.

### Integrated Application Workflow

```mermaid
flowchart TD
    A[Engagement Start: Fraud Risk Assessment or Investigation] --> B[Map Environment: Pressure and Opportunity Factors]
    B --> C{High-Authority Individual Involved?}
    C -- Yes --> D[Apply Diamond: Assess Capability Traits and Override Risk]
    C -- No --> E[Apply Scale: Score Pressure, Opportunity, Integrity]
    D --> F[Apply MICE: Identify Dominant and Secondary Motives]
    E --> F
    F --> G[Design Responses: Controls, Analytics, Interview Strategy]
    G --> H[Test: Journal Entries, Vendor and Payroll Data, Confirmations]
    H --> I{Indicators Confirmed?}
    I -- Yes --> J[Escalate: Investigation, Evidence Preservation, Legal Counsel]
    I -- No --> K[Document Conclusions and Monitor]
    J --> L[Remediate Controls and Culture]
    K --> L
```

### Practical Application Areas

#### 1. Fraud Risk Assessment (Planning)

- Use the **Scale** to build a structured red-flag inventory by business unit, role, or process.
- Use the **Diamond** to pay particular attention to roles with override authority (CEO, CFO, controller, treasury, procurement heads).
- Document how identified risk factors link to specific assertions and fraud schemes.

#### 2. Audit and Testing Responses

| Framework Signal | Representative Responsive Procedure |
| --- | --- |
| Strong capability and override authority | Journal-entry testing focused on unusual entries, late entries, round amounts, and entries by senior personnel |
| High opportunity (weak segregation) | Reperformance of reconciliations, surprise counts, expanded confirmations |
| High financial pressure | Analytical review of unusual revenue, expense, and reserve trends |
| Ego/dominance cues | Increased skepticism toward management representations and corroboration with independent evidence |
| Coercion indicators | Confidential channels for staff to report management directives; whistleblower program review |

#### 3. Interviewing

- The **MICE** profile shapes interview tone: sympathetic and face-saving approaches may suit Money or Coercion, while rapport built on respect for achievement may suit Ego.
- Always follow evidence-gathering protocols and legal counsel guidance. Behavioral profiling informs strategy but is not evidence of guilt.

#### 4. Preventive Controls and Culture

| Element | Preventive Control Example |
| --- | --- |
| Pressure | Realistic targets, employee assistance programs, balanced incentive design |
| Opportunity | Segregation of duties, dual approval, mandatory vacation, job rotation, access reviews |
| Rationalization / Integrity | Code of conduct, ethics training, tone at the top, consistent discipline |
| Capability | Board oversight of executives, independent audit committee, limits on unilateral authority, challenge culture |
| Coercion | Anonymous hotline, anti-retaliation policy, clear escalation channels |
| Ego | Succession and governance structures that prevent unchecked authority |

### Quantitative Scoring Sketch

The following Python sketch shows how an analyst might combine the three frameworks into a simple ranking tool. The weights are illustrative assumptions, not validated parameters [Inference], and results may vary with the scoring scale and organization.

```python
import math

def sigmoid(x: float) -> float:
    return 1.0 / (1.0 + math.exp(-x))

def scale_score(pressure, opportunity, integrity,
                b0=-4.0, b1=0.5, b2=0.5, b3=0.6):
    """Fraud Scale: inputs on a 1-5 scale; returns a relative score in (0, 1)."""
    return sigmoid(b0 + b1 * pressure + b2 * opportunity - b3 * integrity)

def diamond_score(p, o, z, c):
    """Fraud Diamond heuristic: inputs normalized 0-1; capability scales risk."""
    return c * (p * o * z) ** (1 / 3)

def mice_profile(money, ideology, coercion, ego):
    """Return dominant and secondary motives from 0-1 ratings."""
    ranked = sorted(
        {"Money": money, "Ideology": ideology,
         "Coercion": coercion, "Ego": ego}.items(),
        key=lambda kv: kv[1], reverse=True)
    return ranked[0][0], ranked[1][0]

# Example: purchasing manager
print(round(scale_score(4, 5, 2), 2))                 # 0.33
print(round(diamond_score(0.8, 0.7, 0.8, 0.9), 2))    # 0.69
print(mice_profile(0.7, 0.1, 0.2, 0.6))               # ('Money', 'Ego')
```

**Output**

```text
0.33
0.69
('Money', 'Ego')
```

These outputs are ranking aids for allocating examiner attention, not probabilities of guilt and not admissible evidence.

### Limitations and Critiques

- **Measurement difficulty.** Rationalization, integrity, and ego are internal states and are inferred rather than observed. Overreliance on subjective ratings risks bias.
- **Hindsight bias.** Models fit past frauds well but are weak at *ex ante* prediction, because many people with pressure, opportunity, and weak controls never commit fraud.
- **Sampling bias.** Foundational research drew on *detected* fraud, so undetected offenders and their traits are missing from the evidence.
- **Context-dependence.** Findings from US-based studies may not generalize across cultures, industries, or legal systems, and offender profiles differ for asset misappropriation versus financial-statement fraud.
- **Ethical risk.** Profiling individuals can cause unfair suspicion or discrimination. Assessments must rely on documented, job-relevant behaviors and comply with employment and privacy law.
- **Not a substitute for evidence.** None of these frameworks proves intent or a violation. Findings require corroborating documentary, testimonial, and forensic evidence.

### Review Questions

1. Why does the Fraud Diamond argue that capability is a necessary addition to the Fraud Triangle? Describe the door metaphor.
2. Name the six capability traits and give a forensic red flag for each.
3. How does the Fraud Scale treat personal integrity differently from the Triangle's rationalization?
4. Distinguish *coercion* in the Diamond from *coercion* in MICE.
5. For an executive with no apparent personal financial need who inflates revenue, which MICE motives are most plausible, and how should this shape interview strategy?

**Conclusion**

The Fraud Diamond, Fraud Scale, and MICE Model extend the Fraud Triangle in complementary directions. The Diamond asks who is *capable* of executing and concealing fraud, particularly senior personnel who can override controls. The Scale weighs pressure and opportunity against personal integrity. MICE names the human motives that drive misconduct. Together they give forensic accountants a structured vocabulary for risk assessment, audit design, interviewing, and control improvement. All three are explanatory heuristics that should guide skeptical inquiry, supported by evidence and never used as proof on their own.

**Related Topics**

- Fraud Triangle origins: Cressey's trust-violator research and "non-shareable problem" concept
- Fraud Pentagon and extended models (competence and arrogance elements)
- Hollinger–Clark research on employee deviance and the role of workplace climate
- Sutherland's differential association and white-collar crime theory
- A-B-C fraud analysis: bad apples, bad bushels, and bad crops
- Management override of controls and journal-entry testing
- Red-flag libraries by scheme type (asset misappropriation, corruption, financial statement fraud)
- Behavioral red flags and the ACFE *Report to the Nations* offender profiles
- Interview and interrogation methodology in fraud examinations
- Fraud risk assessment under ISA 240, AU-C 240, and PCAOB AS 2401
- Tone at the top, ethical culture, and whistleblower programs
- Data analytics for fraud detection (Benford's Law, duplicate and anomaly testing)