## Organizational Change Models (Kotter, ADKAR, McKinsey 7S)


Organizational change models are structured frameworks that explain how change succeeds or fails and what leaders should do at each stage. Digital maturity and sustainability programs (digitizing records, adopting cloud platforms, reducing paper and energy use, building digital skills) depend on people and structures changing, not only on technology. This reference covers three complementary models: **Kotter's 8-Step Process** (an organization-level change sequence), **ADKAR** (an individual-level change sequence), and **McKinsey 7S** (an organizational alignment diagnostic).

---

### 1. Why Change Models Matter for Digital Maturity and Sustainability

Technology deployment and technology adoption are different outcomes. A system can be installed on schedule and still go unused, be bypassed by shadow processes, or be abandoned after the project team leaves. Change models address that gap.

- **Digital maturity** is the organization's capability to use digital technology effectively and repeatedly. Raising it requires new behaviors, skills, governance, and culture.
- **Sustainability** has two meanings here. *Change sustainability* means the new way of working persists and does not regress. *Environmental and institutional sustainability* means digital initiatives such as paperless workflows or energy-efficient infrastructure become embedded in policy and routine.
- Widely repeated claims state that a majority (often cited as around 70%) of large transformation efforts fail to meet their goals. [Unverified] The figure is frequently quoted without a consistent primary source, but the qualitative lesson that people-side factors are a leading cause of shortfall is broadly accepted.

**Key Points**

- Kotter answers: *"What sequence of organizational actions creates and locks in change?"*
- ADKAR answers: *"Is each individual actually ready, willing, and able to change?"*
- McKinsey 7S answers: *"Are all the organizational elements aligned with the intended change?"*
- The three operate at different levels and are most powerful when combined.

---

### 2. Model Classification

| Dimension | Kotter's 8 Steps | ADKAR | McKinsey 7S |
| --- | --- | --- | --- |
| Originator | John P. Kotter (Harvard Business School) | Jeff Hiatt (Prosci) | Tom Peters, Robert Waterman, Julien Phillips, with Richard Pascale and Anthony Athos (McKinsey & Company) |
| Era | 1995 article, 1996 book *Leading Change*; updated in *Accelerate* (2014) | Early 2000s; book published 2006 | Late 1970s; popularized in the early 1980s |
| Primary level | Organization / program | Individual (aggregated to groups) | Organization (structural snapshot) |
| Nature | Prescriptive sequence | Prescriptive sequence plus diagnostic | Diagnostic and alignment framework |
| Core question | How do we lead change? | Why isn't this person changing? | What is misaligned? |
| Typical output | Change roadmap | Barrier-point analysis, targeted interventions | Current-vs-future alignment gap map |
| Strongest use | Large, cross-cutting transformations | Skill and behavior adoption | Pre-change design, post-change audit |

---

### 3. Kotter's 8-Step Process

#### 3.1 Overview

Kotter observed that transformation efforts typically stall at identifiable points, usually because leaders skip a step or declare victory too early. The 8 steps are grouped into three phases. The step names below follow the original 1996 formulation, with the later "Accelerate" naming in parentheses.

**Phase 1: Create the climate for change**

1. Establish a sense of urgency
2. Create a guiding coalition
3. Develop a vision and strategy

**Phase 2: Engage and enable the organization**

4. Communicate the change vision (Enlist a volunteer army)

5. Empower broad-based action (Enable action by removing barriers)

6. Generate short-term wins

**Phase 3: Implement and sustain the change**

7. Consolidate gains and produce more change (Sustain acceleration)

8. Anchor new approaches in the culture (Institute change)

```mermaid
flowchart TD
    subgraph P1["Phase 1: Create the Climate"]
        S1["1. Establish Urgency"] --> S2["2. Create Guiding Coalition"]
        S2 --> S3["3. Develop Vision and Strategy"]
    end
    subgraph P2["Phase 2: Engage and Enable"]
        S4["4. Communicate the Vision"] --> S5["5. Empower Broad-Based Action"]
        S5 --> S6["6. Generate Short-Term Wins"]
    end
    subgraph P3["Phase 3: Implement and Sustain"]
        S7["7. Consolidate Gains"] --> S8["8. Anchor in Culture"]
    end
    S3 --> S4
    S6 --> S7
    S7 -. "new initiatives" .-> S1
```

