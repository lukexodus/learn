## Supplier Quality Engineering and Resident Engineers


### Learning Path and Prerequisites

**We need vocabulary first** because Supplier Quality Engineering (SQE) and Resident Engineering are sets of decisions made from measurable quality signals. Without terms such as PPM, process capability, and corrective action, these roles look like generic "checking". The progression is:

1. **Level 0, Vocabulary:** tiers, defects, escapes, capability, corrective action.
2. **Level 1, SQE:** the system-level role that qualifies, monitors, and develops suppliers.
3. **Level 2, Resident Engineer (RE):** the embedded, time-boxed role that stabilizes a specific supplier site.
4. **Level 3, Multi-tier orchestration:** extending oversight past Tier 1 into sub-tiers, and choosing the right engagement model.

If any Level 0 term is unclear, pause there. Confusion at later levels usually traces back to a weak foundation here.

#### Level 0: Prerequisite Vocabulary

| Term | Plain-language definition | Why it matters here |
| --- | --- | --- |
| Tiered supply chain | A hierarchy in which the OEM (original equipment manufacturer, the brand owner doing final assembly) buys from Tier 1 suppliers, Tier 1 buys from Tier 2, and so on. | Quality problems originate at any tier but surface downstream. |
| Nonconformance (defect) | A product or process that fails a stated requirement. | The raw signal SQE and RE act on. |
| Escape | A defect that passes the supplier's controls and reaches the next customer in the chain. | Escapes drive line stoppages, recalls, and cost. |
| PPM | Defective parts per million parts delivered. | The standard comparative quality metric. |
| Process capability (Cp, Cpk) | Statistical indices describing how well a process fits inside tolerance limits. | Lets engineers judge a process rather than just inspect parts. |
| FMEA | Failure Mode and Effects Analysis: a structured way to list what could fail and rank the risk. | Core planning document reviewed by SQE. |
| Control Plan | A document listing what is controlled, how, how often, and the reaction if out of control. | Basis for RE on-site verification. |
| MSA | Measurement System Analysis: checking that gauges and test methods are trustworthy. | A capable process measured with a bad gauge still looks bad. |
| SPC | Statistical Process Control: charting process data to detect drift early. | Early-warning system on the production line. |
| APQP | Advanced Product Quality Planning: a five-phase framework for planning product and process quality before launch. | The SQE's planning roadmap. |
| PPAP | Production Part Approval Process: a documented package proving a supplier's process can make conforming parts at the required rate. | The SQE's formal approval gate. |
| Containment | Temporary actions that protect the customer while the root cause is unknown (e.g., 100% sorting). | The first response to any escape. |
| SCAR / 8D | Supplier Corrective Action Request / the Eight Disciplines structured problem-solving report. | The formal problem-solving contract between customer and supplier. |
| Audit (1st/2nd/3rd party) | 1st: self-audit. 2nd: customer audits its supplier. 3rd: independent certification body. | SQE performs 2nd-party audits. |
| Flow-down | Passing a customer's requirements to one's own suppliers via contract and documents. | How OEM requirements reach Tier 2 and Tier 3. |
| CSR | Customer-Specific Requirements: additions or overrides to a general standard imposed by a particular customer. | Practices described below vary by customer and industry. |

**Checkpoint 0.** Without looking back, explain the difference between a defect and an escape, and say which one the OEM actually feels.

*Answer:* A defect is any nonconformance wherever it occurs. An escape is a defect that got past the supplier's controls and reached the customer. The OEM feels escapes.

---

### Concrete Scenario: Why These Roles Exist

**Example** (hypothetical, for illustration):

A vehicle OEM launches a new SUV. A Tier 1 supplier builds the seat-frame module. A Tier 2 supplier stamps a bracket that is welded into the frame. A Tier 3 supplier provides coil steel.

1. Die wear at the Tier 2 stamper gradually shifts a hole position toward the tolerance limit.
2. The Tier 1 supplier's incoming inspection samples 5 parts from each lot of 500. The sample passes.
3. Drifted brackets are welded into frames. The OEM's assembly line cannot fit some seats, and the line stops for 40 minutes.
4. The OEM issues a SCAR to the Tier 1 supplier.
5. The OEM's SQE requires containment and stationed a Resident Engineer at the Tier 1 weld cell for eight weeks.
6. The Tier 1 supplier's own SQE audits the Tier 2 stamper, finds no preventive maintenance trigger tied to die wear, and places its own resident engineer at the stamper during corrective action.