#### 3.2 Step-by-Step Detail

| Step | Purpose | Digital / sustainability example | Common failure mode |
| --- | --- | --- | --- |
| 1. Urgency | Convince people that the status quo is riskier than change | Show that paper-based approval chains delay citizen services by weeks; show storage, printing, and retrieval costs | Complacency; urgency based only on a mandate |
| 2. Guiding coalition | Assemble a cross-functional group with authority, credibility, expertise, and leadership | Include department heads, IT, records officers, and an informal opinion leader | Coalition is IT-only or lacks senior sponsorship |
| 3. Vision and strategy | Define a clear, communicable picture of the future and the path | "Every public record is searchable, secure, and retrievable within minutes" | Vision is a list of tools instead of outcomes |
| 4. Communicate | Repeatedly convey the vision through words and behavior | Town halls, demos, leaders using the new system themselves | Under-communication; leaders' actions contradict the message |
| 5. Empower action | Remove structural, skill, and policy barriers | Update records policy, grant access rights, provide training, retire redundant approval steps | Old policies and incentives still reward the old way |
| 6. Short-term wins | Create visible, unambiguous early successes | One department fully paperless within the first quarter, with measured time savings | Wins are not planned, measured, or publicized |
| 7. Consolidate | Use credibility from wins to tackle bigger changes | Extend to additional departments; integrate with other systems | Victory declared too early; momentum lost |
| 8. Anchor | Tie new behaviors to culture, norms, hiring, promotion, and succession | Include digital records practice in onboarding, performance criteria, and audit | New approach depends on a few champions who leave |

#### 3.3 Kotter's "Accelerate" Principles

Kotter's later work proposes running the 8 steps as continuous accelerators in a dual operating system rather than a one-off linear project. The five principles are:

1. Many change agents, not just a few
2. A "want to" rather than a "have to" motivation
3. Engagement of both heads (rational) and hearts (emotional)
4. More leadership from many levels, not just more management
5. Two systems operating together: a hierarchy for stability and a network for agility

#### 3.4 Strengths and Limitations

- **Strengths:** It is memorable, executive-friendly, strong on urgency, vision, and sustaining momentum, and easy to turn into a roadmap.
- **Limitations:** Critics note that the original sequence implies linearity, that it is top-down by emphasis, and that it offers limited tools for diagnosing individual-level resistance. Empirical validation of the strict ordering is limited. [Inference] Real programs commonly run steps in parallel and revisit earlier steps.

---

### 4. ADKAR

#### 4.1 Overview

ADKAR describes five outcomes that an individual must achieve, **in order**, for a change to succeed. Its premise is that organizational change succeeds only when individuals change. Prosci pairs ADKAR with a three-phase organizational process: *Prepare Approach*, *Manage Change*, and *Sustain Outcomes*.

```mermaid
flowchart LR
    A["Awareness<br/>of the need"] --> D["Desire<br/>to participate"]
    D --> K["Knowledge<br/>of how to change"]
    K --> Ab["Ability<br/>to implement"]
    Ab --> R["Reinforcement<br/>to sustain"]
    R -. "regression risk" .-> D
```

#### 4.2 The Five Elements

| Element | Definition | Diagnostic question | Typical interventions | Barrier symptoms |
| --- | --- | --- | --- | --- |
| **A**wareness | Understanding why the change is needed | "Can this person explain why we are changing?" | Business case communication, sponsor messaging, data on current pain points | Rumors, confusion, "why are we doing this?" |
| **D**esire | Personal choice to support and participate | "Does this person want to participate?" | Address WIIFM ("What's in it for me?"), involve in design, manage fears, active sponsorship | Passive resistance, avoidance, workarounds |
| **K**nowledge | Knowing how to change and what the new behaviors are | "Does this person know what to do and how?" | Training, job aids, documentation, coaching | Questions, errors, requests for instructions |
| **A**bility | Capability to perform the new skills and behaviors in practice | "Can this person actually do it under real conditions?" | Hands-on practice, mentoring, sandbox environments, time allocation, removing obstacles | Slow performance, frustration, reverting under pressure |
| **R**einforcement | Mechanisms that sustain the change | "Is the new behavior recognized, measured, and rewarded?" | Recognition, performance metrics, audits, feedback loops, corrective action | Relapse to old methods once support fades |

#### 4.3 Barrier Point Analysis

The **barrier point** is the *first* element, in sequence, at which a person or group scores below an acceptable threshold. Later elements cannot be solved effectively until the barrier point is addressed. For example, training (Knowledge) will not work for a group that lacks Desire.

For group $g$ with element scores $s_{g,i}$ (where $i = 1,\dots,5$ maps to A, D, K, Ab, R) and threshold $\tau$:

$$B_g = \min\{\, i \in \{1,2,3,4,5\} : s_{g,i} < \tau \,\}$$

If the set is empty, the group has no barrier point. A typical scale is 1 to 5 with $\tau = 3.0$, though the threshold is a local choice.

#### 4.4 Example: Barrier Point Calculation

The following illustrative script computes barrier points from survey-style scores. Behavior depends on how scores are collected and on the threshold chosen.

```python
from dataclasses import dataclass
from statistics import mean

ELEMENTS = ["Awareness", "Desire", "Knowledge", "Ability", "Reinforcement"]
THRESHOLD = 3.0  # local choice on a 1-5 scale


@dataclass
class GroupAssessment:
    name: str
    scores: dict  # element name -> mean score (1-5)


def barrier_point(scores: dict, threshold: float = THRESHOLD):
    """Return the first ADKAR element, in sequence, scoring below threshold."""
    for element in ELEMENTS:
        if scores[element] < threshold:
            return element
    return None


groups = [
    GroupAssessment("Records clerks", {
        "Awareness": 4.5, "Desire": 3.8, "Knowledge": 2.4,
        "Ability": 2.1, "Reinforcement": 2.0}),
    GroupAssessment("Department heads", {
        "Awareness": 4.2, "Desire": 2.6, "Knowledge": 3.4,
        "Ability": 3.5, "Reinforcement": 2.8}),
    GroupAssessment("IT staff", {
        "Awareness": 4.8, "Desire": 4.4, "Knowledge": 4.1,
        "Ability": 3.9, "Reinforcement": 3.2}),
]

for g in groups:
    b = barrier_point(g.scores) or "None"
    avg = mean(g.scores.values())
    print(f"{g.name:<16} barrier={b:<14} mean={avg:.2f}")
```

**Output**



```
Records clerks   barrier=Knowledge      mean=2.96
Department heads barrier=Desire         mean=3.30
IT staff         barrier=None           mean=4.08
```

**Interpretation**

- *Records clerks* are aware and willing, but lack Knowledge. The intervention is targeted training and job aids. More messaging would not help.
- *Department heads* have a higher average than the clerks, but their barrier point is **Desire**, which blocks everything after it. The intervention is sponsor engagement and addressing concerns such as loss of control or workload. Training would be wasted effort at this stage.
- *IT staff* have no barrier point, though Reinforcement is the lowest score. It deserves monitoring as the project winds down.

This example shows why the mean alone can mislead: a group's position in the sequence matters more than its average.

#### 4.5 Strengths and Limitations

- **Strengths:** It is diagnostic and actionable at the individual and group level, it separates motivation problems from skill problems, and it is easy to survey and track.
- **Limitations:** It focuses on individual transitions and is less suited to redesigning structures, strategy, or systems. Its strict sequencing is a simplification, because in practice people can regress between elements.

---

### 5. McKinsey 7S Framework

#### 5.1 Overview