**Principles extracted from the scenario:**

- Detection at the end of the chain is expensive. Detection near the source is cheap.
- Sampling inspection is weak protection against slow process drift (quantified later).
- Problems have a system owner (the SQE role) and a site-level stabilizer (the RE role).
- Responsibility runs through contracts. The Tier 1 supplier owns the Tier 2 supplier's performance, but the OEM may still need visibility.

---

### Supplier Quality Engineer

#### Definition and Mission

A **Supplier Quality Engineer (SQE)** is an engineer, working for a customer organization (OEM or a higher-tier supplier), responsible for ensuring that the suppliers feeding that organization deliver conforming parts, materials, or services consistently. Titles vary: Supplier Quality Specialist, Supplier Development Engineer, Supplier Quality Manager.

The mission can be stated as an equation of intent: **prevent** defects through qualification and planning, **detect** drift through monitoring, **correct** through structured problem solving, and **develop** supplier capability over time.

#### Where the SQE Sits

- Usually in the customer's Quality or Supply Chain organization, with a dotted line to Purchasing.
- Commonly organized by **commodity** (castings, electronics, plastics), by **supplier portfolio**, or by **program** (new-product launch).
- Interfaces with: Purchasing, Design Engineering, Manufacturing/Plant Quality, Logistics, Program Management, the supplier's quality manager, and sub-tier suppliers.

#### Lifecycle Responsibilities

| Phase | SQE activities | Typical evidence or deliverables |
| --- | --- | --- |
| 1. Sourcing and qualification | Pre-award capability assessment, quality system review, capacity and risk review, input to sourcing decision | Assessment report, audit results, supplier risk rating |
| 2. Quality planning (APQP) | Review FMEAs, control plans, special-characteristic handling, gauge plans, packaging and traceability plans | Reviewed APQP deliverables, gate sign-offs |
| 3. Validation and approval (PPAP) | Review submission, witness trials, evaluate capability studies, approve or reject | PPAP package, Part Submission Warrant (PSW), status decision |
| 4. Launch | Pre-launch containment, run-at-rate verification, early-production oversight | Run-at-rate report, launch readiness checklist |
| 5. Serial production monitoring | Scorecards, PPM tracking, process audits, layered audits, periodic requalification | Scorecards, audit reports |
| 6. Change control | Review supplier change notifications, require revalidation when warranted | Approved change records, re-PPAP |
| 7. Problem solving | Issue and manage SCARs, verify root cause and effectiveness | 8D reports, effectiveness verification |
| 8. Development or exit | Improvement projects, supplier training, probation, or transition to a new source | Development plans, exit/transfer plans |

#### Core Toolkit

- **Planning and approval:** APQP, PPAP, DFMEA/PFMEA, control plans, process flow diagrams.
- **Measurement:** MSA (gauge repeatability and reproducibility), GD&T interpretation, SPC.
- **Problem solving:** 8D, 5 Whys, Ishikawa (fishbone), Is/Is-Not analysis, fault tree analysis.
- **Auditing:** quality system audits, process audits (e.g., VDA 6.3), special process assessments (e.g., AIAG CQI series such as CQI-9 heat treat, CQI-11 plating, CQI-12 coating, CQI-15 welding, CQI-17 soldering, CQI-23 molding, CQI-27 casting).
- **Data:** scorecards, Pareto analysis, trend charts, capability analysis.
- **Commercial and contractual:** quality agreements, cost-recovery mechanisms, escalation procedures.

#### Standards Context

Behavior and requirements vary by customer and industry. The following are widely used reference points:

- **Automotive (IATF 16949:2016):** clause 8.4 covers control of externally provided processes, products, and services. It includes supplier quality management system development (8.4.2.3), supplier monitoring (8.4.2.4), second-party audits (8.4.2.4.1), and supplier development (8.4.2.5).
- **Aerospace and defense (AS9100 series):** requires controlled supplier selection, flow-down of requirements, and First Article Inspection per AS9102. Source inspection may be used.
- **Medical devices (ISO 13485:2016):** clause 7.4 requires supplier evaluation and control proportional to risk. Regulatory references should be checked for current version and jurisdiction.
- **General (ISO 9001:2015):** clause 8.4 requires control of externally provided processes, products, and services.

#### PPAP in Detail

PPAP, as defined by AIAG, contains up to 18 elements:

1. Design records
2. Authorized engineering change documents
3. Customer engineering approval
4. Design FMEA
5. Process flow diagram
6. Process FMEA
7. Control plan
8. Measurement system analysis studies
9. Dimensional results
10. Records of material and performance test results
11. Initial process studies
12. Qualified laboratory documentation
13. Appearance approval report
14. Sample production parts
15. Master sample
16. Checking aids
17. Customer-specific requirements
18. Part Submission Warrant (PSW)

**Submission levels:**

| Level | Content submitted to customer |
| --- | --- |
| 1 | PSW only (plus appearance approval report for appearance items) |
| 2 | PSW with product samples and limited supporting data |
| 3 | PSW with samples and complete supporting data (commonly the default) |
| 4 | PSW and other requirements defined by the customer |
| 5 | PSW with samples and complete supporting data, reviewed at the supplier's manufacturing location |

**Typical PPAP triggers** (subject to CSR): new part, engineering change, tooling transfer or replacement, change in sub-supplier or material source, change in process, production at a new location, or tooling inactive for an extended period (commonly one year).

**Decisions:** Approved, Interim Approval (time- or quantity-limited), or Rejected.

#### Quantitative Foundations

##### PPM

$$PPM = \frac{D}{N}\times 10^{6}$$

where $D$ is defective parts and $N$ is total parts delivered.

**Example:** a lot of 40,000 parts has 12 defective parts.

$$PPM = \frac{12}{40000}\times 10^{6} = 300$$

**Output:** 300 PPM.

##### Process Capability

$$C_{pk} = \min\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ is the process standard deviation. The related index $C_p = \frac{USL-LSL}{6\sigma}$ ignores centering.

**Example:** a hole diameter has $LSL = 9.70$, $USL = 10.30$, $\mu = 10.06$, $\sigma = 0.05$.

- $C_p = \frac{0.60}{0.30} = 2.0$
- $C_{pu} = \frac{10.30-10.06}{0.15} = 1.6$
- $C_{pl} = \frac{10.06-9.70}{0.15} = 2.4$
- $C_{pk} = \min(1.6, 2.4) = 1.6$

**Output:** $C_{pk} = 1.6$. The process is inherently capable ($C_p = 2.0$) but off-center, which is why $C_{pk}$ is lower.

**Interpretation:** AIAG PPAP guidance for initial process studies treats an index above 1.67 as acceptable, 1.33 to 1.67 as potentially acceptable pending customer review, and below 1.33 as not acceptable. Customers may specify different thresholds. In this example, $1.6$ falls in the middle band, so the SQE would likely request re-centering evidence before approval.

##### Why Sampling Inspection Is Weak Protection

For a single sampling plan with sample size $n$ and acceptance number $c$, where $p$ is the true lot fraction defective, the probability of accepting the lot is:

$$P_a = \sum_{d=0}^{c}\binom{n}{d}p^{d}(1-p)^{n-d}$$

**Example:** $n = 50$, $c = 0$.

- At $p = 0.02$: $P_a = 0.98^{50} \approx 0.364$
- At $p = 0.005$: $P_a = 0.995^{50} \approx 0.778$

**Output:** A lot that is 2% defective still passes about 36% of the time. This is the quantitative reason SQEs emphasize process control and supplier-side prevention over end-of-line sampling.

##### Rolled Throughput Yield

If a supplier's process has $k$ sequential steps with step yields $y_i$:

$$RTY = \prod_{i=1}^{k} y_i$$

**Example:** yields of 0.98, 0.97, and 0.99.

$$RTY = 0.98 \times 0.97 \times 0.99 \approx 0.941$$

**Output:** 94.1% of units pass all steps first time, even though every step looks "good" individually.

##### Tier Compounding (Simplified Model)

If each tier delivers a conforming-part fraction $q_t$, and defects are independent and not screened out between tiers, the end-to-end conforming fraction is $\prod q_t$.

**Example:** Tier 3 at 0.995, Tier 2 at 0.990, Tier 1 at 0.995.

$$0.995 \times 0.990 \times 0.995 \approx 0.980$$

**Output:** about 98.0% conforming, or roughly 19,900 defective PPM, even though each tier appears strong. Real chains include screening and containment at each tier, so this is a simplified teaching model showing why oversight must extend past Tier 1.

##### Supplier Scorecard

$$S = \sum_{k} w_k m_k, \qquad \sum_k w_k = 1$$

**Example (illustrative weights):**