The 7S framework holds that organizational effectiveness comes from the **alignment** of seven interdependent elements. Changing one element (for example, adopting a new system) without adjusting the others tends to produce friction, workarounds, or failure. The framework is mainly used as a diagnostic: compare the current state with a desired future state and identify gaps.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 520" width="600" height="520" role="img" aria-labelledby="t7s">
<title id="t7s">McKinsey 7S Framework (svg_diagram)</title>
<rect x="0" y="0" width="600" height="520" fill="#ffffff" />
<text x="300" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">McKinsey 7S Framework (svg_diagram)</text>
<g stroke="#888888" stroke-width="2" fill="none">
<line x1="300" y1="260" x2="300" y2="90" />
<line x1="300" y1="260" x2="480" y2="185" />
<line x1="300" y1="260" x2="480" y2="335" />
<line x1="300" y1="260" x2="300" y2="430" />
<line x1="300" y1="260" x2="120" y2="335" />
<line x1="300" y1="260" x2="120" y2="185" />
<polygon points="300,90 480,185 480,335 300,430 120,335 120,185" />
</g>
<g font-family="Arial, sans-serif" font-size="15" text-anchor="middle" fill="#222222" stroke="#444444" stroke-width="1.5">
<rect x="230" y="65" width="140" height="50" rx="10" fill="#cfe2f7" />
<rect x="410" y="160" width="140" height="50" rx="10" fill="#cfe2f7" />
<rect x="410" y="310" width="140" height="50" rx="10" fill="#cfe2f7" />
<rect x="230" y="405" width="140" height="50" rx="10" fill="#d4edda" />
<rect x="50" y="310" width="140" height="50" rx="10" fill="#d4edda" />
<rect x="50" y="160" width="140" height="50" rx="10" fill="#d4edda" />
<ellipse cx="300" cy="260" rx="70" ry="38" fill="#fff3cd" />
</g>
<g font-family="Arial, sans-serif" font-size="15" text-anchor="middle" fill="#222222">
<text x="300" y="95">Strategy</text>
<text x="480" y="190">Structure</text>
<text x="480" y="340">Systems</text>
<text x="300" y="435">Skills</text>
<text x="120" y="340">Staff</text>
<text x="120" y="190">Style</text>
<text x="300" y="265" font-weight="bold">Shared Values</text>
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#222222">
<rect x="150" y="487" width="16" height="16" fill="#cfe2f7" stroke="#444444" />
<text x="172" y="500">Hard elements</text>
<rect x="290" y="487" width="16" height="16" fill="#d4edda" stroke="#444444" />
<text x="312" y="500">Soft elements</text>
<rect x="430" y="487" width="16" height="16" fill="#fff3cd" stroke="#444444" />
<text x="452" y="500">Core</text>
</g>
</svg>

#### 5.2 The Seven Elements

| Element | Category | Definition | Diagnostic questions (digital and sustainability lens) |
| --- | --- | --- | --- |
| **Strategy** | Hard | Plan for achieving and sustaining advantage or mission | Does the digital strategy explicitly include adoption, skills, and sustainability goals? |
| **Structure** | Hard | Organization chart, reporting lines, division of responsibility | Are digital and data responsibilities clearly owned? Are silos blocking shared processes? |
| **Systems** | Hard | Procedures, workflows, technology, and processes used day to day | Do the formal procedures, approval flows, and IT systems support the new way of working? |
| **Shared Values** | Core | Central beliefs and norms that define the organization's culture | Is digital transformation or sustainability treated as "how we work" or as a side project? |
| **Style** | Soft | Leadership approach and the organization's behavioral culture | Do leaders model the digital behaviors they ask for? Is experimentation tolerated? |
| **Staff** | Soft | People, their numbers, roles, and development | Are the right people in roles? Is there a talent and succession plan for digital roles? |
| **Skills** | Soft | Distinctive capabilities of the organization and its people | What digital competencies exist today and what is missing? |

**Hard elements** (Strategy, Structure, Systems) are easier to identify and change through management decisions. **Soft elements** (Style, Staff, Skills, and Shared Values) are harder to define and shift but often determine whether change lasts.

#### 5.3 Using 7S as a Diagnostic