| Metric | Weight | Supplier score | Contribution |
| --- | --- | --- | --- |
| Quality | 0.40 | 82 | 32.80 |
| Delivery | 0.25 | 95 | 23.75 |
| Cost | 0.15 | 90 | 13.50 |
| Responsiveness | 0.10 | 70 | 7.00 |
| Systems/compliance | 0.10 | 100 | 10.00 |

**Output:** $S = 87.05$.

**Pitfall:** a composite score can mask a serious quality failure. Mature programs add **gating rules**, for example any safety-related escape forces a red status regardless of composite score.

#### Problem Solving: Containment Through Effectiveness

An 8D report, in outline:

- **D0:** Plan and emergency response action
- **D1:** Form the team
- **D2:** Describe the problem
- **D3:** Interim containment
- **D4:** Root cause analysis (both the **occurrence** cause and the **escape** cause, meaning why detection failed)
- **D5:** Choose and verify permanent corrective actions
- **D6:** Implement and validate corrective actions
- **D7:** Prevent recurrence (systemic fixes, FMEA and control plan updates, horizontal deployment)
- **D8:** Recognize the team

**What an SQE checks:**

- Is containment verified and is certified stock identifiable?
- Does the root cause explain both occurrence and escape?
- Was the fix validated with data, not opinion?
- Were FMEA and control plan updated?
- Was effectiveness tracked over a defined period?

#### Change Management

Suppliers should notify the customer before changes to the 4Ms (Man, Machine, Material, Method), sub-suppliers, locations, or tooling. The SQE decides whether a change requires re-approval and what evidence is needed. Unnotified changes are a classic root cause of escapes.

#### Supplier Quality Agreements

A quality agreement (or quality assurance agreement) formalizes expectations. Typical contents:

| Section | Content |
| --- | --- |
| Scope and responsibilities | Which party owns what |
| Quality system requirements | Required certifications, CSRs |
| Approval requirements | PPAP level, FAI, requalification triggers |
| Change notification | What must be notified, lead times |
| Nonconformance handling | Containment, SCAR response timelines, disposition rights |
| Access rights | Customer right to audit and to place resident personnel on site |
| Sub-tier flow-down | Requirements the supplier must pass to its own suppliers |
| Records and traceability | Retention periods, lot or serial traceability |
| Cost recovery | Sorting, rework, line-stoppage, and warranty recovery terms |

**Checkpoint 1.** A supplier's $C_{pk}$ is 1.9 on a characteristic but incoming sampling at the customer shows an escape. Name two SQE-level hypotheses to investigate.

*Possible answers:* the capability study did not represent production conditions (e.g., short run, new tooling, different shift); an unnotified process or material change occurred; the characteristic that escaped is not the one studied; measurement system disagreement between supplier and customer.

---

### Resident Engineer

#### Definition and Variants

A **Resident Engineer (RE)** is an engineer physically stationed at another organization's site for an extended period. Terminology varies by company and industry, and three variants are common:

1. **Customer-side RE at the supplier (primary focus here):** an engineer from the OEM or a higher-tier supplier embedded at a supplier site to oversee quality, launch readiness, and problem solving. Also called Supplier Resident Engineer, Resident SQE, or Supplier Quality Representative.
2. **Supplier-side RE at the customer:** a supplier engineer co-located at the customer's engineering or manufacturing site to support design integration and launch. Sometimes called a guest engineer or co-located engineer.
3. **Third-party resident or source inspector:** a contracted individual or inspection agency stationed at the supplier to perform inspection or verification on the customer's behalf. In defense contracting, government source inspection may be specified in the contract, for example through the Defense Contract Management Agency in the United States.

The rest of this section focuses on variant 1, with notes on the others.

#### SQE vs. RE

| Dimension | SQE | Resident Engineer |
| --- | --- | --- |
| Coverage | A portfolio of suppliers | One supplier site (occasionally a few) |
| Presence | Periodic visits plus remote work | Daily on-site presence |
| Focus | System level: qualification, audits, scorecards, strategy | Process and shift level: line, setups, parts, daily containment |
| Time horizon | Lifecycle, ongoing | Time-boxed with exit criteria |
| Typical authority | Approves PPAP, issues SCARs, influences sourcing | Verifies, recommends holds, escalates; typically does not direct supplier employees |
| Cost profile | Shared across suppliers | Dedicated and directly attributable |
| Typical trigger | Always present for managed suppliers | Launch, chronic problems, high-risk parts, new technology |