1. **Assess the current state** of each element using interviews, documents, and observation.
2. **Define the desired future state** for each element, derived from the intended change.
3. **Identify gaps** between current and future for each element.
4. **Check alignment** between elements: does each element support the others?
5. **Prioritize actions** and sequence them. Often soft-element gaps need longer lead time.
6. **Reassess** after implementation to detect regression or new misalignments.

**Example: 7S Gap Matrix for a Paper-to-Digital Records Initiative**

| Element | Current state | Future state | Gap severity |
| --- | --- | --- | --- |
| Strategy | Digitization listed as an IT project | Digitization embedded in the service-delivery and sustainability strategy | Medium |
| Structure | Each department keeps its own filing | Central records function plus departmental custodians | High |
| Systems | Manual routing, physical signatures | Digital workflow, audit trail, retention rules | High |
| Shared Values | "A stamped paper is the real record" | "The authoritative record is the digital record" | High |
| Style | Leaders delegate digital topics to IT | Leaders use and reference the digital system | Medium |
| Staff | Records roles are clerical | Records and data stewardship roles defined | Medium |
| Skills | Basic office software | Digital records management, metadata, and security practice | High |

#### 5.4 Common Misalignment Patterns

| Pattern | Symptom | Likely cause |
| --- | --- | --- |
| New Systems, unchanged Skills | Low usage, errors, shadow spreadsheets | Training and capability not planned alongside deployment |
| New Strategy, unchanged Structure | Duplicated effort, unclear ownership | Roles and decision rights not redesigned |
| New Structure, unchanged Shared Values | Formal compliance, informal reversion | Culture and norms not addressed |
| Strong Strategy, mismatched Style | Messages ignored | Leaders' behavior contradicts stated direction |
| New Systems, unchanged Staff incentives | Resistance by those who benefit from the old way | Performance criteria still reward old behavior |

#### 5.5 Strengths and Limitations

- **Strengths:** It is a holistic view that surfaces soft factors, it works well as a pre-change design check and a post-change audit, and it is easy to communicate.
- **Limitations:** It is static and descriptive, since it shows what is misaligned but not how to change it. It also provides no built-in measurement scale or change sequence, so it is best paired with a process model such as Kotter's.

---

### 6. Comparing and Selecting Models

| Criterion | Kotter | ADKAR | 7S |
| --- | --- | --- | --- |
| Best when | Leading a large, visible transformation | Adoption is lagging among specific people or groups | Designing a change or auditing why it is not holding |
| Unit of analysis | Whole organization | Individuals and role groups | Organizational elements |
| Handles resistance | Through urgency, coalition, and wins | Through barrier-point diagnosis | Through identifying misaligned incentives and culture |
| Time orientation | Sequential, forward-looking | Per-person progression | Snapshot, repeatable |
| Metrics | Milestones, quick-win counts | ADKAR scores, barrier distribution | Gap ratings per element |
| Weakness | Limited individual diagnostics | Limited structural redesign | No process or sequence |

```mermaid
flowchart TD
    Q["What is the main uncertainty?"] --> A1{"Do we know what must change<br/>across the organization?"}
    A1 -- "No" --> M7["Use 7S to diagnose alignment gaps"]
    A1 -- "Yes" --> A2{"Is the issue organization-wide<br/>momentum and leadership?"}
    A2 -- "Yes" --> MK["Use Kotter to structure the program"]
    A2 -- "No" --> A3{"Is adoption lagging for<br/>specific people or groups?"}
    A3 -- "Yes" --> MA["Use ADKAR to find barrier points"]
    A3 -- "No" --> MC["Combine models and reassess"]
```

---

### 7. Integrating the Three Models

The models cover different layers and can be run together as an integrated change approach.

```mermaid
flowchart TD
    D1["1. Diagnose with 7S<br/>current vs future alignment"] --> D2["2. Plan the program with Kotter<br/>urgency, coalition, vision"]
    D2 --> D3["3. Execute change<br/>communicate, empower, quick wins"]
    D3 --> D4["4. Track people with ADKAR<br/>barrier points per group"]
    D4 --> D5{"Barrier or misalignment found?"}
    D5 -- "Yes" --> D6["Targeted intervention<br/>training, sponsorship, policy fix"]
    D6 --> D4
    D5 -- "No" --> D7["5. Anchor with Kotter step 8<br/>and re-audit with 7S"]
    D7 -. "continuous improvement" .-> D1
```