**Key Points**

- The SQE decides **where** deeper intervention is needed. The RE **executes** that intervention on site.
- The supplier remains responsible for its own processes and product conformity. The RE augments oversight and problem solving but does not replace the supplier's quality function.
- Authority is defined by contract and the engagement charter. It is commonly advisory with escalation rights. Legal and employment aspects (e.g., not directing another company's workers) vary by jurisdiction and contract, so involve legal counsel when drafting agreements.

#### When to Deploy a Resident Engineer

Common triggers:

- New-product launch with high complexity, safety criticality, or steep volume ramp.
- Chronic or repeated escapes where standard corrective action has failed.
- Critical or special processes (e.g., heat treat, welding, plating, casting).
- Newly qualified supplier or recent tooling transfer.
- Supplier in controlled shipping or on probation.
- Sole-source or high-switching-cost parts.

##### Illustrative Risk Scoring Model

This is a teaching model, not an industry standard. Score each factor from 1 (low risk) to 5 (high risk):

$$R = \sum_{i=1}^{n} w_i s_i, \qquad \sum_i w_i = 1$$

**Example:**

| Factor | Weight $w_i$ | Score $s_i$ | $w_i s_i$ |
| --- | --- | --- | --- |
| Part criticality (safety/regulatory) | 0.30 | 5 | 1.50 |
| Supplier performance trend | 0.25 | 4 | 1.00 |
| Process complexity/novelty | 0.20 | 4 | 0.80 |
| Launch phase / volume ramp | 0.15 | 5 | 0.75 |
| Sub-tier / single-source exposure | 0.10 | 3 | 0.30 |

**Output:** $R = 4.35$. With an organization-defined threshold of, for example, $R \ge 4.0$ for RE consideration, this supplier would be a candidate. The threshold is a policy choice rather than a standard.

##### Engagement Model Matrix

|  | Low supplier maturity | High supplier maturity |
| --- | --- | --- |
| **High risk part** | Resident Engineer with exit criteria | Periodic SQE visits plus data monitoring and layered process audits |
| **Low risk part** | SQE development plan and scheduled audits | Monitor by exception through scorecard |

#### Engagement Lifecycle

| Stage | Purpose | Typical RE activities |
| --- | --- | --- |
| Mobilize | Establish access and agreements | Sign charter, complete site safety induction, agree on data access, meet supplier counterparts |
| Stabilize | Protect the customer | Verify containment, confirm certified-stock identification, set daily communication cadence |
| Diagnose | Find systemic causes | Process walks, control plan versus reality checks, SPC and gauge reviews, 8D support |
| Improve | Fix and prevent | Support corrective actions, error-proofing, training, standard work, layered process audits |
| Sustain | Make it supplier-owned | Transfer daily management and metrics to supplier staff |
| Transition | Withdraw | Step down to periodic visits, retain remote monitoring |

#### Typical Daily Cadence

| Time block | Activity |
| --- | --- |
| Start of shift | Review overnight production, scrap, holds, and open containment |
| Morning | Walk critical operations against the control plan, observe setups and first-piece approvals |
| Mid-day | Review SPC charts and gauge status, audit containment and certified stock |
| Afternoon | Work with supplier engineers on open 8D items, verify corrective-action trials |
| End of day | Update issue tracker, send status to the customer plant and SQE, flag escalations |

#### Engagement Charter Template

```text
RESIDENT ENGINEER ENGAGEMENT CHARTER

Supplier / site:            ______________________
Customer program / parts:   ______________________
RE name and home function:  ______________________
Start date / planned review: ______________________

Objective: (e.g., stabilize launch quality on part family X)

Scope: processes, shifts, and areas covered

Authority and limits:
 - Access rights (areas, data, records)
 - Recommend hold / release: YES / NO
 - Direct supplier employees: NO (escalate via supplier management)

Success metrics and targets:
 - PPM at customer: ____ for ____ consecutive weeks
 - Cpk on critical characteristics: >= ____
 - Open 8Ds: closed with verified effectiveness
 - Layered process audit score: >= ____

Exit criteria: all above met, supplier owns daily management

Communication: daily note, weekly report, escalation contacts

Confidentiality and data segregation: (NDA; restrictions on other
customers' information at shared sites)

Cost and recovery terms: per quality agreement
```

#### Weekly Report Template

```text
WEEKLY RESIDENT ENGINEER REPORT
Week of: ______    Supplier: ______    RE: ______

1. Headline status: GREEN / AMBER / RED, with one-sentence reason
2. Quality metrics: PPM (customer), in-house yield, scrap, holds
3. Containment status: active actions, certified-stock confirmation
4. Open issues: ID, description, owner, due date, age (days)
5. Process observations: control plan deviations, gauge issues, changes noted
6. Risks and escalations needed
7. Next-week plan
```

#### RE Performance Metrics

- PPM at the customer line, tracked weekly.
- Supplier first-pass yield and rolled throughput yield.
- Number of containment actions active, and duration.
- Aging of open issues.
- Repeat escape count.
- Layered process audit scores and closure rate.
- Launch gate readiness.
- Customer line-stoppage minutes attributable to the supplier.

#### Cost-Benefit Worked Example

$$\text{Net benefit} = (E_0 - E_1)\cdot C_e - C_{RE}$$

where $E_0$ and $E_1$ are escapes per year before and after the engagement, $C_e$ is the cost per escape (sorting, rework, line disruption), and $C_{RE}$ is the fully loaded annual RE cost.

**Example** (all figures illustrative assumptions):

| Input | Value |
| --- | --- |
| Annual volume | 2,000,000 parts |
| Baseline quality | 600 PPM, so $E_0 = 1{,}200$ |
| Target quality | 150 PPM, so $E_1 = 300$ |
| Cost per escape $C_e$ | $400 |
| Annual RE cost $C_{RE}$ | $180,000 |

$$\text{Net benefit} = (1200-300)\times 400 - 180000 = 360000 - 180000 = 180000$$

**Output:** a net benefit of $180,000 per year under these assumptions. The PPM improvement is an assumption, not a guaranteed outcome. Intangible costs such as customer dissatisfaction or recall risk are excluded. If the improvement only reaches 400 PPM ($E_1 = 800$), the benefit is $(1200-800)\times 400 - 180000 = -20000$, which shows how sensitive the case is to realized results.

#### Risks and Anti-Patterns

| Anti-pattern | Why it hurts | Mitigation |
| --- | --- | --- |
| RE becomes a full-time inspector | Reinforces "inspecting quality in" and masks process weakness | Charter emphasizes process verification and improvement, with 100% sorting only as temporary containment |
| Permanent RE with no exit criteria | Supplier dependency, rising cost | Define measurable exit criteria and review dates |
| Authority confusion | RE directs supplier staff, causing conflicting instructions and liability concerns | Written authority limits, escalation through management |
| "Going native" | RE loses independence and softens reports | Rotation, SQE oversight, objective data reporting |
| Information silos | Findings stay with the RE | Standard reports, shared issue tracker |
| Confidentiality breaches at shared sites | Supplier serves competing customers | NDA, data segregation, restricted access |
| Ignoring sub-tiers | Root cause sits at Tier 2 or 3 | Extend investigation or request sub-tier engagement |
| Metric gaming | Reclassifying defects to hit PPM targets | Defect definitions agreed in charter, independent data checks |

**Checkpoint 2.** A supplier has had one minor escape in eighteen months and a mature quality system. Using the engagement model matrix, what would you likely recommend instead of a Resident Engineer?

*Answer:* If the part is low risk, monitor by exception through the scorecard. If it is high risk, periodic SQE visits plus data monitoring and layered process audits. In either case a time-boxed RE is typically hard to justify.

---

### Tiered Structure Considerations

#### Oversight Across Tiers

The diagram below shows parts flowing from Tier 3 toward the OEM, while quality requirements and oversight flow in the opposite direction through contracts and audits. Each tier's SQE oversees the next tier down, and a Resident Engineer can be embedded at a critical supplier site.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-labelledby="svgtitle1">
<title id="svgtitle1">Tiered Quality Oversight and Resident Engineer Placement (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Tiered Quality Oversight (svg_diagram)</text>
<rect x="30" y="50" width="260" height="56" rx="6" fill="#eef3fb" stroke="#2b5797" stroke-width="1.5" />
<text x="160" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">OEM</text>
<text x="160" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Final assembly and end customer</text>
<rect x="30" y="140" width="260" height="56" rx="6" fill="#eef3fb" stroke="#2b5797" stroke-width="1.5" />
<text x="160" y="164" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Tier 1</text>
<text x="160" y="184" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Direct suppliers: systems and modules</text>
<rect x="30" y="230" width="260" height="56" rx="6" fill="#eef3fb" stroke="#2b5797" stroke-width="1.5" />
<text x="160" y="254" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Tier 2</text>
<text x="160" y="274" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Component suppliers to Tier 1</text>
<rect x="30" y="320" width="260" height="56" rx="6" fill="#eef3fb" stroke="#2b5797" stroke-width="1.5" />
<text x="160" y="344" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Tier 3</text>
<text x="160" y="364" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Materials and raw-stock suppliers</text>
<line x1="160" y1="318" x2="160" y2="290" stroke="#2b5797" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="160" y1="228" x2="160" y2="200" stroke="#2b5797" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="160" y1="138" x2="160" y2="110" stroke="#2b5797" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="175" y1="123" x2="400" y2="123" stroke="#2f855a" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="175" y1="213" x2="400" y2="213" stroke="#2f855a" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="175" y1="303" x2="400" y2="303" stroke="#2f855a" stroke-width="1.5" stroke-dasharray="6,4" />
<rect x="400" y="105" width="330" height="36" rx="5" fill="#e6f6ec" stroke="#2f855a" stroke-width="1.5" />
<text x="565" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">OEM SQE</text>
<text x="565" y="135" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Oversees Tier 1: PPAP, audits, scorecards</text>
<rect x="400" y="195" width="330" height="36" rx="5" fill="#e6f6ec" stroke="#2f855a" stroke-width="1.5" />
<text x="565" y="210" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Tier 1 SQE</text>
<text x="565" y="225" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Flows requirements down, oversees Tier 2</text>
<rect x="400" y="285" width="330" height="36" rx="5" fill="#e6f6ec" stroke="#2f855a" stroke-width="1.5" />
<text x="565" y="300" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Tier 2 SQE</text>
<text x="565" y="315" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Oversees Tier 3: certificates, lot traceability</text>
<line x1="290" y1="168" x2="400" y2="168" stroke="#b7791f" stroke-width="2" stroke-dasharray="3,3" />
<rect x="400" y="150" width="330" height="36" rx="5" fill="#fff4d6" stroke="#b7791f" stroke-width="1.5" />
<text x="565" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Resident Engineer (on-site at supplier)</text>
<text x="565" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a1a">Launch, containment, process verification</text>

<text x="20" y="400" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#1a1a1a`">Solid arrows: parts flow toward the OEM. Dashed lines: quality oversight and requirement flow-down.</text>

</svg>

#### Ownership of Sub-Tier Quality

- **Contractual responsibility:** the Tier 1 supplier is generally accountable to the OEM for everything it delivers, including content sourced from Tier 2 and Tier 3.
- **Visibility needs:** OEMs often require a list of critical sub-tier suppliers and may require approval of changes to them.
- **Directed-buy arrangements:** the OEM nominates or negotiates a specific sub-tier source for the Tier 1 supplier to use. This blurs responsibility, so the quality agreement should state who owns incoming quality, containment, and cost recovery.
- **Flow-down:** applicable requirements, including special characteristics and regulatory requirements, must be communicated to the next tier. IATF 16949 and AS9100 both expect this.
- **Deep-tier engagement:** for high-risk commodities (e.g., castings, semiconductors, special processes), an OEM SQE or RE may engage directly at Tier 2 or Tier 3 with the Tier 1 supplier's agreement.

#### Escalation Path

```mermaid
flowchart TD
    A["Normal monitoring"] --> B{"Escape, trend alert, or audit failure?"}
    B -- "No" --> A
    B -- "Yes" --> C["Issue SCAR and require 8D"]
    C --> D{"Root cause effective and sustained?"}
    D -- "Yes" --> E["Verify effectiveness and close"]
    E --> A
    D -- "No" --> F["Escalate: management review and supplier action plan"]
    F --> G["Additional controls: controlled shipping or enhanced inspection"]
    G --> H{"Risk still high?"}
    H -- "No" --> E
    H -- "Yes" --> I["Deploy Resident Engineer"]
    I --> J{"Exit criteria met?"}
    J -- "Yes" --> K["Step down to periodic SQE oversight"]
    K --> A
    J -- "No" --> L["Executive escalation: new-business hold or resourcing"]
```

Terminology for the intermediate steps varies by customer. Many automotive customers use tiered "controlled shipping" levels, where the supplier adds extra inspection at its own cost (commonly called Level 1) and may later require third-party inspection (commonly called Level 2). Exact definitions are customer-specific.

#### Industry Variations

| Industry | Common frameworks | Typical SQE/RE emphasis |
| --- | --- | --- |
| Automotive | IATF 16949, APQP/PPAP, VDA 6.3, CQI series | PPAP gates, process audits, launch resident engineers, controlled shipping |
| Aerospace and defense | AS9100 series, AS9102 FAI, source inspection | First Article Inspection, special process approvals, counterfeit-part prevention (e.g., SAE AS5553 for electronic parts), government or customer source inspection |
| Medical devices | ISO 13485 clause 7.4, risk-based supplier controls | Supplier classification by risk, quality agreements, change notification |
| Electronics | IPC standards, customer-specific requirements | Component authenticity, traceability, process audits at assembly houses |

**AS9102 FAI forms (outline):** Form 1, Part Number Accountability. Form 2, Product Accountability (materials, special processes, functional testing). Form 3, Characteristic Accountability, Verification and Compatibility Evaluation.

#### Data and Tooling

- Supplier portals for SCARs, PPAP submissions, change notices, and scorecards.
- Real-time or periodic SPC data sharing from supplier to customer.
- Lot and serial traceability to link customer-found defects back to supplier lots and sub-tier material.
- Issue-tracking tools shared between RE, SQE, and supplier.
- Remote monitoring (video walkthroughs, shared dashboards) is used by some organizations to complement on-site presence. Its effectiveness relative to physical presence varies and depends on process type and data quality [Unverified].

---

### Competencies and Career Context

| Area | Examples |
| --- | --- |
| Technical | Statistics, SPC, MSA, GD&T, FMEA, manufacturing process knowledge for the commodity |
| Quality systems | Auditing, APQP/PPAP, 8D, standards knowledge (ISO 9001, IATF 16949, AS9100, ISO 13485) |
| Behavioral | Influence without authority, negotiation, clear escalation, cross-cultural communication |
| Commercial | Reading contracts and quality agreements, cost-recovery mechanics |
| Credentials (optional) | ASQ certifications such as CQE, CQA, and CSQP (Certified Supplier Quality Professional), plus auditor qualifications for specific standards |

An RE additionally needs strong on-site conduct: respecting supplier confidentiality, safety rules, and local culture, and building trust so that supplier staff share problems early.

**Checkpoint 3.** (Synthesis) A Tier 1 supplier reports 100 PPM, but the OEM sees repeated line stoppages from one part number sourced from Tier 3 raw material. List two oversight actions across tiers.

*Possible answers:* require lot-level traceability from the OEM's escaped parts back to the Tier 3 material lot; have the Tier 1 SQE audit the Tier 2 processor and verify incoming material certification checks; request sub-tier PPAP or material qualification evidence; escalate to deep-tier engagement or a joint audit if the root cause is at Tier 3.

---

### Practical Guidance Summary

**Key Points**

- The SQE works at the **system** level: qualify, plan, approve, monitor, correct, develop. The RE works at the **site and process** level: stabilize, verify, support, and hand over.
- Prevention beats detection. Sampling inspection has weak statistical power against low defect rates, so process capability, control plans, and early-warning data matter more.
- REs are time-boxed, with measurable exit criteria, a clear charter, and defined authority limits.
- In tiered chains, quality compounds. Oversight must reach sub-tiers through flow-down, traceability, and deep-tier engagement where risk warrants it.
- Escalation should be structured and staged: SCAR, enhanced controls, resident presence, then commercial consequences.
- Practices, thresholds, and terminology vary by customer, industry, and contract. Always confirm customer-specific requirements.

**Conclusion**

Supplier Quality Engineering provides the sustained, portfolio-level discipline that keeps supplier quality predictable across a tiered supply chain, while Resident Engineers provide concentrated, on-site capability where risk or performance demands it. Used together, with data-driven selection, clear charters, and defined exit criteria, they convert quality oversight from reactive firefighting into a managed, auditable process.

**Related Topics**

- Supplier Quality Agreements and Cost-Recovery Mechanisms
- APQP and PPAP Deep Dive
- 8D and Root Cause Analysis Methods
- Controlled Shipping and Source Inspection
- Sub-Tier Management and Requirement Flow-Down
- Supplier Audits: VDA 6.3 and Special Process Assessments (CQI series)
- Statistical Process Control and Measurement System Analysis
- Supplier Scorecards and Performance Management
- Supplier Development Programs
- Engineering Change and 4M Change Management
- Supply Chain Risk and Resilience in Multi-Tier Networks