| Integration point | How it works |
| --- | --- |
| 7S informs Kotter step 3 | The gap matrix shapes the vision and strategy, and shows which elements the program must change. |
| Kotter step 5 uses 7S | Removing barriers means adjusting Structure, Systems, and Staff incentives, which are all 7S elements. |
| ADKAR supports Kotter steps 4 to 6 | ADKAR scores show whether communication and training are working for each group, and which groups need targeted help. |
| ADKAR "Reinforcement" aligns with Kotter step 8 | Both address making change durable, one at the individual level and one at the cultural level. |
| 7S audit after change | A repeat assessment reveals drift between elements that could cause regression. |

---

### 8. Applying the Models to Digital Maturity and Sustainability

#### 8.1 Mapping to a Maturity Progression

A generic five-level maturity scale (Initial, Developing, Defined, Managed, Optimizing) is common in capability models. The emphasis of change effort typically shifts as maturity rises. [Inference] The mapping below is a practical heuristic and not a formal feature of any of the three models.

| Maturity level | Dominant change challenge | Model emphasis |
| --- | --- | --- |
| Initial | Little awareness, ad hoc practice | Kotter steps 1 to 3 (urgency, coalition, vision); ADKAR Awareness |
| Developing | Pilot projects, inconsistent adoption | ADKAR Desire and Knowledge; Kotter step 6 (quick wins) |
| Defined | Standards exist but compliance varies | 7S alignment audit; ADKAR Ability |
| Managed | Measured, governed processes | Kotter step 7; ADKAR Reinforcement |
| Optimizing | Continuous improvement and innovation | Kotter step 8 and the "Accelerate" dual system; periodic 7S re-audit |

#### 8.2 Measuring Adoption and Sustainability of Change

Common quantitative indicators:

$$\text{Adoption rate} = \frac{U_{\text{active}}}{U_{\text{target}}} \times 100\%$$



$$\text{Relapse rate} = \frac{U_{\text{reverted}}}{U_{\text{adopted}}} \times 100\%$$

where $U_{\text{active}}$ is the number of target users actively using the new process or system, $U_{\text{target}}$ is the number expected to use it, $U_{\text{adopted}}$ is the number who had adopted it, and $U_{\text{reverted}}$ is the number of those who returned to the old method.

| Indicator | Linked model concept | Interpretation |
| --- | --- | --- |
| Adoption rate | ADKAR Ability | Are people using the new way in practice? |
| Relapse rate | ADKAR Reinforcement; Kotter step 8 | Is the change sticking? |
| Proportion of workflows fully digital | 7S Systems | Are systems supporting the strategy? |
| Time-to-proficiency | ADKAR Knowledge and Ability | Is training effective? |
| Leader usage and visible sponsorship | 7S Style; Kotter step 4 | Are leaders modeling the change? |
| Policy and procedure updates completed | Kotter step 5; 7S Systems | Are formal barriers removed? |
| Paper, print, and storage reduction | Sustainability outcome | Is the environmental benefit realized? |

**Change capacity and fatigue:** [Inference] When several initiatives run simultaneously, groups may reach a saturation point where adoption declines. Sequencing initiatives and monitoring ADKAR scores across the portfolio can reveal where a group is overloaded.

---

### 9. Common Pitfalls and Anti-Patterns

| Pitfall | Related model | Mitigation |
| --- | --- | --- |
| Treating change as a technology project only | All | Include people, structure, and culture workstreams from the start |
| Skipping urgency and jumping to tools | Kotter | Build and test the case for change before launching |
| Declaring victory after launch | Kotter step 7 | Track relapse and Reinforcement indicators well beyond go-live |
| Training everyone the same way regardless of barrier | ADKAR | Run barrier-point analysis first and target interventions |
| Treating a Desire problem as a Knowledge problem | ADKAR | Address motivation and concerns before investing in more training |
| One-time 7S assessment | 7S | Re-audit periodically since alignment drifts as conditions change |
| Ignoring informal power and culture | 7S, Kotter | Include respected informal leaders in the coalition; assess Shared Values explicitly |
| Applying the Kotter sequence rigidly | Kotter | Treat steps as an iterative checklist, revisiting as needed |
| No ownership after the project ends | All | Assign permanent owners and embed requirements in policy and onboarding |

---

### 10. End-to-End Worked Example

**Scenario:** A municipal government wants to move from paper-based document handling to a digital document management workflow. Goals are faster service, reliable retrieval, and reduced paper consumption.

**Example**

1. **Diagnose (7S).** The gap matrix (Section 5.3) shows high gaps in Structure, Systems, Shared Values, and Skills. Key finding: staff regard stamped paper as the authoritative record.
2. **Create the climate (Kotter 1 to 3).** The coalition includes the executive sponsor, the heads of three departments, the records officer, IT, and a respected senior clerk. The urgency case uses measured retrieval times and storage and printing costs. The vision states that the digital record is authoritative and retrievable within minutes.
3. **Engage and enable (Kotter 4 to 6).** Leaders communicate through demonstrations and use the system themselves. Policy is updated to recognize digital records and approvals (removing a Systems barrier). One pilot department is made fully paperless and reports measured time savings, which become the first short-term win.
4. **Track people (ADKAR).** Surveys produce the barrier-point results from Section 4.4: clerks lack Knowledge, department heads lack Desire, and IT staff have no barrier point.
5. **Intervene.** Clerks get hands-on training and job aids. Department heads receive sponsor-led conversations about workload, control, and accountability. IT is asked to build monitoring for Reinforcement metrics.
6. **Consolidate and anchor (Kotter 7 to 8).** Rollout extends to further departments. Digital records practice is added to onboarding, job descriptions, and periodic audits. A 7S re-audit is scheduled to check for regression.
7. **Measure.** Adoption rate, relapse rate, workflows fully digital, and paper reduction are reported regularly.

**Output (summary of outcomes tracked)**

| Measure | Purpose |
| --- | --- |
| Adoption rate by department | Detect lagging groups early |
| Relapse rate after 3 and 6 months | Test whether change is durable |
| ADKAR barrier-point distribution | Direct interventions at the real blocker |
| 7S gap severity before and after | Confirm alignment improved |
| Paper and storage reduction | Demonstrate sustainability benefit |

---

### 11. Practical Checklists

**Before launch**

- Documented case for change with evidence
- Named executive sponsor and cross-functional coalition
- 7S current-versus-future gap assessment completed
- Baseline ADKAR assessment for each affected group
- Planned and measurable short-term wins

**During rollout**

- Visible leader behavior consistent with the vision
- Policy and procedure barriers actively removed
- Targeted interventions based on barrier points
- Regular communication with feedback channels

**After go-live**

- Reinforcement mechanisms in place (recognition, metrics, audits)
- Relapse and adoption indicators monitored
- Change embedded in onboarding, role descriptions, and governance
- Periodic 7S re-audit scheduled

---

**Conclusion**

Kotter's process supplies the *organizational sequence* for leading and sustaining change, ADKAR supplies the *individual-level diagnostic* that reveals why specific people or groups are not changing, and McKinsey 7S supplies the *alignment check* that ensures strategy, structure, systems, and culture support the change. For digital maturity and sustainability, the three together address the full chain: aligning the organization, mobilizing it, and making sure each person is ready and the result endures. Behavior of these frameworks in practice varies with organizational size, culture, and context, so they should be adapted rather than applied mechanically.

**Related Topics**

- Prosci Change Management Methodology (three-phase process and sponsor roles)
- Lewin's Change Model (Unfreeze, Change, Refreeze)
- Bridges' Transition Model
- Stakeholder analysis and resistance management
- Change impact assessment and change readiness surveys
- Digital maturity assessment models and capability frameworks
- Digital skills and competence frameworks
- Communication and engagement planning for transformation
- Change fatigue and portfolio-level change capacity
- Organizational culture models and behavioral change
- Governance structures for digital transformation